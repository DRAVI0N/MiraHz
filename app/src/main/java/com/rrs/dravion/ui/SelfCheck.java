package com.rrs.dravion.ui;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;

import com.rrs.dravion.Engine;
import com.rrs.dravion.EventLog;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.R;
import com.rrs.dravion.services.DravionAccessibilityService;

import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

/**
 * Exact port of Kotlin SelfCheck.kt.
 *
 * "Enabled" (listed in Settings.Secure) and "bound" (the service instance is
 * actually connected) are different states on ColorOS: after a reboot the
 * switch can stay on while the service never binds. This check tells them
 * apart, falls back to Usage Access polling when Accessibility is not
 * responding, tries a capped rebind, and switches back by itself once
 * Accessibility works again. The user's saved engine choice is never changed.
 */
public final class SelfCheck {
    private SelfCheck() {}

    private static final String CHANNEL = "mirahz_selfcheck";
    private static final int NOTIF_ID = 1003;
    private static final int MAX_REBINDS_PER_DAY = 3;
    private static final long REBIND_COOLDOWN_MS = 60_000L;
    private static final long NOTIFY_COOLDOWN_MS = 10 * 60_000L;

    public static volatile String lastResult = "Not checked yet";
    public static volatile boolean inUsageFallback = false;

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("mirahz_selfcheck", Context.MODE_PRIVATE);
    }

    public static ComponentName component(Context c) {
        return new ComponentName(c, DravionAccessibilityService.class);
    }

    /** True when MiraHz Accessibility is switched on in system settings. */
    public static boolean accessibilityEnabled(Context c) {
        try {
            if (Settings.Secure.getInt(c.getContentResolver(),
                    Settings.Secure.ACCESSIBILITY_ENABLED, 0) != 1) {
                return false;
            }
            String raw = Settings.Secure.getString(c.getContentResolver(),
                    Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            if (raw == null) raw = "";
            String full = component(c).flattenToString();
            String shortName = component(c).flattenToShortString();
            for (String part : raw.split(":")) {
                if (part.equalsIgnoreCase(full) || part.equalsIgnoreCase(shortName)) return true;
            }
            return false;
        } catch (Exception e) {
            EventLog.log(c, "W", "SelfCheck", "accessibilityEnabled check failed "
                    + e.getClass().getSimpleName() + " " + e.getMessage());
            return false;
        }
    }

    /** True when the Accessibility service is actually bound and connected. */
    public static boolean accessibilityBound() {
        return DravionAccessibilityService.instance != null;
    }

    /** Actual panel rate from system settings: 0 = Auto (keys deleted), 1 is stored for 120Hz. */
    public static int actualHz(Context c) {
        try {
            String peak = Settings.System.getString(c.getContentResolver(), "peak_refresh_rate");
            if (peak == null) return 0;
            float v;
            try { v = Float.parseFloat(peak.trim()); }
            catch (Exception e) { return Engine.currentHz; }
            // peak=1 is the FORCED sentinel for panel-max, not always 120.
            if (v <= 1f) return DisplayCheck.panelMaxHz(c);
            return Math.round(v);
        } catch (Exception e) { return Engine.currentHz; }
    }

    public static int desiredHz(Context c) {
        String pkg = Engine.foregroundPkg;
        return pkg.isEmpty() ? Engine.currentHz : Engine.desiredHz(c, pkg);
    }

    private static String hzLabel(int hz) { return hz <= 0 ? "Auto" : hz + "Hz"; }

    public static String status(Context c) {
        StringBuilder sb = new StringBuilder();
        sb.append("Detection: ").append(Prefs.detection(c)).append('\n');
        sb.append("Accessibility enabled: ").append(accessibilityEnabled(c)).append('\n');
        sb.append("Accessibility bound: ").append(accessibilityBound()).append('\n');
        sb.append("Usage Access: ").append(Engine.hasUsageAccess(c)).append('\n');
        sb.append("Foreground: ")
                .append(Engine.foregroundPkg.isEmpty() ? "-" : Engine.foregroundPkg).append('\n');
        sb.append("Desired: ").append(hzLabel(desiredHz(c)));
        sb.append(", actual: ").append(hzLabel(actualHz(c))).append('\n');
        sb.append("Self-check: ").append(lastResult);
        return sb.toString();
    }

    /**
     * Bug28 kill-safe rebind recovery: tryRebind persists a pending
     * flag BEFORE removing our entry. If the process dies before the
     * re-add, the next process start (MainApplication / BootReceiver /
     * run) restores the entry instead of leaving Accessibility
     * permanently OFF. The flag expires after 2 minutes: after that
     * the missing entry is treated as the user's own OFF choice and
     * is never turned back on.
     */
    public static void recoverPendingRebind(Context c) {
        try {
            Context ctx = c.getApplicationContext();
            SharedPreferences p = prefs(ctx);
            long at = Prefs.longSafe(p, "sc_rebind_pending_at", 0L);
            if (at == 0L) return;
            if (System.currentTimeMillis() - at > 120_000L) {
                p.edit().remove("sc_rebind_pending_at").apply();
                EventLog.log(ctx, "W", "SelfCheck",
                        "Pending rebind expired, respecting current Accessibility state");
                return;
            }
            if (accessibilityEnabled(ctx)) {
                p.edit().remove("sc_rebind_pending_at").apply();
                return;
            }
            if (ctx.checkSelfPermission(android.Manifest.permission.WRITE_SECURE_SETTINGS)
                    != PackageManager.PERMISSION_GRANTED) {
                p.edit().remove("sc_rebind_pending_at").apply();
                EventLog.log(ctx, "W", "SelfCheck",
                        "Pending rebind cannot restore: WRITE_SECURE_SETTINGS missing, "
                                + "user must toggle MiraHz Accessibility on");
                return;
            }
            android.content.ContentResolver resolver = ctx.getContentResolver();
            String raw = Settings.Secure.getString(resolver,
                    Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            if (raw == null) raw = "";
            String full = component(ctx).flattenToString();
            List<String> parts = new ArrayList<>();
            for (String part : raw.split(":")) {
                if (!part.isBlank()) parts.add(part);
            }
            if (!parts.contains(full)) parts.add(full);
            Settings.Secure.putString(resolver,
                    Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES,
                    String.join(":", parts));
            Settings.Secure.putInt(resolver, Settings.Secure.ACCESSIBILITY_ENABLED, 1);
            p.edit().remove("sc_rebind_pending_at").apply();
            EventLog.log(ctx, "I", "SelfCheck",
                    "Recovered interrupted rebind: MiraHz Accessibility restored");
        } catch (Exception e) {
            EventLog.log(c, "E", "SelfCheck",
                    "Rebind recovery failed " + e.getClass().getSimpleName()
                            + " " + e.getMessage());
        }
    }

    public static void onAccessibilityBound(Context c) {
        try { prefs(c).edit().remove("sc_rebind_pending_at").apply(); }
        catch (Exception ignored) {}
        if (inUsageFallback) {
            inUsageFallback = false;
            lastResult = "OK - Accessibility working again";
            EventLog.log(c, "I", "SelfCheck",
                    "Self-check: Accessibility working again (event seen before resume), "
                            + "resuming Accessibility engine");
            cancelNotification(c);
        } else {
            lastResult = "OK - Accessibility working";
        }
    }

    public static void onAccessibilityUnbound(Context c) {
        EventLog.log(c, "W", "SelfCheck", "Accessibility unbound, running self-check");
        // Give the system a moment to rebind by itself before declaring a fault.
        new Handler(Looper.getMainLooper()).postDelayed(() -> {
            if (!accessibilityBound()) run(c, "accessibility unbound");
        }, 3_000L);
    }

    /** CONTRACT overload: run(c) with a default reason. */
    public static String run(Context c) { return run(c, "manual"); }

    /**
     * Run the check. Returns a short human result and logs desired vs actual.
     * A Hz mismatch alone is not an engine fault when Accessibility events
     * are arriving (the app itself may cap its rate).
     */
    public static String run(Context c, String reason) {
        Context ctx = c.getApplicationContext();
        recoverPendingRebind(ctx);
        if (!"accessibility".equals(Prefs.detection(ctx))) {
            lastResult = "Not checked (engine not Accessibility)";
            EventLog.log(ctx, "I", "SelfCheck", "Self-check (" + reason + "): " + lastResult);
            return lastResult;
        }
        boolean enabled = accessibilityEnabled(ctx);
        boolean bound = accessibilityBound();
        int desired = desiredHz(ctx);
        int actual = actualHz(ctx);
        boolean eventProof = DravionAccessibilityService.lastEventMs > 0L
                && System.currentTimeMillis() - DravionAccessibilityService.lastEventMs < 10 * 60_000L;
        EventLog.log(ctx, "I", "SelfCheck",
                "Self-check (" + reason + "): enabled=" + enabled + " bound=" + bound
                        + " eventProof=" + eventProof
                        + " desired " + hzLabel(desired) + ", actual " + hzLabel(actual)
                        + " fg=" + Engine.foregroundPkg);

        if (enabled && bound) {
            boolean wasFallback = inUsageFallback;
            inUsageFallback = false;
            if (desired != actual && eventProof) {
                lastResult = "OK - Accessibility working, Hz mismatch noted";
            } else if (desired != actual) {
                lastResult = "OK - Accessibility working, Hz mismatch noted (no recent event)";
            } else {
                lastResult = "OK - Accessibility working";
            }
            if (desired != actual) {
                EventLog.log(ctx, "I", "SelfCheck",
                        "Self-check: desired " + hzLabel(desired) + ", actual " + hzLabel(actual)
                                + ", Accessibility event proof " + (eventProof ? "OK" : "stale")
                                + " - no fallback (mismatch alone is not an engine fault)");
            }
            if (wasFallback) {
                EventLog.log(ctx, "I", "SelfCheck",
                        "Self-check: Accessibility working again, resuming Accessibility engine");
                cancelNotification(ctx);
            }
            return lastResult;
        }

        // Enabled-but-not-bound (classic ColorOS reboot state) or not enabled at all.
        if (enabled && !bound) tryRebind(ctx);

        boolean usageOk = Engine.hasUsageAccess(ctx);
        inUsageFallback = usageOk;
        lastResult = usageOk
                ? "Accessibility not working - fallback Usage Access (temporary fallback to Usage Access)"
                : "Accessibility is not working and Usage Access is not available";
        EventLog.log(ctx, "W", "SelfCheck",
                "Self-check: " + lastResult + " (enabled=" + enabled + " bound=" + bound
                        + " usage=" + usageOk + ", reason=" + reason + ")");
        if (Prefs.serviceOn(ctx)) {
            if (usageOk) Engine.startMonitor(ctx); // FGS polls Usage Access while unbound
            notifyFallback(ctx, usageOk);
        }
        return lastResult;
    }

    /**
     * Capped rebind: toggle our entry in enabled_accessibility_services so the
     * system binds the service again. Needs WRITE_SECURE_SETTINGS (only ever
     * granted via shell); without it this logs the exact failure and stops.
     * Max 3 per day, 60s apart.
     */
    public static boolean tryRebind(Context c) {
        Context ctx = c.getApplicationContext();
        SharedPreferences p = prefs(ctx);
        Calendar cal = Calendar.getInstance();
        int day = cal.get(Calendar.YEAR) * 1000 + cal.get(Calendar.DAY_OF_YEAR);
        int count = Prefs.intSafe(p, "sc_day", -1) == day ? Prefs.intSafe(p, "sc_count", 0) : 0;
        long last = Prefs.longSafe(p, "sc_last_rebind", 0L);
        long now = System.currentTimeMillis();
        if (count >= MAX_REBINDS_PER_DAY) {
            EventLog.log(ctx, "W", "SelfCheck",
                    "Rebind skipped: daily cap " + MAX_REBINDS_PER_DAY + " reached");
            return false;
        }
        if (now - last < REBIND_COOLDOWN_MS) {
            EventLog.log(ctx, "W", "SelfCheck", "Rebind skipped: cooldown");
            return false;
        }
        if (ctx.checkSelfPermission(android.Manifest.permission.WRITE_SECURE_SETTINGS)
                != PackageManager.PERMISSION_GRANTED) {
            EventLog.log(ctx, "W", "SelfCheck",
                    "Rebind not possible: WRITE_SECURE_SETTINGS not granted; "
                            + "user must toggle MiraHz Accessibility off and on");
            return false;
        }
        // Bug28: never rebind a service the user has switched OFF.
        // Re-check right before touching the list; run() checked a
        // moment ago but the user may have toggled it since.
        if (!accessibilityEnabled(ctx)) {
            EventLog.log(ctx, "I", "SelfCheck",
                    "Rebind skipped: Accessibility is OFF (user choice respected)");
            return false;
        }
        try {
            android.content.ContentResolver resolver = ctx.getContentResolver();
            String raw = Settings.Secure.getString(resolver,
                    Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            if (raw == null) raw = "";
            String full = component(ctx).flattenToString();
            String shortName = component(ctx).flattenToShortString();
            List<String> others = new ArrayList<>();
            for (String part : raw.split(":")) {
                if (!part.isBlank() && !part.equalsIgnoreCase(full)
                        && !part.equalsIgnoreCase(shortName)) {
                    others.add(part);
                }
            }
            // Bug28 kill-safe: persist pending + cap counters with
            // commit() BEFORE removal, so a process kill in the gap
            // is recovered on next start (recoverPendingRebind).
            p.edit().putInt("sc_day", day).putInt("sc_count", count + 1)
                    .putLong("sc_last_rebind", now)
                    .putLong("sc_rebind_pending_at", now).commit();
            Settings.Secure.putString(resolver, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES,
                    String.join(":", others));
            String afterRemove = Settings.Secure.getString(resolver,
                    Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            if (afterRemove != null && (afterRemove.contains(full)
                    || afterRemove.contains(shortName))) {
                p.edit().remove("sc_rebind_pending_at").apply();
                EventLog.log(ctx, "W", "SelfCheck",
                        "Rebind aborted: entry still present after removal write");
                return false;
            }
            EventLog.log(ctx, "I", "SelfCheck",
                    "Rebind attempt " + (count + 1) + "/" + MAX_REBINDS_PER_DAY
                            + ": removed, re-adding");
            new Handler(Looper.getMainLooper()).postDelayed(() -> {
                try {
                    // Only re-add while our pending flag stands. If it
                    // was cleared (recovery ran / bound already), do
                    // not fight the current state.
                    if (Prefs.longSafe(p, "sc_rebind_pending_at", 0L) == 0L) return;
                    String current = Settings.Secure.getString(resolver,
                            Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
                    if (current == null) current = "";
                    List<String> parts = new ArrayList<>();
                    for (String part : current.split(":")) {
                        if (!part.isBlank()) parts.add(part);
                    }
                    boolean present = false;
                    for (String part : parts) {
                        if (part.equalsIgnoreCase(full) || part.equalsIgnoreCase(shortName)) {
                            present = true;
                        }
                    }
                    if (!present) parts.add(full);
                    Settings.Secure.putString(resolver,
                            Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES,
                            String.join(":", parts));
                    Settings.Secure.putInt(resolver, Settings.Secure.ACCESSIBILITY_ENABLED, 1);
                    p.edit().remove("sc_rebind_pending_at").apply();
                    EventLog.log(ctx, "I", "SelfCheck",
                            "Rebind: MiraHz Accessibility re-added, enabled="
                                    + accessibilityEnabled(ctx));
                } catch (Exception e) {
                    // Pending flag stays: next start recovers (Bug28).
                    EventLog.log(ctx, "E", "SelfCheck",
                            "Rebind re-add failed " + e.getClass().getSimpleName()
                                    + " " + e.getMessage()
                                    + " (recovery armed for next start)");
                }
            }, 600L);
            return true;
        } catch (Exception e) {
            EventLog.log(ctx, "E", "SelfCheck",
                    "Rebind failed " + e.getClass().getSimpleName() + " " + e.getMessage());
            return false;
        }
    }

    private static void notifyFallback(Context c, boolean usageOk) {
        SharedPreferences p = prefs(c);
        long now = System.currentTimeMillis();
        if (now - Prefs.longSafe(p, "sc_last_notify", 0L) < NOTIFY_COOLDOWN_MS) return;
        p.edit().putLong("sc_last_notify", now).apply();
        try {
            NotificationManager nm = (NotificationManager)
                    c.getSystemService(Context.NOTIFICATION_SERVICE);
            NotificationChannel channel = new NotificationChannel(
                    CHANNEL, "MiraHz self-check", NotificationManager.IMPORTANCE_DEFAULT);
            channel.setDescription(
                    "Tells you when MiraHz could not apply the refresh rate on an app");
            nm.createNotificationChannel(channel);
            PendingIntent open = PendingIntent.getActivity(
                    c, 0,
                    new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS)
                            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
            String text = usageOk
                    ? "MiraHz checked itself and Accessibility is not responding, so it has switched "
                            + "to Usage Access for now. Your Accessibility choice is saved and MiraHz will "
                            + "switch back by itself when Accessibility starts working again."
                    : "MiraHz checked itself and Accessibility is not responding. Usage Access is not "
                            + "available either, so no engine can run until a permission is given. "
                            + "Your Accessibility choice is saved.";
            Notification notif = new Notification.Builder(c, CHANNEL)
                    .setSmallIcon(R.drawable.dr_ic_bolt)
                    .setContentTitle("Accessibility is not working")
                    .setContentText(text)
                    .setStyle(new Notification.BigTextStyle().bigText(text))
                    .setContentIntent(open)
                    .addAction(new Notification.Action.Builder(null, "Accessibility settings", open).build())
                    .setAutoCancel(true)
                    .build();
            nm.notify(NOTIF_ID, notif);
        } catch (Exception e) {
            EventLog.log(c, "W", "SelfCheck",
                    "Fallback notification failed " + e.getClass().getSimpleName()
                            + " " + e.getMessage());
        }
    }

    private static void cancelNotification(Context c) {
        try {
            ((NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE)).cancel(NOTIF_ID);
        } catch (Exception ignored) {}
    }
}
