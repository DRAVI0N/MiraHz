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
import com.rrs.dravion.PopupHold;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.RateWriter;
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
    private static volatile ForegroundDetectorService instance;

    /** Re-run the poll loop now (battery switch toggled in Settings,
     *  so a faster/slower interval applies at once, not next tick). */
    public static void pokePoll() {
        ForegroundDetectorService s = instance;
        if (s == null) return;
        Handler h = s.handler;
        if (h == null) return;
        // Chowkidar BUG-1: remove+post must run ON the handler
        // thread. From the main thread it raced a poll tick that
        // was already running: removeCallbacks cannot stop the
        // running copy, both copies then rescheduled themselves
        // and two permanent poll loops ran (battery switch making
        // drain worse). Serialised on the handler thread, the
        // remove always lands between ticks.
        h.post(() -> {
            if (!s.polling) return;
            h.removeCallbacks(s.poll);
            h.post(s.poll);
        });
    }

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
    // Chowkidar round 5 Bug 2: idle state belongs to one app.
    private volatile String idlePkg = "";
    private volatile boolean ltpoChecked = false;
    private volatile boolean isLtpo = false;
    private volatile boolean fallbackLogged = false;
    private volatile boolean receiverRegistered = false;
    // 0.11.7: last desired Hz seen by the monitor, for rule transitions
    // while Accessibility drives and the same app stays in front.
    private volatile int lastDesiredHz = -999;
    private volatile String lastDesiredPkg = "";
    // 0.12.3 reconcile watchdog state (desired vs current vs keys).
    private volatile String reconcileKey = "";
    private volatile int reconcileCount = 0;
    private volatile long lastReconcileMs = 0L;
    // 0.12.8 actual-rate watchdog: when the panel itself reads
    // below the forced desired rate (keys correct or not).
    private volatile long actualMismatchSinceMs = 0L;
    // 0.12.3 usage-rescue candidate confirmation state.
    private volatile String rescueCandidate = "";
    private volatile long rescueCandidateSinceMs = 0L;
    private volatile long lastRescueQueryMs = 0L;
    private volatile String lastRescuePkg = "";
    private volatile long rescuePendingSinceMs = 0L;
    private volatile long screenOffAtMs = 0L;
    private volatile long lastRescueAtMs = 0L;
    // 0.12.7 popup hold (Usage engine) + watchdog rescue state.
    private volatile String popupPendingPkg = "";
    private volatile String popupPendingFg = "";
    private volatile long popupPendingSinceMs = 0L;
    private volatile long popupLastEvalMs = 0L;
    private volatile long lastPopupEventQueryMs = 0L;
    private volatile int popupPrevEvent = PopupHold.EV_NONE;
    // 0.12.14: window-evidence cache (getWindows IPC at most 1/s
    // while a popup is held; first sight always queries fresh).
    private volatile String popupWinKey = "";
    private volatile long popupWinAtMs = 0L;
    private volatile int[] popupWinPct = {-1, -1, -1};
    // Chowkidar R1: when STOPPED was first seen for the pending
    // candidate; the grace measures persistence from here.
    private volatile long popupStoppedSinceMs = 0L;
    private volatile String watchdogKey = "";
    private volatile int watchdogCount = 0;
    private volatile long lastWatchdogQueryMs = 0L;
    private volatile String lastRescueKey = "";
    private volatile long lastRescueDoneMs = 0L;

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
                    // Round 5 Bug 4/5: wake now, not next 30s tick;
                    // screen-off time must not count as a long
                    // session or a long touch-idle.
                    long now = System.currentTimeMillis();
                    // Round 6 Bug 3: exclude screen-off time from
                    // the session, do not erase the whole session
                    // on a brief lock/unlock.
                    if (screenOffAtMs > 0L && Engine.sessionStartMs > 0L) {
                        // Round 7 Bug 2: clamp the shift (clock
                        // moved backwards, or session began while
                        // the screen was already off).
                        long shift = Math.max(0L, Math.min(
                                now - screenOffAtMs,
                                Math.max(0L, screenOffAtMs
                                        - Engine.sessionStartMs)));
                        Engine.sessionStartMs = Math.min(now,
                                Engine.sessionStartMs + shift);
                    } else {
                        Engine.sessionStartMs = now;
                    }
                    screenOffAtMs = 0L;
                    popupPendingPkg = "";
                    popupPendingFg = "";
                    popupPrevEvent = PopupHold.EV_NONE;
                    DravionAccessibilityService.lastTouchMs = now;
                    idleDropped = false;
                    idlePkg = "";
                    if (Prefs.serviceOn(ForegroundDetectorService.this)) {
                        Engine.refresh(ForegroundDetectorService.this);
                    }
                    updateNotification(true);
                    pokePoll();
                });
            } else if (Intent.ACTION_SCREEN_OFF.equals(action)) {
                Handler h = handler;
                if (h != null) h.post(() -> {
                    screenOffAtMs = System.currentTimeMillis();
                    popupPendingPkg = "";
                    popupPendingFg = "";
                    popupPrevEvent = PopupHold.EV_NONE;
                    idleDropped = false;
                    idlePkg = "";
                });
            }
        }
    };

    private final Runnable poll = new Runnable() {
        @Override
        public void run() {
            int gen = pollGen;
            if (!polling) return;
            // One loop only, ever: drop any duplicate queued copy
            // of this runnable before ticking/rescheduling.
            Handler self = handler;
            if (self != null) self.removeCallbacks(this);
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
        // Battery switch "Fast background checks" OFF slows every
        // lane (Usage 0.5s->2s, Accessibility 2s->10s, screen-off
        // 5s->30s): fewer wakeups, slower detection/repair. Core
        // rate apply on a real app switch is unchanged.
        boolean fast = Prefs.battOn(this, Prefs.BATT_FAST_CHECKS);
        try {
            PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
            if (pm != null && !pm.isInteractive()) return fast ? 5_000L : 30_000L;
        } catch (Exception ignored) {}
        boolean accessibilityDriving = "accessibility".equals(Prefs.detection(this))
                && SelfCheck.accessibilityBound();
        if (accessibilityDriving) return fast ? 2_000L : 10_000L;
        return fast ? POLL_MS : 2_000L;
    }

    /** Screen-off: no rate writes, no usage queries (Chowkidar
     *  round 4 B2). SCREEN_ON refresh + the next tick apply any
     *  desired change that crossed while the screen was off,
     *  because lastDesired is not consumed in the dark. */
    private boolean screenOn() {
        try {
            PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
            return pm == null || pm.isInteractive();
        } catch (Exception ignored) { return true; }
    }

    @Override
    public void onCreate() {
        super.onCreate();
        instance = this;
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
        if (!screenOn()) return;
        if (idleDropped && !idlePkg.equals(Engine.foregroundPkg)) {
            idleDropped = false;
            idlePkg = "";
        }
        boolean rescuePending = false;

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
                // Round 5 Bug 1: a transient popup (Game Space,
                // screenshot, IME) must never be reconciled: its
                // Auto/Others rate would steal the game's rate.
                // onForeground holds + logs; nothing else runs.
                if (Engine.isTransientForeground(this, pkg)) {
                    Engine.onForeground(this, pkg);
                } else if (usagePopupHold(pkg)) {
                    // 0.12.7: any app's floating popup over a
                    // forced-rate app (Usage engine has no window
                    // size; lifecycle events decide). Hold the
                    // tracked app's rate, keep reconciling IT.
                    String fg = Engine.foregroundPkg;
                    if (!idleDropped && !idleApplyInFlight) {
                        reconcile(fg, Engine.desiredHz(this, fg));
                    }
                } else {
                boolean switched = !pkg.equals(Engine.foregroundPkg);
                if (switched) { idleDropped = false; idlePkg = ""; }
                // Chowkidar round 4 B3: same app + Touch Adaptive
                // idle drop in effect/in flight: re-announcing the
                // foreground every tick re-applied the full rate,
                // idleDropped stuck true and reconcile stayed
                // blocked. Skip until touch restore or app switch.
                if (switched || (!idleDropped && !idleApplyInFlight)) {
                    Engine.onForeground(this, pkg);
                }
                if (!idleDropped && !idleApplyInFlight) {
                    reconcile(pkg, Engine.desiredHz(this, pkg));
                }
                }
            }
        } else {
            // 0.12.3 reconcile watchdog. Before, this branch only
            // reapplied on a desired-Hz CHANGE and skipped the
            // first tick, so one failed/missed apply (or Game
            // Space/system deleting the keys) left the game on
            // Auto forever while the same app stayed in front.
            // Now every tick compares desired vs current vs the
            // actual stored keys and re-applies, throttled and
            // capped so a failing writer cannot spam.
            rescuePending = checkUsageRescue();
            String pkg = Engine.foregroundPkg;
            // Chowkidar round 4 B1: while a rescue candidate is
            // being confirmed the tracked foreground may be stale
            // (launcher Auto over a game at 120Hz). Neither the
            // desired-change apply nor reconcile may re-assert it,
            // and lastDesired must not be consumed.
            if (!pkg.isEmpty() && !rescuePending) {
                int desired = Engine.desiredHz(this, pkg);
                if (desired != lastDesiredHz || !pkg.equals(lastDesiredPkg)) {
                    boolean first = lastDesiredHz == -999;
                    // B8: an apply blocked by an idle transition is
                    // not consumed; it retries next tick even with
                    // the watchdog OFF.
                    boolean blocked = desired != Engine.currentHz
                            && (idleDropped || idleApplyInFlight)
                            && !pkg.equals(getPackageName());
                    if (!blocked) {
                        lastDesiredHz = desired;
                        lastDesiredPkg = pkg;
                    }
                    if (desired != Engine.currentHz) {
                        if (!first) {
                            EventLog.log(this, "I", "Monitor",
                                    "Rule/desired change for " + pkg + " -> "
                                            + (desired <= 0 ? "Auto" : desired + "Hz")
                                            + ", reapplying");
                        }
                        // Chowkidar B3: a desired change (schedule /
                        // power / battery crossing, first tick) is
                        // core apply, not watchdog work: it applies
                        // even with Rate watchdog OFF. The watchdog
                        // switch only stops periodic key re-checks.
                        if (!idleDropped && !idleApplyInFlight
                                && !pkg.equals(getPackageName())) {
                            Engine.reconcileApply(this, pkg);
                        }
                    }
                }
                // While a rescue candidate is being confirmed the
                // tracked foreground may be stale (e.g. MiraHz
                // itself); do not re-assert its Auto over the game.
                // Own package: Accessibility dispatch already
                // applied MiraHz's rate on open; reconciling it
                // could re-assert Auto over a game whose switch
                // was missed (Chowkidar BUG-3, old code skipped it).
                if (!idleDropped && !idleApplyInFlight
                        && !pkg.equals(getPackageName())) {
                    reconcile(pkg, desired);
                }
            }
        }
        // 0.12.7 watchdog rescue (both engines): Auto slipped in
        // while the forced app is still present behind a popup.
        if (!idleDropped && !idleApplyInFlight) watchdogRescue();
        // Round 5 Bug 3: stale tracked foreground must not drive
        // Smart/Touch while a rescue candidate is pending either.
        if (!rescuePending) {
            checkSmartSession();
            checkTouchIdle();
        }
        updateNotification(false);
    }


    /**
     * 0.12.7 Usage-engine popup hold. Usage Access reports the
     * popup app as most-recent, exactly like a real switch, and
     * has no window size. The lifecycle signal separates them:
     * floating popup = tracked forced app PAUSED but not STOPPED
     * (still visible behind); real fullscreen switch = STOPPED;
     * split-screen = both RESUMED. 0.12.14: both-RESUMED holds
     * (freeform popup looks identical; forced app still visible,
     * popup never counted), STOPPED dispatches only after a
     * confirmation grace, and readable Accessibility windows
     * prove popup vs fullscreen/split by bounds first. No
     * readable events = confirmation delay, then dispatch
     * (watchdog rescue is the backstop). Every app, no list.
     * Returns true while the candidate must be held.
     */
    private boolean usagePopupHold(String pkg) {
        String fg = Engine.foregroundPkg;
        if (fg.isEmpty() || fg.equals(pkg) || fg.equals(getPackageName())) {
            popupPendingPkg = "";
            return false;
        }
        int prevDesired = Engine.desiredHz(this, fg);
        int explicit = Engine.explicitRateForApp(this, pkg);
        if (prevDesired <= 0 || explicit > 0) {
            popupPendingPkg = "";
            return false;
        }
        // 0.12.14: window evidence first, when Accessibility is
        // bound (even while Usage drives). Forced app still
        // fullscreen behind the candidate (or candidate floats
        // over it) = popup, never counted, whatever the
        // lifecycle events say. Candidate fullscreen with the
        // forced app gone/shrunk = proven real switch, dispatch
        // even if lifecycle still says PAUSED/RESUMED. True
        // split-screen (tiling, non-overlapping) also dispatches.
        String winKey = pkg + ">" + fg;
        long winNow = System.currentTimeMillis();
        if (!winKey.equals(popupWinKey)
                || winNow - popupWinAtMs >= 1_000L) {
            popupWinKey = winKey;
            popupWinAtMs = winNow;
            popupWinPct = DravionAccessibilityService
                    .windowPercentsOf(pkg, fg);
        }
        int[] pct = popupWinPct;
        if (pct[0] >= 0 || pct[1] >= 0) {
            if (PopupHold.isSplitScreen(pct[0], pct[1], pct[2])) {
                popupPendingPkg = "";
                return false;
            }
            // Hold evidence before fullscreen dispatch, incl.
            // full-bounds popup covering prev 75-84% (R1 Bug 2).
            if (pct[1] >= PopupHold.FULLSCREEN_PCT
                    || (pct[0] >= 0
                            && pct[0] < PopupHold.FULLSCREEN_PCT
                            && pct[1] >= 50
                            && pct[2] >= PopupHold.POPUP_OVERLAP_PCT)
                    || (pct[0] >= PopupHold.FULLSCREEN_PCT
                            && pct[1] >= PopupHold.FULL_BOUNDS_PREV_PCT
                            && pct[2]
                                    >= PopupHold.FULL_BOUNDS_OVERLAP_PCT)) {
                Engine.notePopupHold(this, pkg, fg, "usage-window");
                return true;
            }
            if (pct[0] >= PopupHold.FULLSCREEN_PCT
                    && pct[1] < PopupHold.FULLSCREEN_PCT) {
                popupPendingPkg = "";
                return false;
            }
        }
        long now = System.currentTimeMillis();
        // Cache is keyed by candidate AND tracked fg, and a
        // continuity break (screen off / tick gap over 2 min)
        // clears it: a PAUSED cached before a long lock must
        // not hold a fullscreen unlock forever (Chowkidar R2).
        // A continuously evaluated popup chat keeps its cache.
        if (!pkg.equals(popupPendingPkg) || !fg.equals(popupPendingFg)
                || now - popupLastEvalMs > 120_000L) {
            popupPendingPkg = pkg;
            popupPendingFg = fg;
            popupPendingSinceMs = now;
            lastPopupEventQueryMs = 0L;
            popupPrevEvent = PopupHold.EV_NONE;
            popupStoppedSinceMs = 0L;
        }
        popupLastEvalMs = now;
        if (now - lastPopupEventQueryMs >= 1_000L) {
            lastPopupEventQueryMs = now;
            int ev = (int) Engine.usageLastEvent(this, fg)[0];
            // A PAUSED/RESUMED seen for this pending popup never
            // ages out: UsageEvents only reaches back 10 minutes,
            // so a longer popup chat would otherwise decay to
            // EV_NONE and steal Auto at minute 10 (0.12.14: the
            // both-RESUMED freeform popup had exactly this hole).
            // Only a fresh lifecycle event replaces it; a real
            // switch produces a fresh STOPPED.
            if (ev != PopupHold.EV_NONE
                    || (popupPrevEvent != PopupHold.EV_PAUSED
                            && popupPrevEvent != PopupHold.EV_RESUMED)) {
                if (ev == PopupHold.EV_STOPPED
                        && popupPrevEvent != PopupHold.EV_STOPPED) {
                    popupStoppedSinceMs = now;
                } else if (ev != PopupHold.EV_STOPPED
                        && ev != PopupHold.EV_NONE) {
                    popupStoppedSinceMs = 0L;
                }
                popupPrevEvent = ev;
            }
        }
        PopupHold.Decision d = PopupHold.usageSwitch(popupPrevEvent,
                prevDesired, explicit, popupPendingSinceMs, now,
                popupStoppedSinceMs);
        if (d == PopupHold.Decision.DISPATCH) {
            popupPendingPkg = "";
            return false;
        }
        Engine.notePopupHold(this, pkg, fg, "usage");
        return true;
    }

    /**
     * 0.12.7 watchdog rescue: if a wrong rate (Auto) landed while
     * the last forced app is still present -- fullscreen window
     * behind a popup (Accessibility) or paused-not-stopped /
     * resumed-after (Usage events) -- restore its rate and make
     * it the tracked foreground again. Never rescues over an
     * explicit per-app rate, split-screen, a real switch (forced
     * app stopped/gone), MiraHz itself, or Service OFF (tick
     * already returned). Capped retries, throttled log.
     */
    private void watchdogRescue() {
        try {
            String forced = Engine.lastForcedPkg;
            String tracked = Engine.foregroundPkg;
            // Keep the rescue memory fresh through a long game
            // session: while the forced app is tracked at its
            // correct rate, its timestamp must not age out.
            if (!forced.isEmpty() && forced.equals(tracked)
                    && Engine.currentHz == Engine.desiredHz(this, forced)
                    && Engine.currentHz > 0) {
                Engine.lastForcedAtMs = System.currentTimeMillis();
            }
            if (forced.isEmpty() || tracked.isEmpty()
                    || forced.equals(tracked)
                    || tracked.equals(getPackageName())
                    || Engine.isTransientForeground(this, tracked)) {
                watchdogKey = "";
                watchdogCount = 0;
                return;
            }
            int forcedDesired = Engine.desiredHz(this, forced);
            if (forcedDesired <= 0
                    || Engine.currentHz == forcedDesired
                    || System.currentTimeMillis() - Engine.lastForcedAtMs
                            > 1_800_000L) {
                watchdogKey = "";
                watchdogCount = 0;
                return;
            }
            String key = tracked + ">" + forced + ":" + forcedDesired;
            if (!key.equals(watchdogKey)) {
                watchdogKey = key;
                watchdogCount = 0;
            }
            if (watchdogCount >= 5) return;
            if (key.equals(lastRescueKey)
                    && System.currentTimeMillis() - lastRescueDoneMs
                            < 30_000L) {
                return;
            }
            long now = System.currentTimeMillis();
            if (now - lastWatchdogQueryMs < 2_000L) return;
            lastWatchdogQueryMs = now;
            int windowPct = DravionAccessibilityService
                    .windowPercentOf(forced);
            int trackedPct = DravionAccessibilityService
                    .windowPercentOf(tracked);
            long[] forcedEv = Engine.usageLastEvent(this, forced);
            long trackedResumedAt = Engine.usageLastEvent(this, tracked)[1];
            if (!PopupHold.shouldRescue(Engine.explicitRateForApp(this, tracked),
                    forcedDesired, Engine.currentHz, windowPct, trackedPct,
                    (int) forcedEv[0], forcedEv[1], trackedResumedAt)) {
                return;
            }
            watchdogCount++;
            lastRescueKey = key;
            lastRescueDoneMs = System.currentTimeMillis();
            EventLog.logThrottled(this, "W", "Monitor",
                    "Watchdog rescue: " + forced + " still present over "
                            + tracked + ", restoring " + forcedDesired
                            + "Hz (try " + watchdogCount + "/5)",
                    "watchdog-rescue:" + key, 60_000L);
            Engine.onForeground(this, forced);
            // If the tracked app was really fullscreen, the
            // recheck re-dispatches it; no stuck hold.
            DravionAccessibilityService.pokeHoldRecheck();
        } catch (Throwable ignored) {
            // Watchdog must never break the poll loop.
        }
    }

    /**
     * 0.12.3: desired vs current vs stored keys. Re-applies when
     * they disagree; reset when everything agrees again or the
     * app/desired changes.
     *
     * 0.12.8 actual-rate watchdog (phone log 2026-12-31 01:26):
     * Free Fire foreground capped 60Hz twice (window vote 60,
     * GameSpace setGameRefreshRate 60), LogFox settled 90Hz, no
     * MiraHz write in the whole 10s window. The keys no longer
     * held 120 (SmartHertz was also running / GameSpace or the
     * system reset them) yet dedupe + an 8s-then-60s reconcile
     * ladder left the game capped. Now reconcile ALSO reads the
     * real panel mode rate: a forced desired rate with the panel
     * sustained below it force-reapplies on a capped ladder
     * (immediate, 4s, 8s, 15s, 30s, 60s), and the log line
     * carries desired/actual/keys so the next phone log proves
     * which culprit it was: keys changed = outside writer;
     * keys correct + panel still capped after rewrites =
     * GameSpace/game window vote. LTPO panels are exempt (their
     * mode legitimately drops at idle); Touch-idle and screen-off
     * are already gated by the callers/tick.
     */
    private void reconcile(String pkg, int desired) {
        // Battery switch OFF: no key reads, no watchdog re-apply.
        // A normal app switch still applies its rate.
        if (!Prefs.battOn(this, Prefs.BATT_RECONCILE)) return;
        // Screen off: never write rates (Touch-idle drop + lock
        // would otherwise re-apply 120Hz in the dark, BUG-2).
        try {
            PowerManager pm = (PowerManager)
                    getSystemService(Context.POWER_SERVICE);
            if (pm != null && !pm.isInteractive()) return;
        } catch (Exception ignored) {}
        boolean keysOk = RateWriter.matchesDesired(this, desired);
        int actual = desired > 0 && !isLtpoDisplay()
                ? DisplayCheck.actualHz(this) : 0;
        boolean actualOk = desired <= 0 || actual == 0
                || actual >= desired - 5;
        long now = System.currentTimeMillis();
        if (!actualOk) {
            if (actualMismatchSinceMs == 0L) actualMismatchSinceMs = now;
        } else {
            actualMismatchSinceMs = 0L;
        }
        if (desired == Engine.currentHz && keysOk && actualOk) {
            reconcileKey = "";
            reconcileCount = 0;
            return;
        }
        String key = pkg + ":" + desired;
        if (!key.equals(reconcileKey)) {
            reconcileKey = key;
            reconcileCount = 0;
            lastReconcileMs = 0L;
        }
        // Panel-only mismatch (keys already correct): give the
        // switch animation / mode change ~3s to settle before
        // fighting it, so a normal app switch never rewrites.
        // Keys mismatch or desired!=current acts at once.
        boolean panelOnly = desired == Engine.currentHz && keysOk
                && !actualOk;
        if (panelOnly && now - actualMismatchSinceMs < 3_000L) return;
        long[] ladder = {0L, 4_000L, 8_000L, 15_000L, 30_000L, 60_000L};
        long interval = ladder[Math.min(reconcileCount, ladder.length - 1)];
        if (now - lastReconcileMs < interval) return;
        lastReconcileMs = now;
        reconcileCount++;
        if (!keysOk && desired == Engine.currentHz) {
            EventLog.logThrottled(this, "W", "Monitor",
                    "Refresh keys changed outside MiraHz for " + pkg
                            + " (" + RateWriter.keysSummary(this)
                            + "), re-applying "
                            + (desired <= 0 ? "Auto" : desired + "Hz")
                            + " actual=" + actual + "Hz",
                    "keys-reset:" + key, 60_000L);
        } else if (!actualOk) {
            EventLog.logThrottled(this, "W", "Monitor",
                    "Panel capped below desired for " + pkg
                            + ": desired=" + desired + "Hz actual="
                            + actual + "Hz keys="
                            + RateWriter.keysSummary(this)
                            + ", force re-applying (try "
                            + reconcileCount + ")",
                    "panel-capped:" + key + ":" + actual, 60_000L);
        }
        Engine.reconcileApply(this, pkg);
    }

    /**
     * 0.12.3: Accessibility missed/held a real app switch (game
     * splash held as popup, event lost, process restart). If
     * Usage Access shows a different app with a forced desired
     * rate used after the tracked foreground, confirmed on two
     * checks at least 3s apart, dispatch it. Returns true while
     * a candidate is pending confirmation.
     */
    private boolean checkUsageRescue() {
        // Battery switch OFF: no UsageStats query at all.
        if (!Prefs.battOn(this, Prefs.BATT_USAGE_RESCUE)) {
            rescueCandidate = "";
            return false;
        }
        long now = System.currentTimeMillis();
        if (now - lastRescueQueryMs < 4_000L) {
            return !rescueCandidate.isEmpty();
        }
        lastRescueQueryMs = now;
        try {
            PowerManager pm = (PowerManager)
                    getSystemService(Context.POWER_SERVICE);
            if (pm != null && !pm.isInteractive()) {
                rescueCandidate = "";
                return false;
            }
        } catch (Exception ignored) {}
        String cand = Engine.usageRescueCandidate(this);
        if (cand == null || cand.isEmpty() || cand.equals(getPackageName())
                || Engine.isTransientForeground(this, cand)) {
            rescueCandidate = "";
            return false;
        }
        int desired = Engine.forcedRateForApp(this, cand);
        boolean fgStale = Engine.foregroundPkg.isEmpty()
                || Engine.foregroundPkg.equals(getPackageName());
        // Popup protection (Chowkidar S3): a tracked app with a
        // forced rate correctly applied (game at 120Hz) is never
        // rescued over; the candidate is a popup Accessibility
        // deliberately held.
        boolean fgHeldCorrectly = !fgStale
                && Engine.forcedRateForApp(this, Engine.foregroundPkg) > 0
                && Engine.currentHz
                        == Engine.desiredHz(this, Engine.foregroundPkg);
        // Idle-dropped game (intentional 60Hz) and any tracked
        // app whose forced rate is at least the candidate's are
        // never rescued over: the candidate is a popup, not a
        // missed switch (Chowkidar round 2).
        boolean fgRateWins = !fgStale && desired <= Engine
                .forcedRateForApp(this, Engine.foregroundPkg);
        if (desired <= 0 || fgHeldCorrectly || fgRateWins || idleDropped
                || (desired == Engine.currentHz && !fgStale)) {
            rescueCandidate = "";
            return false;
        }
        if (cand.equals(lastRescuePkg) && now - lastRescueAtMs < 30_000L) {
            rescueCandidate = "";
            return false;
        }
        // Round 5 Bug 7: cap total pending time so a candidate
        // that keeps changing cannot starve reconcile forever.
        if (rescueCandidate.isEmpty()) rescuePendingSinceMs = now;
        if (now - rescuePendingSinceMs > 15_000L) {
            rescueCandidate = "";
            rescuePendingSinceMs = 0L;
            return false;
        }
        if (!cand.equals(rescueCandidate)) {
            rescueCandidate = cand;
            rescueCandidateSinceMs = now;
            return true;
        }
        if (now - rescueCandidateSinceMs < 3_000L) return true;
        rescueCandidate = "";
        lastRescuePkg = cand;
        lastRescueAtMs = now;
        EventLog.log(this, "I", "Monitor",
                "Usage rescue: " + cand + " is in front but Accessibility "
                        + "tracked " + (Engine.foregroundPkg.isEmpty()
                                ? "nothing" : Engine.foregroundPkg)
                        + ", applying " + desired + "Hz");
        Engine.onForeground(this, cand);
        return false;
    }

    // ---- Smart Session: suggestion only, never auto-applies ----

    private void checkSmartSession() {
        String pkg = Engine.foregroundPkg;
        if (pkg.isEmpty() || pkg.equals(getPackageName())) return;
        long sessionMs = System.currentTimeMillis() - Engine.sessionStartMs;
        if (Engine.currentHz < 120 || sessionMs < SMART_AFTER_MS) return;
        if (pkg.equals(Engine.smartSuggestedFor)) return;
        if (Prefs.boolSafe(this, "dr_smart_dismiss_" + pkg, false)) return;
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
        if (!Prefs.boolSafe(this, "dr_touch_adaptive", false)) {
            if (idleDropped) restoreAfterIdle();
            return;
        }
        // Round 6 Bug 1: touch signal only exists while
        // Accessibility is bound. Without it an idle drop could
        // never restore (usage mode stuck at 60Hz).
        if (!SelfCheck.accessibilityBound()) {
            if (idleDropped) restoreAfterIdle();
            return;
        }
        if (isLtpoDisplay()) return; // greyed out in Settings; never fight the panel
        String pkg = Engine.foregroundPkg;
        if (pkg.isEmpty() || pkg.equals(getPackageName())) return;
        int desired = Engine.desiredHz(this, pkg);
        if (desired >= 1 && desired <= 60) {
            // Idle drop is moot at a 60Hz desired rate; never let
            // the flag stick and block a later crossing.
            idleDropped = false;
            idlePkg = "";
            return;
        }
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
            String dropPkg = pkg;
            Engine.applyHzAsync(this, 60, (ok, hz) -> {
                // Only if that app is still in front: a slow apply
                // must not stick the flag on the next app. Order:
                // pkg, flag, in-flight LAST (round 6 Bug 2 race).
                if (ok && dropPkg.equals(Engine.foregroundPkg)) {
                    idlePkg = dropPkg;
                    idleDropped = true;
                    EventLog.log(this, "I", "Smart", "Touch Adaptive: idle, dropped to 60Hz");
                    updateNotification(true);
                }
                idleApplyInFlight = false;
            });
        } else if (idleDropped && idleMs < IDLE_AFTER_MS) {
            restoreAfterIdle();
        }
    }

    private void restoreAfterIdle() {
        String pkg = Engine.foregroundPkg;
        if (pkg.isEmpty() || !Prefs.serviceOn(this)) {
            idleDropped = false;
            idlePkg = "";
            return;
        }
        long now = System.currentTimeMillis();
        if (idleApplyInFlight || now - lastIdleRetryMs < 2_000L) return;
        idleApplyInFlight = true;
        lastIdleRetryMs = now;
        Engine.applyForAsync(this, pkg, true, (ok, hz) -> {
            if (ok) {
                idleDropped = false;
                idlePkg = "";
                EventLog.log(this, "I", "Smart", "Touch Adaptive: touch, max rate restored");
                updateNotification(true);
            }
            idleApplyInFlight = false;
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
        if (instance == this) instance = null;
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
