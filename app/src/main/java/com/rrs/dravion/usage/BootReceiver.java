package com.rrs.dravion.usage;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;

import com.rrs.dravion.Engine;
import com.rrs.dravion.EventLog;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.services.DravionRateOverlayService;
import com.rrs.dravion.services.ForegroundDetectorService;
import com.rrs.dravion.ui.SelfCheck;

/**
 * Start after restart (default ON).
 *
 * Bug30: goAsync() has a ~10s system budget; the old flow slept
 * 5s + 3s and then ran SelfCheck inside it, risking a timeout kill
 * before finish(). Now the pending result finishes as soon as the
 * monitor/overlay starts are issued (short settle wait only), and
 * the Accessibility self-check runs later on a Handler — the monitor
 * FGS keeps the process alive for it. Overlay start is permission-
 * checked and failure-logged, never assumed.
 */
public class BootReceiver extends BroadcastReceiver {

    @Override
    public void onReceive(Context context, Intent intent) {
        String action = intent.getAction();
        if (action == null) return;
        // 0.12.0: QUICKBOOT_POWERON is what some Xiaomi/Samsung/HTC
        // builds send instead of BOOT_COMPLETED after a fast reboot.
        if (!Intent.ACTION_BOOT_COMPLETED.equals(action)
                && !Intent.ACTION_MY_PACKAGE_REPLACED.equals(action)
                && !"android.intent.action.QUICKBOOT_POWERON".equals(action)
                && !"com.htc.intent.action.QUICKBOOT_POWERON".equals(action)) return;
        Context ctx = context.getApplicationContext();
        if (!Prefs.boolSafe(ctx, "dr_boot_autostart", true)) {
            EventLog.log(ctx, "I", "Boot", "Start after restart is OFF, not starting (" + action + ")");
            return;
        }
        if (!Prefs.serviceOn(ctx)) {
            // Monitor stays off, but the refresh overlay is its
            // own setting: restart it if it was on.
            EventLog.log(ctx, "I", "Boot", "Service is OFF, monitor not starting after restart (" + action + ")");
            startOverlayIfWanted(ctx);
            return;
        }
        // Kill-safe Accessibility rebind recovery first (Bug28): if a
        // rebind was interrupted by process death, restore the entry.
        try { SelfCheck.recoverPendingRebind(ctx); } catch (Exception ignored) {}
        PendingResult pending = goAsync();
        long waitMs = Intent.ACTION_MY_PACKAGE_REPLACED.equals(action)
                ? 1_000L : 3_000L;
        Thread t = new Thread(() -> {
            try {
                Thread.sleep(waitMs);
                startMonitor(ctx, waitMs);
                startOverlayIfWanted(ctx);
            } catch (Exception e) {
                EventLog.log(ctx, "E", "Boot",
                        "Boot start failed " + e.getClass().getSimpleName() + " " + e.getMessage());
            } finally {
                // Finish well inside the goAsync budget (Bug30).
                pending.finish();
            }
            // Accessibility may still be binding; verify enabled-vs-bound
            // a few seconds later, outside goAsync. The monitor FGS
            // keeps the process alive; if it died anyway, the next app
            // open / monitor tick re-runs the fallback logic.
            new Handler(Looper.getMainLooper()).postDelayed(() -> {
                try {
                    String result = SelfCheck.run(ctx, "boot self-check");
                    EventLog.log(ctx, "I", "Boot",
                            "Boot self-check done (" + action + "): " + result);
                } catch (Exception e) {
                    EventLog.log(ctx, "E", "Boot",
                            "Boot self-check failed " + e.getClass().getSimpleName()
                                    + " " + e.getMessage());
                }
            }, 6_000L);
        }, "mirahz-boot");
        t.setDaemon(true);
        t.start();
    }

    private void startMonitor(Context ctx, long waitMs) {
        try {
            Intent intent = new Intent(ctx, ForegroundDetectorService.class)
                    .putExtra(ForegroundDetectorService.EXTRA_BOOT_WAIT, 0L);
            ctx.startForegroundService(intent);
            EventLog.log(ctx, "I", "Boot", "Monitor started after " + waitMs + "ms wait");
        } catch (Exception e) {
            EventLog.log(ctx, "E", "Boot",
                    "Monitor FGS start failed " + e.getClass().getSimpleName() + " "
                            + e.getMessage() + ", retrying via Engine");
            Engine.startMonitor(ctx);
        }
    }

    private void startOverlayIfWanted(Context ctx) {
        if (!Prefs.boolSafe(ctx, "dr_show_refresh_rate", false)) return;
        if (!Settings.canDrawOverlays(ctx)) {
            EventLog.log(ctx, "W", "Boot",
                    "Overlay was on but overlay permission is missing, not starting");
            return;
        }
        try {
            ctx.startService(new Intent(ctx, DravionRateOverlayService.class));
            EventLog.log(ctx, "I", "Boot", "Overlay restarted after boot");
        } catch (Exception e) {
            // Background-start restriction or OEM block: log honestly;
            // turning Show refresh rate off/on in the app restarts it.
            EventLog.log(ctx, "W", "Boot",
                    "Overlay boot start failed " + e.getClass().getSimpleName() + " " + e.getMessage()
                            + " (toggle Show refresh rate in the app to restart it)");
        }
    }
}
