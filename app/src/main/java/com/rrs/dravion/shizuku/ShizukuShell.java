package com.rrs.dravion.shizuku;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.rrs.dravion.EventLog;
import com.rrs.dravion.ShellResult;
import com.rrs.dravion.ui.UiKit;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.TimeUnit;
import rikka.shizuku.Shizuku;

/**
 * Shizuku shell writer (optional backup; Modify system settings is the
 * main writer). Uses the rikka Shizuku API for binder/permission state
 * and reflection for newProcess, which is not public in api 13.1.5.
 * Shell calls block, so they refuse on the main thread (ANR guard);
 * callers fall back to Modify/Wireless instead of freezing the UI.
 * Java port of the Kotlin ShizukuShell, plus the ColorOS grant-blocked
 * sheet flow (request(Activity)) formerly in SettingsUi, same logic
 * and English text, shown as a bottom-gravity AlertDialog.
 */
public final class ShizukuShell {
    private static volatile long lastMainRefusalLogMs = 0;
    private static final String TAG = "ShizukuShell";
    private static final int REQUEST_CODE = 19102;
    private static final long SHELL_TIMEOUT_MS = 15000L;

    public interface ResultCallback { void onResult(boolean granted); }

    private static volatile Context appCtx;
    private static volatile boolean listenerInstalled;
    private static volatile long pendingAt;
    private static final List<ResultCallback> resultCallbacks = new ArrayList<>();
    private static final List<Long> resultCallbackAt = new ArrayList<>();
    private static final List<Runnable> stateCallbacks = new ArrayList<>();
    private static volatile String lastShellLogKey = "";
    private static volatile long lastShellLogMs = 0L;

    private ShizukuShell() {}

    /**
     * UI refresh hook: binder arrived/died or permission result.
     * Bug32: callers that capture an Activity MUST call
     * removeStateListener with the same Runnable when the screen
     * leaves composition/destroys, or the Activity leaks here.
     */
    public static void addStateListener(Runnable cb) {
        if (cb == null) return;
        synchronized (stateCallbacks) {
            if (!stateCallbacks.contains(cb)) stateCallbacks.add(cb);
            // Hard cap: a forgotten listener cannot grow this forever.
            while (stateCallbacks.size() > 16) stateCallbacks.remove(0);
        }
        installResultListener();
    }

    /** Bug32: unregister a state listener added earlier. */
    public static void removeStateListener(Runnable cb) {
        if (cb == null) return;
        synchronized (stateCallbacks) { stateCallbacks.remove(cb); }
    }

    /** Bug32: unregister a pending permission-result callback. */
    public static void removeResultCallback(ResultCallback cb) {
        if (cb == null) return;
        synchronized (resultCallbacks) {
            int i = resultCallbacks.indexOf(cb);
            if (i >= 0) {
                resultCallbacks.remove(i);
                if (i < resultCallbackAt.size()) resultCallbackAt.remove(i);
            }
        }
    }

    private static void notifyState() {
        final List<Runnable> cbs;
        synchronized (stateCallbacks) { cbs = new ArrayList<>(stateCallbacks); }
        new Handler(Looper.getMainLooper()).post(() -> {
            for (Runnable cb : cbs) {
                try { cb.run(); } catch (Throwable ignored) {}
            }
        });
    }

    public static boolean shouldShowRationale() {
        try {
            return isRunning() && Shizuku.shouldShowRequestPermissionRationale();
        } catch (Throwable t) { return false; }
    }

    /** ColorOS/OPPO: "permission of adb is limited" = Permission monitoring on. */
    public static boolean isColorOs() {
        String b = (Build.BRAND + " " + Build.MANUFACTURER).toLowerCase(Locale.US);
        return b.contains("oppo") || b.contains("oneplus") || b.contains("realme");
    }

    public static boolean openManager(Context c) {
        remember(c);
        try {
            // 0.12.0: Shizuku + forks that keep the same API
            // (Shizuku-Next etc.) - try each known manager package.
            Intent i = null;
            for (String pkg : new String[]{"moe.shizuku.privileged.api",
                    "moe.shizuku.manager"}) {
                i = c.getPackageManager().getLaunchIntentForPackage(pkg);
                if (i != null) break;
            }
            if (i == null) return false;
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
            return true;
        } catch (Throwable t) {
            log(c, "Shizuku open manager failed: " + t.getClass().getName()
                    + ": " + t.getMessage());
            return false;
        }
    }

    private static void remember(Context c) {
        try { appCtx = c.getApplicationContext(); } catch (Throwable ignored) {}
    }

    private static void log(Context c, String msg) {
        Log.i(TAG, msg);
        final Context ctx = c != null ? c : appCtx;
        if (ctx == null) return;
        if (Looper.myLooper() == Looper.getMainLooper()) {
            new Thread(() -> {
                try { EventLog.log(ctx, "I", "Shizuku", msg); }
                catch (Throwable ignored) {}
            }).start();
        } else {
            try { EventLog.log(ctx, "I", "Shizuku", msg); }
            catch (Throwable ignored) {}
        }
    }

    /** True when the Shizuku binder is alive (app running). */
    public static boolean isRunning() {
        try { return Shizuku.pingBinder(); } catch (Throwable t) { return false; }
    }

    /** True when Shizuku is running and MiraHz is approved in it. */
    public static boolean hasPermission() {
        try {
            if (!Shizuku.pingBinder()) return false;
            if (Shizuku.isPreV11()) return false;
            return Shizuku.checkSelfPermission() == PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) { return false; }
    }

    /** Contract: ready(c) = running + authorized. Never throws. */
    public static boolean ready(Context c) {
        remember(c);
        return hasPermission();
    }

    public static int uid() {
        try { return isRunning() ? Shizuku.getUid() : -1; }
        catch (Throwable t) { return -1; }
    }

    public static String statusText(Context c) {
        remember(c);
        if (!isRunning()) return "Shizuku is not running. Start Shizuku first.";
        if (hasPermission()) {
            return "Shizuku connected and MiraHz is authorized. Shizuku UID: " + uid();
        }
        return "Shizuku connected, but MiraHz is not authorized. Tap Grant to request permission.";
    }

    public static boolean request(Context c) { return request(c, null); }

    /**
     * Ask Shizuku for permission. Returns true if already granted or the
     * request was sent; false (with exact log) when Shizuku is not
     * running or too old. The result is logged and toasted.
     */
    public static boolean request(Context c, ResultCallback onResult) {
        remember(c);
        if (!isRunning()) {
            log(c, "Shizuku request: binder not connected, Shizuku is not running");
            return false;
        }
        if (hasPermission()) {
            log(c, "Shizuku request: already authorized uid=" + uid());
            return true;
        }
        try {
            if (Shizuku.isPreV11()) {
                log(c, "Shizuku request: pre-v11 Shizuku, update Shizuku");
                toast(c, "Update Shizuku, then tap Grant again");
                return false;
            }
            installResultListener();
            if (onResult != null) {
                synchronized (resultCallbacks) {
                    // Bug32: prune callbacks older than 3 minutes so a
                    // dead Activity is not retained by a lost result.
                    long nowMs = System.currentTimeMillis();
                    for (int i = resultCallbacks.size() - 1; i >= 0; i--) {
                        long at = i < resultCallbackAt.size()
                                ? resultCallbackAt.get(i) : 0L;
                        if (nowMs - at > 180_000L) {
                            resultCallbacks.remove(i);
                            if (i < resultCallbackAt.size()) resultCallbackAt.remove(i);
                        }
                    }
                    resultCallbacks.add(onResult);
                    resultCallbackAt.add(nowMs);
                }
            }
            log(c, "Shizuku request: running uid=" + uid()
                    + " rationale=" + shouldShowRationale()
                    + " colorOs=" + isColorOs());
            Shizuku.requestPermission(REQUEST_CODE);
            log(c, "Shizuku request: permission request sent, approve MiraHz in Shizuku");
            return true;
        } catch (Throwable t) {
            log(c, "Shizuku request failed: " + t.getClass().getName()
                    + ": " + t.getMessage());
            return false;
        }
    }

    /**
     * Contract entry (Permissions Grant tap): already-granted pill,
     * not-running opens Shizuku, pending guard, request, and on denial
     * or a silent ColorOS "adb limited" block the fix sheet. Exact
     * logic/text from the Kotlin SettingsUi shizukuClick flow.
     */
    public static void request(final Activity a) {
        final Context c = a;
        remember(c);
        if (ready(c)) {
            UiKit.pill(a, "Shizuku access is already granted.");
            return;
        }
        if (!isRunning()) {
            EventLog.log(c, "W", "Permissions",
                    "Shizuku grant tap: not running, opening Shizuku");
            if (openManager(c)) {
                UiKit.pill(a, "Start Shizuku, then come back and tap Grant");
            } else {
                UiKit.pill(a, "Shizuku app not found - install/start Shizuku first");
            }
            return;
        }
        if (System.currentTimeMillis() - pendingAt < 3000) {
            UiKit.pill(a, "Approve MiraHz in Shizuku");
            return;
        }
        pendingAt = System.currentTimeMillis();
        UiKit.pill(a, "Approve MiraHz in Shizuku");
        boolean sent;
        try {
            sent = request(c, granted -> {
                pendingAt = 0L;
                // Bug32: stale-activity guard on every UI touch.
                if (a.isFinishing() || a.isDestroyed()) return;
                if (granted) UiKit.pill(a, "Shizuku permission granted");
                else showFixSheet(a);
            });
        } catch (Exception e) {
            EventLog.log(c, "E", "Permissions",
                    "shizuku request failed " + e.getMessage());
            sent = false;
        }
        if (!sent) {
            pendingAt = 0L;
            showFixSheet(a);
        } else {
            // Shizuku's "adb limited" dialog may send no result
            // callback; poll until we are back in front, then
            // show the fix sheet instead of hanging forever.
            final Handler handler = new Handler(Looper.getMainLooper());
            final Runnable[] check = new Runnable[1];
            check[0] = () -> {
                if (pendingAt == 0L || a.isFinishing()) {
                    // done
                } else if (ready(c)) {
                    pendingAt = 0L;
                } else if (!a.hasWindowFocus()
                        && System.currentTimeMillis() - pendingAt < 180000) {
                    handler.postDelayed(check[0], 2000);
                } else if (System.currentTimeMillis() - pendingAt >= 4000) {
                    pendingAt = 0L;
                    showFixSheet(a);
                } else {
                    handler.postDelayed(check[0], 1000);
                }
            };
            handler.postDelayed(check[0], 4000);
        }
    }

    // "The permission of adb is limited" is Shizuku's own dialog:
    // ColorOS Permission monitoring blocks ADB grants. The app
    // cannot grant itself; guide the exact toggle + restart.
    private static void showFixSheet(final Activity a) {
        if (a == null || a.isFinishing() || a.isDestroyed()) return;
        final Context c = a;
        int[] pal = palette(c);
        LinearLayout root = new LinearLayout(c);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(c, 22), dp(c, 20), dp(c, 22), dp(c, 16));
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(dp(c, 28));
        bg.setColor(pal[1]);
        root.setBackground(bg);

        TextView title = new TextView(c);
        title.setText("Shizuku grant blocked");
        title.setTextSize(19f);
        title.setTypeface(UiKit.miraTypeface(c, true));
        title.setTextColor(pal[4]);
        root.addView(title);

        TextView body = new TextView(c);
        body.setText(isColorOs()
                ? "ColorOS is limiting ADB permission, so Shizuku cannot grant MiraHz yet.\n\n"
                + "1. Open Developer options.\n"
                + "2. Turn ON \"Disable permission monitoring\" - if the switch is named only \"Permission monitoring\", turn that OFF. Newer ColorOS: \"Disable system optimization\" (near the bottom), turn it ON.\n"
                + "3. Restart Shizuku (stop it, start it again).\n"
                + "4. Come back here and tap Grant again."
                : "Shizuku did not grant MiraHz. Open Shizuku, check MiraHz in its authorized apps, "
                + "restart Shizuku if needed, then tap Grant again. On Xiaomi enable "
                + "\"USB debugging (Security settings)\" in Developer options first.");
        body.setTextSize(14f);
        body.setTextColor(pal[5]);
        body.setPadding(0, dp(c, 8), 0, dp(c, 14));
        root.addView(body);

        ScrollView scroll = new ScrollView(c);
        scroll.addView(root);
        final Dialog dlg = new AlertDialog.Builder(c).setView(scroll).create();
        dlg.setOnCancelListener(d -> UiKit.vibrate(c));

        addRow(c, root, pal, "Open Developer options", () -> {
            dlg.dismiss();
            openIntent(a, new Intent(Settings.ACTION_APPLICATION_DEVELOPMENT_SETTINGS),
                    "Could not open Developer options");
        });
        addRow(c, root, pal, "Open Shizuku", () -> {
            dlg.dismiss();
            if (!openManager(c)) UiKit.pill(a, "Shizuku app not found");
        });
        addRow(c, root, pal, "Grant again", () -> {
            dlg.dismiss();
            request(a);
        });

        TextView close = new TextView(c);
        close.setText("Close");
        close.setTextSize(15f);
        close.setGravity(Gravity.CENTER);
        close.setClickable(true);
        close.setFocusable(true);
        close.setMinHeight(dp(c, 48));
        close.setTextColor(pal[5]);
        close.setPadding(0, dp(c, 8), 0, dp(c, 4));
        close.setOnClickListener(v -> { UiKit.vibrate(c); dlg.dismiss(); });
        root.addView(close);

        try {
            if (a.isFinishing() || a.isDestroyed()) return;
            dlg.show();
        } catch (Throwable t) {
            Log.w(TAG, "fix sheet show failed", t);
            return;
        }
        try {
            Window window = dlg.getWindow();
            if (window != null) {
                window.setGravity(Gravity.BOTTOM);
                window.setLayout(WindowManager.LayoutParams.MATCH_PARENT,
                        WindowManager.LayoutParams.WRAP_CONTENT);
                GradientDrawable sheet = new GradientDrawable();
                sheet.setShape(GradientDrawable.RECTANGLE);
                float r = dp(c, 28);
                sheet.setCornerRadii(new float[]{r, r, r, r, 0f, 0f, 0f, 0f});
                sheet.setColor(pal[10]);
                window.setBackgroundDrawable(sheet);
                // 0.12.14: dialog window votes like the activity.
                com.rrs.dravion.WindowRate.applyToWindow(c, window);
            }
        } catch (Throwable t) {
            Log.w(TAG, "bottom sheet style failed", t);
        }
    }

    private static void addRow(Context c, LinearLayout root, int[] pal,
            String title, Runnable action) {
        TextView row = new TextView(c);
        row.setText(title);
        row.setTextSize(16f);
        row.setTypeface(UiKit.miraTypeface(c, true));
        row.setGravity(Gravity.CENTER);
        row.setClickable(true);
        row.setFocusable(true);
        row.setMinHeight(dp(c, 48));
        row.setTextColor(pal[4]);
        row.setPadding(0, dp(c, 14), 0, dp(c, 14));
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(dp(c, 22));
        bg.setColor(pal[2]);
        row.setBackground(bg);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(c, 10);
        row.setLayoutParams(lp);
        row.setOnClickListener(v -> { UiKit.vibrate(c); action.run(); });
        root.addView(row);
    }

    private static void openIntent(Activity a, Intent intent, String failMsg) {
        try { a.startActivity(intent); }
        catch (Exception e) {
            EventLog.log(a, "E", "Permissions", failMsg + " "
                    + e.getClass().getSimpleName() + " " + e.getMessage());
            UiKit.pill(a, failMsg);
        }
    }

    private static int dp(Context c, int v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    /** UiKit.palette {bg,card,cardInner,sage,text,muted,primary,onPrimary,outline,dock,sheet}. */
    private static int[] palette(Context c) {
        try {
            int[] p = UiKit.palette(c);
            if (p != null && p.length >= 11) return p;
        } catch (Throwable ignored) {}
        boolean dark = false;
        try { dark = UiKit.isDark(c); } catch (Throwable ignored) {}
        return dark
                ? new int[]{0xFF12160E, 0xFF1C2116, 0xFF2E3826, 0xFF2E3826,
                        0xFFE9EFE0, 0xFFBCC7AD, 0xFFABFF19, 0xFF171C11,
                        0xFF3A4230, 0xFF1C2116, 0xFF1C2116}
                : new int[]{0xFFF3F5EC, 0xFFE7EDDB, 0xFFEFF3E1, 0xFFDDE8CE,
                        0xFF171C11, 0xFF5F6656, 0xFF4F6430, 0xFFFFFFFF,
                        0xFFC4CCB6, 0xFFE9EBE0, 0xFFE7EDDB};
    }

    private static void installResultListener() {
        if (listenerInstalled) return;
        listenerInstalled = true;
        try {
            Shizuku.addRequestPermissionResultListener((code, result) -> {
                if (code != REQUEST_CODE) return;
                boolean granted = result == PackageManager.PERMISSION_GRANTED;
                log(appCtx, granted
                        ? "Shizuku permission granted uid=" + uid()
                        : "Shizuku permission denied");
                final List<ResultCallback> cbs;
                synchronized (resultCallbacks) {
                    cbs = new ArrayList<>(resultCallbacks);
                    resultCallbacks.clear();
                    resultCallbackAt.clear();
                }
                new Handler(Looper.getMainLooper()).post(() -> {
                    for (ResultCallback cb : cbs) {
                        try { cb.onResult(granted); } catch (Throwable ignored) {}
                    }
                });
                notifyState();
            }, new Handler(Looper.getMainLooper()));
            Shizuku.addBinderReceivedListenerSticky(() -> {
                log(appCtx, "Shizuku binder received uid=" + uid()
                        + " granted=" + hasPermission());
                notifyState();
            }, new Handler(Looper.getMainLooper()));
            Shizuku.addBinderDeadListener(() -> {
                log(appCtx, "Shizuku binder dead");
                notifyState();
            }, new Handler(Looper.getMainLooper()));
        } catch (Throwable t) {
            listenerInstalled = false;
            Log.w(TAG, "result listener failed", t);
        }
    }

    private static void toast(Context c, String text) {
        new Handler(Looper.getMainLooper()).post(() -> {
            try { Toast.makeText(c, text, Toast.LENGTH_LONG).show(); }
            catch (Throwable ignored) {}
        });
    }

    /**
     * Run one shell command as shell identity. Background thread only.
     * Returns null when Shizuku is not ready, on the main thread, or on
     * failure (exact reason logged); a result only when the shell ran.
     */
    public static ShellResult shell(Context c, String cmd) {
        remember(c);
        if (Looper.myLooper() == Looper.getMainLooper()) {
            long now = System.currentTimeMillis();
            if (now - lastMainRefusalLogMs > 60_000) {
                lastMainRefusalLogMs = now;
                log(c, "Shizuku shell: main-thread call refused (ANR guard), cmd=" + cmd);
            }
            return null;
        }
        if (!hasPermission()) {
            log(c, "Shizuku shell: not authorized (running=" + isRunning()
                    + "), cmd=" + cmd);
            return null;
        }
        Process proc = null;
        try {
            java.lang.reflect.Method method = Shizuku.class.getDeclaredMethod(
                    "newProcess", String[].class, String[].class, String.class);
            method.setAccessible(true);
            proc = (Process) method.invoke(null,
                    new Object[]{new String[]{"sh", "-c", cmd}, null, null});
            ByteArrayOutputStream outBuf = new ByteArrayOutputStream();
            ByteArrayOutputStream errBuf = new ByteArrayOutputStream();
            Thread tOut = drain(proc.getInputStream(), outBuf);
            Thread tErr = drain(proc.getErrorStream(), errBuf);
            boolean done;
            try {
                java.lang.reflect.Method wait = proc.getClass().getMethod(
                        "waitForTimeout", long.class, TimeUnit.class);
                done = Boolean.TRUE.equals(
                        wait.invoke(proc, SHELL_TIMEOUT_MS, TimeUnit.MILLISECONDS));
            } catch (Throwable t) {
                done = proc.waitFor(SHELL_TIMEOUT_MS, TimeUnit.MILLISECONDS);
            }
            if (!done) {
                try { proc.destroy(); } catch (Throwable ignored) {}
                log(c, "Shizuku shell: timeout after " + SHELL_TIMEOUT_MS
                        + "ms, cmd=" + cmd);
                return null;
            }
            tOut.join(2000);
            tErr.join(2000);
            try { proc.getInputStream().close(); } catch (Throwable ignored) {}
            try { proc.getErrorStream().close(); } catch (Throwable ignored) {}
            int rc;
            try { rc = proc.exitValue(); } catch (Throwable t) { rc = -1; }
            String out = new String(outBuf.toByteArray(), "UTF-8");
            String err = new String(errBuf.toByteArray(), "UTF-8");
            // Bug17: identical shell calls (overlay panel dumpsys)
            // log at most once per 30s.
            String logKey = rc + "|" + cmd;
            long nowMs = System.currentTimeMillis();
            if (!logKey.equals(lastShellLogKey) || nowMs - lastShellLogMs > 30_000L) {
                lastShellLogKey = logKey;
                lastShellLogMs = nowMs;
                log(c, "Shizuku shell rc=" + rc + " cmd=" + cmd
                        + (!err.trim().isEmpty() ? " err=" + err.trim() : ""));
            }
            return new ShellResult(rc, out, err);
        } catch (Throwable t) {
            Throwable cause = t instanceof java.lang.reflect.InvocationTargetException
                    && ((java.lang.reflect.InvocationTargetException) t).getCause() != null
                    ? ((java.lang.reflect.InvocationTargetException) t).getCause() : t;
            log(c, "Shizuku shell failed: " + cause.getClass().getName()
                    + ": " + cause.getMessage() + ", cmd=" + cmd);
            try { if (proc != null) proc.destroy(); } catch (Throwable ignored) {}
            return null;
        }
    }

    private static Thread drain(final InputStream stream,
            final ByteArrayOutputStream sink) {
        Thread t = new Thread(() -> {
            try {
                byte[] buf = new byte[4096];
                while (true) {
                    int n = stream.read(buf);
                    if (n < 0) break;
                    // Cap captured output so a huge dumpsys cannot OOM.
                    synchronized (sink) {
                        if (sink.size() < 1_048_576) sink.write(buf, 0, n);
                    }
                }
            } catch (Throwable ignored) {}
        });
        t.setDaemon(true);
        t.start();
        return t;
    }
}

/** Fix229 compat name: wireless grant code reflected on this class. */
class ShizukuAccess {
    static boolean hasPermission() { return ShizukuShell.hasPermission(); }
    static boolean isRunning() { return ShizukuShell.isRunning(); }
}
