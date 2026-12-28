package com.rrs.dravion.services;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.ServiceInfo;
import android.hardware.display.DisplayManager;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.PowerManager;
import android.view.Display;

import com.rrs.dravion.Engine;
import com.rrs.dravion.EventLog;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.R;
import com.rrs.dravion.Writers;
import com.rrs.dravion.ui.DisplayCheck;
import com.rrs.dravion.ui.SelfCheck;
import com.rrs.dravion.ui.UiKit;
import com.rrs.dravion.views.TabActivity;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * Exact port of Kotlin ForegroundDetectorService.kt.
 * Monitor foreground service.
 *
 * startForeground is called promptly on EVERY start (Android kills the app
 * otherwise), a duplicate guard keeps a single 500ms usage poll loop, and the
 * notification always shows Active / Writing engine / current Hz. When the
 * Accessibility engine is bound it drives foreground changes instantly and
 * this poll only keeps Smart Session, Touch/Idle and the notification fresh;
 * when Accessibility is chosen but not bound, the poll is the Usage Access
 * fallback. Service OFF stops everything and applies nothing.
 */
public class ForegroundDetectorService extends Service {

    public static volatile boolean running = false;

    private static final String CHANNEL = "dravion_monitor";
    private static final String CHANNEL_SMART = "dravion_monitor_min";
    private static final int NOTIF_ID = 1001;
    private static final int SMART_NOTIF_ID = 1002;
    private static final long POLL_MS = 500L;
    private static final long SMART_AFTER_MS = 30 * 60_000L;
    private static final long IDLE_AFTER_MS = 5_000L;
    public static final String ACTION_SMART_APPLY = "com.rrs.dravion.SMART_APPLY";
    public static final String ACTION_SMART_DISMISS = "com.rrs.dravion.SMART_DISMISS";
    public static final String EXTRA_PKG = "pkg";
    public static final String EXTRA_BOOT_WAIT = "dr_boot_wait";
    /** Signature-level: only MiraHz itself can send SMART_APPLY/DISMISS. */
    public static final String SMART_PERMISSION = "com.rrs.dravion.permission.SMART";

    private HandlerThread thread;
    private Handler handler;
    private volatile boolean polling = false;
    // Bug23: generation guard so a stale poll loop from before an
    // OFF->ON cycle can never run alongside the new one.
    private volatile int pollGen = 0;
    private volatile boolean idleApplyInFlight = false;
    private volatile long lastIdleRetryMs = 0L;
    private volatile long firstPollAtMs = 0L;
    private volatile String lastNotifSig = "";
    private volatile boolean idleDropped = false;
    private volatile boolean ltpoChecked = false;
    private volatile boolean isLtpo = false;
    private volatile boolean fallbackLogged = false;
    private volatile boolean receiverRegistered = false;
    // 0.11.7: last desired Hz seen by the monitor, for rule transitions
    // while Accessibility drives and the same app stays in front.
    private volatile int lastDesiredHz = -999;
    private volatile String lastDesiredPkg = "";

    private final BroadcastReceiver receiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if (ACTION_SMART_APPLY.equals(action)) {
                String pkg = intent.getStringExtra(EXTRA_PKG);
                applySmartSuggestion(pkg != null ? pkg : "");
            } else if (ACTION_SMART_DISMISS.equals(action)) {
                String pkg = intent.getStringExtra(EXTRA_PKG);
                dismissSmartSuggestion(pkg != null ? pkg : "");
            } else if (Intent.ACTION_SCREEN_ON.equals(action)) {
                Handler h = handler;
                if (h != null) h.post(() -> {
                    if (Prefs.serviceOn(ForegroundDetectorService.this)) {
                        Engine.refresh(ForegroundDetectorService.this);
                    }
                });
            } else if (Intent.ACTION_SCREEN_OFF.equals(action)) {
                Handler h = handler;
                if (h != null) h.post(() -> idleDropped = false);
            }
        }
    };

    private final Runnable poll = new Runnable() {
        @Override
        public void run() {
            int gen = pollGen;
            if (!polling) return;
            try { tick(); } catch (Exception e) {
                // Bug18: tick exception log throttled, not every poll.
                EventLog.logThrottled(ForegroundDetectorService.this, "E", "Monitor",
                        "Poll failed " + e.getClass().getSimpleName() + " " + e.getMessage(),
                        "monitor-poll-fail:" + e.getClass().getSimpleName(), 60_000L);
            }
            Handler h = handler;
            if (h != null && polling && gen == pollGen) {
                h.postDelayed(this, nextPollDelayMs());
            }
        }
    };

    /**
     * Bug18: poll fast only when Usage Access is actually driving
     * detection. Screen off -> 5s, Accessibility driving -> 2s
     * (Smart Session / Touch-Idle / notification only).
     */
    private long nextPollDelayMs() {
        try {
            PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
            if (pm != null && !pm.isInteractive()) return 5_000L;
        } catch (Exception ignored) {}
        boolean accessibilityDriving = "accessibility".equals(Prefs.detection(this))
                && SelfCheck.accessibilityBound();
        return accessibilityDriving ? 2_000L : POLL_MS;
    }

    @Override
    public void onCreate() {
        super.onCreate();
        createChannels();
        registerReceiverCompat();
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        // Promptly, every start — even duplicates and even when Service is OFF.
        startForegroundPromptly();
        if (!Prefs.serviceOn(this)) {
            EventLog.log(this, "I", "Monitor", "Service OFF: monitor not started, nothing applied");
            stopForeground(STOP_FOREGROUND_REMOVE);
            stopSelf();
            return START_NOT_STICKY;
        }
        long bootWait = intent != null ? intent.getLongExtra(EXTRA_BOOT_WAIT, 0L) : 0L;
        if (bootWait > 0L) firstPollAtMs = System.currentTimeMillis() + bootWait;
        if (polling) {
            // Duplicate guard: one poll loop only, just refresh the notification.
            updateNotification(true);
            return START_STICKY;
        }
        polling = true;
        running = true;
        pollGen++;
        // Bug23: reuse the existing thread/handler when OFF->ON beat
        // onDestroy; creating a second HandlerThread leaked the old
        // one and could double the poll loop.
        if (thread == null || !thread.isAlive() || handler == null) {
            HandlerThread t = new HandlerThread("mirahz-monitor");
            t.start();
            thread = t;
            handler = new Handler(t.getLooper());
        }
        handler.removeCallbacks(poll);
        handler.post(poll);
        EventLog.log(this, "I", "Monitor",
                "Monitor started (detection=" + Prefs.detection(this)
                        + " writer=" + Prefs.writer(this) + ")");
        return START_STICKY;
    }

    private void tick() {
        if (!Prefs.serviceOn(this)) {
            EventLog.log(this, "I", "Monitor", "Service turned OFF, monitor stopping");
            polling = false;
            pollGen++;
            Handler h = handler;
            if (h != null) h.removeCallbacks(poll);
            stopForeground(STOP_FOREGROUND_REMOVE);
            stopSelf();
            return;
        }
        if (System.currentTimeMillis() < firstPollAtMs) return;

        String detection = Prefs.detection(this);
        boolean accessibilityDriving = "accessibility".equals(detection)
                && SelfCheck.accessibilityBound();
        if ("accessibility".equals(detection) && !accessibilityDriving && !fallbackLogged) {
            fallbackLogged = true;
            EventLog.log(this, "W", "Monitor",
                    "Accessibility chosen but not bound (enabled="
                            + SelfCheck.accessibilityEnabled(this) + "), "
                            + "Usage Access fallback polling");
        }
        if (accessibilityDriving) fallbackLogged = false;

        if (!accessibilityDriving) {
            // Usage Access engine, or temporary fallback while Accessibility is unbound.
            String pkg = Engine.usageForeground(this);
            if (pkg != null && !pkg.isEmpty() && !pkg.equals(getPackageName())) {
                Engine.onForeground(this, pkg);
            }
        } else {
            // 0.11.7: Accessibility only fires on app change, so a
            // schedule/battery rule flipping while the same app stays
            // in front never reapplied. Detect desired-Hz change here
            // (2s poll) and reapply once per change, no spam.
            String pkg = Engine.foregroundPkg;
            if (!pkg.isEmpty() && !pkg.equals(getPackageName())) {
                int desired = Engine.desiredHz(this, pkg);
                if (desired != lastDesiredHz || !pkg.equals(lastDesiredPkg)) {
                    boolean first = lastDesiredHz == -999;
                    lastDesiredHz = desired;
                    lastDesiredPkg = pkg;
                    if (!first && desired != Engine.currentHz) {
                        EventLog.log(this, "I", "Monitor",
                                "Rule/desired change for " + pkg + " -> "
                                        + (desired <= 0 ? "Auto" : desired + "Hz")
                                        + ", reapplying");
                        Engine.applyFor(this, pkg, true);
                    }
                }
            }
        }
        checkSmartSession();
        checkTouchIdle();
        updateNotification(false);
    }

    // ---- Smart Session: suggestion only, never auto-applies ----

    private void checkSmartSession() {
        String pkg = Engine.foregroundPkg;
        if (pkg.isEmpty() || pkg.equals(getPackageName())) return;
        long sessionMs = System.currentTimeMillis() - Engine.sessionStartMs;
        if (Engine.currentHz < 120 || sessionMs < SMART_AFTER_MS) return;
        if (pkg.equals(Engine.smartSuggestedFor)) return;
        if (Prefs.ui(this).getBoolean("dr_smart_dismiss_" + pkg, false)) return;
        Engine.smartSuggestedFor = pkg;
        Prefs.ui(this).edit().putString("dr_smart_suggest_pkg", pkg).apply();
        EventLog.log(this, "I", "Smart",
                "Smart Session: long 120Hz session in " + pkg
                        + ", 90Hz may be more stable (see Settings)");
        try {
            PendingIntent apply = PendingIntent.getBroadcast(
                    this, 1,
                    new Intent(ACTION_SMART_APPLY).setPackage(getPackageName())
                            .putExtra(EXTRA_PKG, pkg),
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
            PendingIntent dismiss = PendingIntent.getBroadcast(
                    this, 2,
                    new Intent(ACTION_SMART_DISMISS).setPackage(getPackageName())
                            .putExtra(EXTRA_PKG, pkg),
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
            String text = "Long 120Hz session in " + appLabel(pkg) + ". 90Hz may be more stable.";
            Notification notif = new Notification.Builder(this, CHANNEL_SMART)
                    .setSmallIcon(R.drawable.dr_ic_bolt)
                    .setContentTitle("Smart Session")
                    .setContentText(text)
                    .setStyle(new Notification.BigTextStyle().bigText(text))
                    .setContentIntent(openAppIntent())
                    .addAction(new Notification.Action.Builder(null, "Apply 90Hz", apply).build())
                    .addAction(new Notification.Action.Builder(null, "Dismiss", dismiss).build())
                    .setAutoCancel(true)
                    .build();
            notificationManager().notify(SMART_NOTIF_ID, notif);
        } catch (Exception e) {
            EventLog.log(this, "W", "Smart",
                    "Smart Session notification failed " + e.getClass().getSimpleName()
                            + " " + e.getMessage());
        }
    }

    private void applySmartSuggestion(String pkg) {
        if (pkg.isEmpty()) return;
        Prefs.setRateApp(this, pkg, 90);
        Prefs.ui(this).edit().remove("dr_smart_suggest_pkg").apply();
        notificationManager().cancel(SMART_NOTIF_ID);
        EventLog.log(this, "I", "Smart", "Smart Session: set " + pkg + " to 90Hz");
        if (Prefs.serviceOn(this) && pkg.equals(Engine.foregroundPkg)) {
            // Truthful pill (Bug27 principle): only after the lane write.
            Engine.applyForAsync(this, pkg, true, (ok, hz) -> {
                pill(ok ? hz + "Hz applied" : "90Hz saved · apply failed");
                updateNotification(true);
            });
        } else {
            pill(Prefs.serviceOn(this) ? "90Hz saved" : "90Hz saved · Service off");
            updateNotification(true);
        }
    }

    private void dismissSmartSuggestion(String pkg) {
        if (!pkg.isEmpty()) {
            Prefs.ui(this).edit().putBoolean("dr_smart_dismiss_" + pkg, true)
                    .remove("dr_smart_suggest_pkg").apply();
        }
        notificationManager().cancel(SMART_NOTIF_ID);
        EventLog.log(this, "I", "Smart", "Smart Session suggestion dismissed");
    }

    // ---- Touch Adaptive: non-LTPO only (LTPO panels already do this) ----

    private void checkTouchIdle() {
        if (!Prefs.ui(this).getBoolean("dr_touch_adaptive", false)) {
            if (idleDropped) restoreAfterIdle();
            return;
        }
        if (isLtpoDisplay()) return; // greyed out in Settings; never fight the panel
        String pkg = Engine.foregroundPkg;
        if (pkg.isEmpty() || pkg.equals(getPackageName())) return;
        int desired = Engine.desiredHz(this, pkg);
        if (desired >= 1 && desired <= 60) return;
        long lastTouch = DravionAccessibilityService.lastTouchMs > 0L
                ? DravionAccessibilityService.lastTouchMs : Engine.sessionStartMs;
        long idleMs = System.currentTimeMillis() - lastTouch;
        if (!idleDropped && idleMs >= IDLE_AFTER_MS) {
            // Bug3: Touch-idle writes go through the same serialized
            // Engine lane as every other apply, never Writers directly.
            long now = System.currentTimeMillis();
            if (idleApplyInFlight || now - lastIdleRetryMs < 2_000L) return;
            idleApplyInFlight = true;
            lastIdleRetryMs = now;
            Engine.applyHzAsync(this, 60, (ok, hz) -> {
                idleApplyInFlight = false;
                if (ok) {
                    idleDropped = true;
                    EventLog.log(this, "I", "Smart", "Touch Adaptive: idle, dropped to 60Hz");
                    updateNotification(true);
                }
            });
        } else if (idleDropped && idleMs < IDLE_AFTER_MS) {
            restoreAfterIdle();
        }
    }

    private void restoreAfterIdle() {
        String pkg = Engine.foregroundPkg;
        if (pkg.isEmpty() || !Prefs.serviceOn(this)) {
            idleDropped = false;
            return;
        }
        long now = System.currentTimeMillis();
        if (idleApplyInFlight || now - lastIdleRetryMs < 2_000L) return;
        idleApplyInFlight = true;
        lastIdleRetryMs = now;
        Engine.applyForAsync(this, pkg, true, (ok, hz) -> {
            idleApplyInFlight = false;
            if (ok) {
                idleDropped = false;
                EventLog.log(this, "I", "Smart", "Touch Adaptive: touch, max rate restored");
                updateNotification(true);
            }
            // On failure idleDropped stays true so the next tick retries.
        });
    }

    /** LTPO: one shared criteria (DisplayCheck), cached, log on change. */
    private boolean isLtpoDisplay() {
        if (ltpoChecked) return isLtpo;
        ltpoChecked = true;
        isLtpo = DisplayCheck.ensureLtpo(this);
        return isLtpo;
    }

    // ---- Notification: Active / Writing / Hz ----

    private void startForegroundPromptly() {
        Notification notif = buildNotification();
        try {
            if (Build.VERSION.SDK_INT >= 34) {
                startForeground(NOTIF_ID, notif, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE);
            } else {
                startForeground(NOTIF_ID, notif);
            }
        } catch (Exception e) {
            EventLog.log(this, "W", "Monitor",
                    "startForeground typed failed " + e.getClass().getSimpleName() + " "
                            + e.getMessage() + ", retrying plain");
            try {
                startForeground(NOTIF_ID, notif);
            } catch (Exception e2) {
                EventLog.log(this, "E", "Monitor",
                        "startForeground failed " + e2.getClass().getSimpleName()
                                + " " + e2.getMessage());
            }
        }
    }

    private Notification buildNotification() {
        boolean on = Prefs.serviceOn(this);
        String writer = Writers.readyName(this);
        int hz = Engine.currentHz;
        String hzLabel = hz <= 0 ? "Auto" : hz + "Hz";
        String pkg = Engine.foregroundPkg;
        String title = on ? "MiraHz Active" : "MiraHz Off";
        StringBuilder text = new StringBuilder();
        text.append("Writing · ").append(writer != null ? writer : "No writer ready");
        text.append(" · ").append(hzLabel);
        if (!pkg.isEmpty()) text.append(" · ").append(appLabel(pkg));
        return new Notification.Builder(this, CHANNEL)
                .setSmallIcon(R.drawable.dr_ic_bolt)
                .setContentTitle(title)
                .setContentText(text.toString())
                .setContentIntent(openAppIntent())
                .setOngoing(true)
                .setOnlyAlertOnce(true)
                .build();
    }

    private void updateNotification(boolean force) {
        String sig = Prefs.serviceOn(this) + "|" + Writers.readyName(this) + "|"
                + Engine.currentHz + "|" + Engine.foregroundPkg;
        if (!force && sig.equals(lastNotifSig)) return;
        lastNotifSig = sig;
        try {
            notificationManager().notify(NOTIF_ID, buildNotification());
        } catch (Exception e) {
            EventLog.log(this, "W", "Monitor",
                    "Notification update failed " + e.getClass().getSimpleName()
                            + " " + e.getMessage());
        }
    }

    private PendingIntent openAppIntent() {
        return PendingIntent.getActivity(
                this, 0,
                new Intent(this, TabActivity.class)
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP),
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    private String appLabel(String pkg) {
        try {
            return getPackageManager().getApplicationLabel(
                    getPackageManager().getApplicationInfo(pkg, 0)).toString();
        } catch (Exception e) { return pkg; }
    }

    private void pill(String msg) {
        try { UiKit.pill(this, msg); } catch (Exception e) {
            EventLog.log(this, "W", "Monitor",
                    "Pill failed " + e.getClass().getSimpleName() + " " + e.getMessage());
        }
    }

    private NotificationManager notificationManager() {
        return (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
    }

    private void createChannels() {
        try {
            NotificationManager nm = notificationManager();
            NotificationChannel monitor = new NotificationChannel(
                    CHANNEL, "MiraHz monitor", NotificationManager.IMPORTANCE_LOW);
            monitor.setDescription("Active engine, writing engine and current refresh rate");
            nm.createNotificationChannel(monitor);
            NotificationChannel smart = new NotificationChannel(
                    CHANNEL_SMART, "Smart Session", NotificationManager.IMPORTANCE_DEFAULT);
            smart.setDescription("Long-session refresh rate suggestions");
            nm.createNotificationChannel(smart);
        } catch (Exception e) {
            EventLog.log(this, "W", "Monitor",
                    "Channel create failed " + e.getClass().getSimpleName() + " " + e.getMessage());
        }
    }

    private void registerReceiverCompat() {
        if (receiverRegistered) return;
        IntentFilter filter = new IntentFilter();
        filter.addAction(ACTION_SMART_APPLY);
        filter.addAction(ACTION_SMART_DISMISS);
        filter.addAction(Intent.ACTION_SCREEN_ON);
        filter.addAction(Intent.ACTION_SCREEN_OFF);
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED);
            } else {
                // SDK 30-32 has no RECEIVER_NOT_EXPORTED flag; the
                // signature-level SMART_PERMISSION (declared in the
                // manifest) stops other apps sending SMART_APPLY.
                // System SCREEN_ON/OFF broadcasts still arrive.
                registerReceiver(receiver, filter, SMART_PERMISSION, null);
            }
            receiverRegistered = true;
        } catch (Exception e) {
            EventLog.log(this, "W", "Monitor",
                    "Receiver register failed " + e.getClass().getSimpleName()
                            + " " + e.getMessage());
        }
    }

    @Override
    public void onTaskRemoved(Intent rootIntent) {
        super.onTaskRemoved(rootIntent);
        if (Prefs.serviceOn(this)) {
            EventLog.log(this, "I", "Monitor", "Task removed, monitor keeps running");
            Engine.startMonitor(this);
        }
    }

    @Override
    public void onDestroy() {
        polling = false;
        pollGen++;
        running = false;
        if (handler != null) handler.removeCallbacks(poll);
        if (thread != null) thread.quitSafely();
        thread = null;
        handler = null;
        if (receiverRegistered) {
            try { unregisterReceiver(receiver); } catch (Exception ignored) {}
            receiverRegistered = false;
        }
        EventLog.log(this, "I", "Monitor", "Monitor stopped");
        super.onDestroy();
    }

    /** Android 15+ FGS timeout: stop cleanly + log, never crash.
     *  (specialUse is normally exempt; some OEM builds still call
     *  this, and the default would kill the process.) */
    @Override
    public void onTimeout(int startId) {
        EventLog.log(this, "W", "Monitor",
                "Foreground service timeout (Android 15+), stopping monitor");
        polling = false;
        pollGen++;
        stopForeground(STOP_FOREGROUND_REMOVE);
        stopSelf();
    }

    @Override
    public IBinder onBind(Intent intent) { return null; }
}
