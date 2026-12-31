package com.rrs.dravion;

import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;

import com.rrs.dravion.ui.SelfCheck;
import com.rrs.dravion.views.DiagnosticsActivity;

import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Crash handler + crash handoff contract.
 *
 * On crash this records, with commit() (process is about to die):
 *   Prefs.ui "crash_pending227" = true   (not dismissed yet)
 *   Prefs.ui "crash_shown227"   = false  (Diagnostics not forced yet)
 *   Prefs.ui "crash_info227"    = exception + top frames (<=4000 chars)
 *   Prefs.ui "crash_loop227"    = true when crashes are repeating fast
 *   Prefs.ui "crash_at227"      = crash time ms
 *   Prefs.ui "crash_version227" = versionName that crashed
 * and opens DiagnosticsActivity with extras:
 *   EXTRA_CRASH ("dr_crash") = true
 *   EXTRA_SHOW_BACKUP ("dr_show_backup") = true  (force backup card)
 *   EXTRA_CRASH_INFO ("dr_crash_info") = same info string
 *   EXTRA_CRASH_LOOP ("dr_crash_loop") = looping flag
 *
 * Stale reports: a crash recorded by a PREVIOUS version (or, for
 * reports written before crash_version227 existed, before the last
 * app update) is NOT a fresh crash. It is cleared quietly on the
 * next launch and must never force Diagnostics open or look like
 * the new build just crashed. Only a crash from the currently
 * installed version forces Diagnostics + the backup card, exactly
 * once (crash_shown227), and stays pending until the user dismisses
 * the crash card in Diagnostics.
 *
 * Loop guard: a second crash inside 15s does not relaunch (no
 * crash-on-launch loop), but after 3 fast crashes Diagnostics is
 * relaunched once anyway (max once per 5 minutes) so the user can
 * still reach the backup card instead of being locked out forever.
 * A looping report still shows its card when the user opens
 * Diagnostics manually.
 */
public class MainApplication extends Application {

    private static final long LOOP_GUARD_MS = 15_000L;
    private static final long RELAUNCH_MIN_GAP_MS = 5 * 60_000L;
    public static final String EXTRA_CRASH = "dr_crash";
    public static final String EXTRA_SHOW_BACKUP = "dr_show_backup";
    public static final String EXTRA_CRASH_INFO = "dr_crash_info";
    public static final String EXTRA_CRASH_LOOP = "dr_crash_loop";

    /** consumeCrashForLaunch results. */
    public static final int CRASH_NONE = 0;
    /** Fresh crash, Diagnostics not forced yet: caller should open it. */
    public static final int CRASH_FRESH = 1;
    /** Fresh crash already shown (or looping): do not force it again. */
    public static final int CRASH_ALREADY_SHOWN = 2;
    /** Report from a previous version: cleared, nothing to show. */
    public static final int CRASH_STALE_CLEARED = 3;

    private final AtomicBoolean handling = new AtomicBoolean(false);

    @Override
    public void onCreate() {
        super.onCreate();
        Thread.UncaughtExceptionHandler previous = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler((thread, error) -> {
            handleCrash(thread, error);
            if (previous != null) {
                previous.uncaughtException(thread, error);
            } else {
                android.os.Process.killProcess(android.os.Process.myPid());
            }
        });
        // Bug28: if the process was killed mid Accessibility rebind
        // (entry removed, re-add never ran), restore it now instead
        // of leaving Accessibility permanently OFF.
        try { SelfCheck.recoverPendingRebind(this); } catch (Exception ignored) {}
        purgeRemovedTouchProbeState();
    }

    /**
     * 0.12.12: the touch-probe feature was removed at the user's
     * order (it did not work on his phone). On update, purge its
     * stored route/result state so nothing of it is left behind:
     * every ut_* key in the diag prefs and its result/snapshot
     * files in the private files dir (matched by suffix; the
     * only other files there are event.log and the wireless
     * keys, which never match). Runs once per process on a
     * background thread, never crashes launch, and touches no
     * user setting or backup data. Idempotent: a fresh install
     * simply finds nothing.
     */
    private void purgeRemovedTouchProbeState() {
        try {
            new Thread(() -> {
                try {
                    SharedPreferences.Editor e = Prefs.diag(this).edit();
                    for (String k : new String[]{
                            "ut_writable", "ut_state", "ut_original",
                            "ut_status", "ut_node", "ut_node_on",
                            "ut_node_off", "ut_key_ns", "ut_key_name",
                            "ut_key_on", "ut_key_off",
                            "ut_diff_before_at",
                            "ut_route_rules_version"}) {
                        e.remove(k);
                    }
                    e.apply();
                } catch (Exception ignored) {}
                try {
                    java.io.File[] files = getFilesDir().listFiles();
                    if (files != null) {
                        for (java.io.File f : files) {
                            String n = f.getName();
                            if (n.endsWith("_probe.txt")
                                    || n.endsWith("_settings_before.txt")
                                    || n.endsWith("_settings_after.txt")
                                    || n.endsWith(
                                            "_diff_before_settings.txt")
                                    || n.endsWith("_diff_before_props.txt")
                                    || n.endsWith("_diff_before_nodes.txt")) {
                                //noinspection ResultOfMethodCallIgnored
                                f.delete();
                            }
                        }
                    }
                } catch (Exception ignored) {}
            }, "mirahz-purge").start();
        } catch (Exception ignored) {}
    }

    private static String currentVersionName(Context c) {
        try {
            PackageInfo pi = c.getPackageManager()
                    .getPackageInfo(c.getPackageName(), 0);
            return pi.versionName == null ? "" : pi.versionName;
        } catch (Exception e) { return ""; }
    }

    // Corrupt prefs types (tampered/legacy) must never crash the
    // crash path itself or loop Diagnostics: wrong type = default,
    // and the next crash/consume overwrites the key with the
    // correct type (self-heal).
    private static boolean safeBoolean(SharedPreferences ui, String k) {
        try { return ui.getBoolean(k, false); }
        catch (Exception e) { return false; }
    }
    private static long safeLong(SharedPreferences ui, String k) {
        try { return Prefs.longSafe(ui, k, 0L); }
        catch (Exception e) { return 0L; }
    }
    private static int safeInt(SharedPreferences ui, String k, int d) {
        try { return Prefs.intSafe(ui, k, d); }
        catch (Exception e) { return d; }
    }
    private static String safeString(SharedPreferences ui, String k) {
        try {
            String v = Prefs.stringSafe(ui, k, "");
            return v == null ? "" : v;
        } catch (Exception e) { return ""; }
    }

    /**
     * True only when the pending report belongs to the currently
     * installed version. Legacy reports (no crash_version227, written
     * by builds that never consumed the flag) count as fresh only if
     * they happened after the last app update.
     */
    private static boolean isFreshCrash(Context c, SharedPreferences ui) {
        String crashVersion = safeString(ui, "crash_version227");
        if (!crashVersion.isEmpty()) {
            return crashVersion.equals(currentVersionName(c));
        }
        long crashAt = safeLong(ui, "crash_at227");
        if (crashAt <= 0L) return false;
        try {
            long lastUpdate = c.getPackageManager()
                    .getPackageInfo(c.getPackageName(), 0).lastUpdateTime;
            return crashAt >= lastUpdate;
        } catch (Exception e) { return false; }
    }

    /** True when a fresh, undismissed crash is waiting for Diagnostics. */
    public static boolean crashPending(Context c) {
        try {
            SharedPreferences ui = Prefs.ui(c);
            return safeBoolean(ui, "crash_pending227")
                    && isFreshCrash(c, ui);
        } catch (Exception e) { return false; }
    }

    /**
     * Launch-time crash check, called by every screen exactly the
     * same way. Stale reports are cleared with one plain info log.
     * A fresh report is marked shown and logged once in plain
     * English; it stays pending until dismissed in Diagnostics, so
     * the crash + backup card is there whenever Diagnostics opens.
     * Returns CRASH_FRESH only when the caller should force
     * Diagnostics open now (never for a looping crash).
     */
    public static int consumeCrashForLaunch(Context c) {
        try {
            SharedPreferences ui = Prefs.ui(c);
            if (!safeBoolean(ui, "crash_pending227")) return CRASH_NONE;
            if (!isFreshCrash(c, ui)) {
                ui.edit()
                        .putBoolean("crash_pending227", false)
                        .putBoolean("crash_shown227", false)
                        .commit();
                EventLog.log(c, "I", "Diagnostics",
                        "Old crash report from a previous version cleared");
                return CRASH_STALE_CLEARED;
            }
            if (safeBoolean(ui, "crash_shown227")) {
                return CRASH_ALREADY_SHOWN;
            }
            boolean looping = safeBoolean(ui, "crash_loop227");
            ui.edit().putBoolean("crash_shown227", true).commit();
            EventLog.log(c, "I", "Diagnostics", looping
                    ? "Repeated crash report is in Diagnostics"
                    : "Crash report is in Diagnostics");
            return looping ? CRASH_ALREADY_SHOWN : CRASH_FRESH;
        } catch (Exception e) { return CRASH_NONE; }
    }

    /** Dismiss the crash card: pending + shown cleared together. */
    public static void dismissCrash(Context c) {
        try {
            Prefs.ui(c).edit()
                    .putBoolean("crash_pending227", false)
                    .putBoolean("crash_shown227", false)
                    .apply();
        } catch (Exception ignored) {}
    }

    /**
     * Consume the pending crash: returns its info (or null when none
     * or stale) and clears it so it is shown exactly once.
     */
    public static String consumeCrash(Context c) {
        try {
            SharedPreferences ui = Prefs.ui(c);
            if (!safeBoolean(ui, "crash_pending227")) return null;
            if (!isFreshCrash(c, ui)) {
                dismissCrash(c);
                return null;
            }
            String info = safeString(ui, "crash_info227");
            dismissCrash(c);
            return info;
        } catch (Exception e) { return null; }
    }

    private void handleCrash(Thread thread, Throwable error) {
        if (!handling.compareAndSet(false, true)) return;
        try {
            long now = System.currentTimeMillis();
            SharedPreferences ui = Prefs.ui(this);
            long lastCrashAt = safeLong(ui, "crash_at227");
            boolean fastRepeat = lastCrashAt > 0L && now - lastCrashAt < LOOP_GUARD_MS;
            int count = fastRepeat ? safeInt(ui, "crash_count227", 1) + 1 : 1;
            boolean looping = count > 1;
            long lastRelaunchAt = safeLong(ui, "crash_relaunch227");
            // First crash: always open Diagnostics+backup. Fast repeat:
            // hold off to break the loop, but the 3rd fast crash opens
            // it once more (5-minute cap) so backup stays reachable.
            boolean relaunch = count == 1
                    || (count >= 3 && now - lastRelaunchAt >= RELAUNCH_MIN_GAP_MS);
            StringBuilder sb = new StringBuilder();
            sb.append(error.getClass().getName());
            if (error.getMessage() != null) sb.append(": ").append(error.getMessage());
            sb.append(" on ").append(thread.getName());
            StackTraceElement[] trace = error.getStackTrace();
            for (int i = 0; i < Math.min(12, trace.length); i++) {
                sb.append("\n  at ").append(trace[i].toString());
            }
            Throwable cause = error.getCause();
            if (cause != null) {
                sb.append("\nCaused by: ").append(cause.getClass().getName());
                if (cause.getMessage() != null) sb.append(": ").append(cause.getMessage());
            }
            String info = sb.toString();
            if (info.length() > 4_000) info = info.substring(0, 4_000);
            // commit(): the process is about to die, apply() may never flush.
            SharedPreferences.Editor edit = ui.edit()
                    .putLong("crash_at227", now)
                    .putInt("crash_count227", count)
                    .putString("crash_info227", info)
                    .putString("crash_version227", currentVersionName(this))
                    .putBoolean("crash_pending227", true)
                    .putBoolean("crash_shown227", false)
                    .putBoolean("crash_loop227", looping);
            if (relaunch) edit.putLong("crash_relaunch227", now);
            edit.commit();
            try {
                EventLog.log(this, "E", "Crash",
                        "App crashed: " + error.getClass().getSimpleName()
                                + (error.getMessage() != null
                                        ? ": " + error.getMessage() : "")
                                + (looping
                                        ? " (repeated crash, Diagnostics not reopened)"
                                        : " (Diagnostics will open)"));
                // Async writer: land the crash line before the previous
                // handler / process kill below, or it can be lost.
                EventLog.flush();
            } catch (Exception ignored) {}

            if (!relaunch) {
                // Fast repeat: do not relaunch now; pending prefs stay
                // set so the next manual open still shows the crash
                // + backup card in Diagnostics.
                return;
            }
            Intent intent = new Intent(this, DiagnosticsActivity.class);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
            intent.putExtra(EXTRA_CRASH, true);
            intent.putExtra(EXTRA_SHOW_BACKUP, true);
            intent.putExtra(EXTRA_CRASH_INFO, info);
            intent.putExtra(EXTRA_CRASH_LOOP, looping);
            startActivity(intent);
        } catch (Exception ignored) {
            // Never let the crash handler itself crash; previous handler runs next.
        }
    }
}
