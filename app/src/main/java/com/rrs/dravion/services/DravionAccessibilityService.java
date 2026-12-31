package com.rrs.dravion.services;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.content.Intent;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityWindowInfo;

import com.rrs.dravion.Engine;
import com.rrs.dravion.EventLog;
import com.rrs.dravion.PopupHold;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.ui.SelfCheck;
import com.rrs.dravion.wireless.DravionWireless;

import java.util.ArrayList;
import java.util.List;

/**
 * Detection only: reports the foreground app to Engine instantly on window
 * changes, supplies the touch signal for Touch Adaptive, and — only inside
 * the user-started 3-minute easy-pairing window on the system Settings
 * screen — forwards visible text to DravionWireless.onAccessibilityText.
 * Bug24: outside that window the Settings screen is never traversed.
 * Bug5: the window dedupe is only armed after a successful apply, so a
 * failed apply (no writer / permission missing) retries on the next
 * event, and Service OFF->ON or a permission fix re-dispatches.
 * Screen text and pairing codes are never logged or stored here.
 * Note (Bug25): touch/scroll events also need the accessibility config
 * XML to request them; that file is another lane's, the code side here
 * already handles TYPE_TOUCH_INTERACTION_START/CLICKED/SCROLLED.
 */
public class DravionAccessibilityService extends AccessibilityService {

    public static volatile DravionAccessibilityService instance;
    public static volatile long boundAtMs = 0L;
    public static volatile long lastEventMs = 0L;
    public static volatile long lastTouchMs = 0L;
    public static volatile String lastPkg = "";

    private static final String SETTINGS_PKG = "com.android.settings";
    private static final long CAPTURE_THROTTLE_MS = 400L;
    private static final int MAX_CAPTURE_NODES = 220;

    private volatile long lastCaptureMs = 0L;
    // 0.12.3: hold recheck + failed-dispatch retry on the main
    // looper (Accessibility callbacks already run there).
    private final Handler handler = new Handler(Looper.getMainLooper());
    private volatile int holdRecheckGen = 0;
    private volatile String retryPkg = "";
    private volatile int retryCount = 0;
    /** Package whose rate was successfully applied; dedupe key (Bug5). */
    private volatile String lastWindowPkg = "";
    /** Package with an apply in flight, to avoid duplicate dispatches. */
    private volatile String dispatchingPkg = "";

    /**
     * 0.11.9: add FLAG_RETRIEVE_INTERACTIVE_WINDOWS at runtime,
     * after the service is already bound. Declaring it in the XML
     * config (0.11.8) made ColorOS show "Not working. Tap for
     * info." and stop binding MiraHz Accessibility after the
     * update. Guarded: if the system rejects the runtime change,
     * the service stays bound and detection keeps working; only
     * the floating-popup bounds check fails open.
     */
    private void enableInteractiveWindows() {
        try {
            AccessibilityServiceInfo info = getServiceInfo();
            if (info == null) return;
            if ((info.flags
                    & AccessibilityServiceInfo.FLAG_RETRIEVE_INTERACTIVE_WINDOWS)
                    == 0) {
                info.flags |=
                        AccessibilityServiceInfo.FLAG_RETRIEVE_INTERACTIVE_WINDOWS;
                setServiceInfo(info);
            }
        } catch (Throwable t) {
            try {
                EventLog.log(this, "W", "Accessibility",
                        "Interactive-windows flag not set ("
                                + t.getClass().getSimpleName()
                                + "), popup bounds check off, detection on");
            } catch (Throwable ignored) {}
        }
    }

    @Override
    public void onServiceConnected() {
        // 0.11.9: instance first, and nothing in here may throw out
        // of the service. A crash in a bind/event callback is what
        // makes ColorOS mark the service "Not working" and stop
        // rebinding it, so every step below is guarded and the
        // worst case is a log line, never a dead service.
        instance = this;
        boundAtMs = System.currentTimeMillis();
        lastEventMs = boundAtMs;
        lastWindowPkg = "";
        dispatchingPkg = "";
        try { super.onServiceConnected(); } catch (Throwable ignored) {}
        enableInteractiveWindows();
        try {
            EventLog.log(this, "I", "Accessibility",
                    "Accessibility bound and connected");
            SelfCheck.onAccessibilityBound(this);
        } catch (Throwable ignored) {}
        try {
        if (Prefs.serviceOn(this)) {
            // Monitor FGS carries the Active/Writing/Hz notification, Smart
            // Session and Touch/Idle timing; its duplicate guard makes this safe.
            Engine.startMonitor(this);
            String pkg = "";
            try {
                AccessibilityNodeInfo root = getRootInActiveWindow();
                if (root != null && root.getPackageName() != null) {
                    pkg = root.getPackageName().toString();
                }
            } catch (Exception ignored) {}
            if (!pkg.isEmpty() && "accessibility".equals(Prefs.detection(this))
                    && !Engine.isTransientForeground(this, pkg)) {
                lastPkg = pkg;
                dispatch(pkg);
            } else {
                // Boot/restart: root is the launcher, a transient
                // window or unreadable. Recheck shortly; the first
                // real app in front must get its rate even if its
                // window-state event was already missed.
                scheduleHoldRecheck();
            }
        }
        } catch (Throwable t) {
            try {
                EventLog.log(this, "W", "Accessibility",
                        "Connect step failed " + t.getClass().getSimpleName()
                                + ", service stays bound");
            } catch (Throwable ignored) {}
        }
    }

    @Override
    public void onAccessibilityEvent(AccessibilityEvent event) {
        // 0.11.9: never throw out of the event callback (see
        // onServiceConnected). A bad event costs one dispatch,
        // not the whole Accessibility service.
        try {
            onAccessibilityEventInner(event);
        } catch (Throwable t) {
            try {
                EventLog.logThrottled(this, "W", "Accessibility",
                        "Event handling failed " + t.getClass().getSimpleName()
                                + ", service stays bound",
                        "event-fail", 60_000L);
            } catch (Throwable ignored) {}
        }
    }

    private void onAccessibilityEventInner(AccessibilityEvent event) {
        if (event == null) return;
        long now = System.currentTimeMillis();
        lastEventMs = now;
        String pkg = event.getPackageName() != null ? event.getPackageName().toString() : "";

        switch (event.getEventType()) {
            case AccessibilityEvent.TYPE_TOUCH_INTERACTION_START:
            case AccessibilityEvent.TYPE_VIEW_CLICKED:
            case AccessibilityEvent.TYPE_VIEW_SCROLLED:
            case AccessibilityEvent.TYPE_VIEW_TEXT_CHANGED:
                lastTouchMs = now;
                break;
            default:
                break;
        }

        // Wireless easy-pairing auto-capture (Bug24): Settings screen
        // AND the user-started pairing window only. The window check
        // happens before any node traversal, so outside pairing no
        // screen text is read at all.
        if (SETTINGS_PKG.equals(pkg)
                && DravionWireless.pairingWindowActive()
                && (event.getEventType() == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED
                    || event.getEventType() == AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED)
                && now - lastCaptureMs >= CAPTURE_THROTTLE_MS) {
            lastCaptureMs = now;
            captureSettingsText(event);
        }

        if (event.getEventType() != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) return;
        if (pkg.isEmpty()) return;
        // 0.11.8 popup hold, before lastPkg/foregroundPkg are
        // touched: (1) system popup/transient packages (Game
        // Space, "android" dialogs, IME, ...) and (2) a real-app
        // floating popup over a fullscreen app must not steal the
        // foreground or apply Auto over a game. Engine's guard
        // covers the Usage path too; checking here also stops the
        // Service-OFF / not-driving branches below from recording
        // the popup as the foreground app. Dedupe stays armed on
        // the fullscreen app, so when the popup closes its rate
        // was never touched and no rewrite is needed.
        if (Engine.isTransientForeground(this, pkg)) {
            Engine.noteTransientHold(this, pkg);
            scheduleHoldRecheck();
            return;
        }
        // 0.12.7: Service OFF means no hold at all; record the
        // real foreground so OFF->ON applies the right rate.
        if (Prefs.serviceOn(this) && isPopupOverFullscreen(pkg)) {
            scheduleHoldRecheck();
            return;
        }
        lastPkg = pkg;
        if (!Prefs.serviceOn(this)) {
            // Bug5: OFF clears dedupe so OFF->ON re-applies even when
            // the same app is still in front.
            lastWindowPkg = "";
            Engine.setForegroundPkg(pkg);
            return;
        }
        // Only drive rates when Accessibility is the chosen detection engine,
        // or when SelfCheck put us in temporary Usage fallback and events
        // prove Accessibility is alive again. When not driving, do not
        // arm dedupe: fixing the engine/permission must retry (Bug5).
        if (!"accessibility".equals(Prefs.detection(this)) && !SelfCheck.inUsageFallback) {
            Engine.setForegroundPkg(pkg);
            return;
        }
        if (pkg.equals(lastWindowPkg) && pkg.equals(Engine.foregroundPkg)) return;
        if (pkg.equals(dispatchingPkg)) return;
        dispatch(pkg);
    }

    /**
     * 0.12.7: ANY real app's floating popup (WhatsApp, Telegram,
     * Messenger, ...) over a forced-rate app must not steal the
     * rate. General window-size rule, no package list. The old
     * code failed open whenever either window was missing from
     * getWindows() (game root unreadable / window still
     * animating), dispatching Auto instantly; and the recheck
     * dispatched any held window >=60% after ~5s. Phone log
     * 2026-12-30 23:42: launcher held (package-list transient,
     * no bounds needed), WhatsApp popup applied Auto 3s later.
     * Decisions live in PopupHold (unit-tested); here we only
     * measure window areas. Explicit per-app rate always wins;
     * split-screen (both windows small) dispatches normally.
     */
    private boolean isPopupOverFullscreen(String pkg) {
        try {
            String prev = Engine.foregroundPkg;
            if (prev.isEmpty() || prev.equals(pkg)) return false;
            int[] pct = windowPercents(pkg, prev);
            PopupHold.Decision d = PopupHold.accessibilityEvent(
                    pct[0], pct[1], Engine.desiredHz(this, prev),
                    Engine.explicitRateForApp(this, pkg), pct[2]);
            if (d != PopupHold.Decision.DISPATCH) {
                Engine.notePopupHold(this, pkg, prev, "accessibility");
                return true;
            }
            return false;
        } catch (Throwable t) {
            // Never throw out of the event callback; a measurement
            // failure over a forced app defers to the recheck
            // instead of dispatching Auto blind.
            try {
                String prev = Engine.foregroundPkg;
                return !prev.isEmpty() && !prev.equals(pkg)
                        && Engine.desiredHz(this, prev) > 0
                        && Engine.explicitRateForApp(this, pkg) <= 0;
            } catch (Throwable ignored) {
                return false;
            }
        }
    }

    /**
     * Largest window area of each package as percent of screen,
     * plus overlap: {eventPct, prevPct, overlapPctOfEvent}.
     * -1 entries when a window is not reported/readable.
     * 0.12.14: overlap separates a popup floating OVER the forced
     * app (overlap ~100% of the popup) from split-screen windows
     * beside it (overlap ~0), which area percents alone cannot.
     */
    private int[] windowPercents(String pkg, String prev) {
        int[] out = {-1, -1, -1};
        List<AccessibilityWindowInfo> windows = getWindows();
        if (windows == null || windows.isEmpty()) return out;
        long eventArea = -1, prevArea = -1, maxArea = 0;
        Rect bounds = new Rect();
        Rect eventBounds = null, prevBounds = null;
        for (AccessibilityWindowInfo w : windows) {
            if (w == null) continue;
            w.getBoundsInScreen(bounds);
            long area = (long) Math.max(0, bounds.width())
                    * Math.max(0, bounds.height());
            if (area <= 0) continue;
            if (area > maxArea) maxArea = area;
            AccessibilityNodeInfo root = null;
            try { root = w.getRoot(); } catch (Exception ignored) {}
            if (root == null || root.getPackageName() == null) continue;
            String wpkg = root.getPackageName().toString();
            if (wpkg.equals(pkg) && area > eventArea) {
                eventArea = area;
                eventBounds = new Rect(bounds);
            } else if (wpkg.equals(prev) && area > prevArea) {
                prevArea = area;
                prevBounds = new Rect(bounds);
            }
        }
        long screenArea = (long) getResources().getDisplayMetrics().widthPixels
                * getResources().getDisplayMetrics().heightPixels;
        if (maxArea > screenArea) screenArea = maxArea;
        if (screenArea <= 0) return out;
        if (eventArea >= 0) out[0] = (int) (eventArea * 100 / screenArea);
        if (prevArea >= 0) out[1] = (int) (prevArea * 100 / screenArea);
        if (eventBounds != null && prevBounds != null && eventArea > 0) {
            Rect inter = new Rect();
            long overlapArea = inter.setIntersect(eventBounds, prevBounds)
                    ? (long) inter.width() * inter.height() : 0L;
            out[2] = (int) (overlapArea * 100 / eventArea);
        }
        return out;
    }

    /**
     * {candidatePct, prevPct, overlapPctOfCandidate} for the
     * Engine popup gate / Usage-engine hold, or {-1,-1,-1} when
     * Accessibility is unbound. Read-only measurement.
     */
    public static int[] windowPercentsOf(String pkg, String prev) {
        try {
            DravionAccessibilityService s = instance;
            if (s == null || pkg == null || pkg.isEmpty()) {
                return new int[]{-1, -1, -1};
            }
            return s.windowPercents(pkg, prev != null ? prev : "");
        } catch (Throwable t) {
            return new int[]{-1, -1, -1};
        }
    }

    /**
     * Window percent of pkg for the monitor watchdog rescue, or
     * -1 when Accessibility is unbound / window not reported.
     */
    public static int windowPercentOf(String pkg) {
        try {
            DravionAccessibilityService s = instance;
            if (s == null || pkg == null || pkg.isEmpty()) return -1;
            return s.windowPercents(pkg, "")[0];
        } catch (Throwable t) {
            return -1;
        }
    }

    private void dispatch(String pkg) {
        dispatchingPkg = pkg;
        if (!pkg.equals(retryPkg)) {
            retryPkg = pkg;
            retryCount = 0;
        }
        Engine.onForeground(this, pkg, (ok, hz) -> {
            if (pkg.equals(dispatchingPkg)) dispatchingPkg = "";
            // Bug5: dedupe only after success. On failure lastWindowPkg
            // stays clear, so the next window event retries instead of
            // being permanently blocked.
            if (ok) {
                lastWindowPkg = pkg;
                retryCount = 0;
            } else {
                if (pkg.equals(lastWindowPkg)) lastWindowPkg = "";
                // 0.12.3: a game may emit no further window event,
                // so retry a failed/backed-off apply on a timer
                // (capped; the monitor reconcile is the backstop).
                if (pkg.equals(retryPkg) && retryCount < 2) {
                    retryCount++;
                    long delay = retryCount == 1 ? 4_000L : 12_000L;
                    handler.postDelayed(() -> {
                        try {
                            if (pkg.equals(lastPkg)
                                    && !pkg.equals(lastWindowPkg)
                                    && Prefs.serviceOn(this)
                                    && ("accessibility".equals(
                                            Prefs.detection(this))
                                            || SelfCheck.inUsageFallback)) {
                                dispatch(pkg);
                            }
                        } catch (Throwable ignored) {}
                    }, delay);
                }
            }
        });
    }

    /**
     * 0.12.7 hold recheck: while a popup/transient window is
     * held, re-examine the active root (1.2s, +3.5s, then every
     * 6s, capped ~6 min). A popup-sized root over a forced app
     * holds at every attempt -- no more ">=60% after ~5s steals"
     * rule. Dispatch only when the root is fullscreen, the
     * tracked app shrank (split-screen), an explicit rate wins,
     * or the cap expires with the tracked app no longer
     * fullscreen (it really closed). Service OFF stops rechecks.
     */
    /** Monitor watchdog rescue poke: re-examine the root soon. */
    public static void pokeHoldRecheck() {
        try {
            DravionAccessibilityService s = instance;
            if (s != null) s.scheduleHoldRecheck();
        } catch (Throwable ignored) {}
    }

    private void scheduleHoldRecheck() {
        int gen = ++holdRecheckGen;
        handler.postDelayed(() -> holdRecheck(gen, 1),
                PopupHold.recheckDelayMs(1));
    }

    private void holdRecheck(int gen, int attempt) {
        try {
            if (gen != holdRecheckGen || instance != this) return;
            if (!Prefs.serviceOn(this)) return;
            if (!"accessibility".equals(Prefs.detection(this))
                    && !SelfCheck.inUsageFallback) return;
            String rootPkg = "";
            try {
                AccessibilityNodeInfo root = getRootInActiveWindow();
                if (root != null && root.getPackageName() != null) {
                    rootPkg = root.getPackageName().toString();
                }
            } catch (Exception ignored) {}
            String prev = Engine.foregroundPkg;
            // Popup closed, tracked app back in front: done.
            if (!rootPkg.isEmpty() && rootPkg.equals(prev)) return;
            if (!rootPkg.isEmpty() && !rootPkg.equals(prev)
                    && !rootPkg.equals(lastWindowPkg)
                    && !Engine.isTransientForeground(this, rootPkg)) {
                int[] pct = windowPercents(rootPkg, prev);
                PopupHold.Decision d = prev.isEmpty()
                        ? PopupHold.Decision.DISPATCH
                        : PopupHold.accessibilityRecheck(pct[0], pct[1],
                                Engine.desiredHz(this, prev),
                                Engine.explicitRateForApp(this, rootPkg),
                                attempt, pct[2]);
                if (d == PopupHold.Decision.DISPATCH) {
                    EventLog.logThrottled(this, "I", "Accessibility",
                            "Hold recheck: " + rootPkg
                                    + " is now in front, applying",
                            "hold-recheck:" + rootPkg, 60_000L);
                    lastPkg = rootPkg;
                    dispatch(rootPkg);
                    return;
                }
            }
            // Past the fast cap, keep a slow 30s recheck while a
            // popup is held (attempt pinned at cap+1): a long
            // popup chat holds indefinitely, and expansion to
            // fullscreen / popup close is still caught.
            int next = Math.min(attempt + 1,
                    PopupHold.RECHECK_MAX_ATTEMPTS + 1);
            handler.postDelayed(() -> holdRecheck(gen, next),
                    PopupHold.recheckDelayMs(next));
        } catch (Throwable ignored) {
            // Never throw out of a service callback (0.11.9 rule).
        }
    }

    /** Collect visible Settings texts and hand them to the pairing hook. Never logged. */
    private void captureSettingsText(AccessibilityEvent event) {
        try {
            List<String> texts = new ArrayList<>();
            if (event.getText() != null) {
                for (CharSequence t : event.getText()) {
                    if (t != null && !t.toString().isBlank()) texts.add(t.toString());
                }
            }
            CharSequence desc = event.getContentDescription();
            if (desc != null && !desc.toString().isBlank()) texts.add(desc.toString());
            AccessibilityNodeInfo root = null;
            try { root = getRootInActiveWindow(); } catch (Exception ignored) {}
            if (root != null) collectTexts(root, texts, new int[]{0});
            if (!texts.isEmpty()) DravionWireless.onAccessibilityText(SETTINGS_PKG, texts);
        } catch (Exception e) {
            // Message only — never the screen text itself.
            EventLog.logThrottled(this, "W", "Accessibility",
                    "Pairing text capture failed " + e.getClass().getSimpleName(),
                    "pair-capture-fail", 60_000L);
        }
    }

    private void collectTexts(AccessibilityNodeInfo node, List<String> out, int[] count) {
        if (count[0] >= MAX_CAPTURE_NODES) return;
        count[0]++;
        try {
            CharSequence text = node.getText();
            if (text != null && !text.toString().isBlank()) out.add(text.toString());
            CharSequence desc = node.getContentDescription();
            if (desc != null && !desc.toString().isBlank()) out.add(desc.toString());
            for (int i = 0; i < node.getChildCount(); i++) {
                if (count[0] >= MAX_CAPTURE_NODES) break;
                AccessibilityNodeInfo child = null;
                try { child = node.getChild(i); } catch (Exception ignored) {}
                if (child == null) continue;
                collectTexts(child, out, count);
            }
        } catch (Exception ignored) {
            // Node went stale mid-traversal; keep whatever was collected.
        }
    }

    @Override
    public void onInterrupt() {
        try {
            EventLog.log(this, "W", "Accessibility", "Accessibility interrupted");
        } catch (Throwable ignored) {}
    }

    @Override
    public boolean onUnbind(Intent intent) {
        if (instance == this) instance = null;
        lastWindowPkg = "";
        dispatchingPkg = "";
        try {
            EventLog.log(this, "W", "Accessibility", "Accessibility unbound");
            if (Prefs.serviceOn(this)
                    && "accessibility".equals(Prefs.detection(this))) {
                // SelfCheck: capped rebind attempt + Usage Access
                // fallback + fallback notification if it stays unbound.
                SelfCheck.onAccessibilityUnbound(this);
            }
        } catch (Throwable ignored) {}
        try { return super.onUnbind(intent); }
        catch (Throwable t) { return false; }
    }

    @Override
    public void onDestroy() {
        if (instance == this) instance = null;
        lastWindowPkg = "";
        dispatchingPkg = "";
        try {
            EventLog.log(this, "W", "Accessibility",
                    "Accessibility service destroyed");
        } catch (Throwable ignored) {}
        try { super.onDestroy(); } catch (Throwable ignored) {}
    }
}
