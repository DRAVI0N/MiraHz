package com.rrs.dravion.services;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.content.Intent;
import android.graphics.Rect;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityWindowInfo;

import com.rrs.dravion.Engine;
import com.rrs.dravion.EventLog;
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
            return;
        }
        if (isPopupOverFullscreen(pkg)) return;
        lastPkg = pkg;
        if (!Prefs.serviceOn(this)) {
            // Bug5: OFF clears dedupe so OFF->ON re-applies even when
            // the same app is still in front.
            lastWindowPkg = "";
            Engine.foregroundPkg = pkg;
            return;
        }
        // Only drive rates when Accessibility is the chosen detection engine,
        // or when SelfCheck put us in temporary Usage fallback and events
        // prove Accessibility is alive again. When not driving, do not
        // arm dedupe: fixing the engine/permission must retry (Bug5).
        if (!"accessibility".equals(Prefs.detection(this)) && !SelfCheck.inUsageFallback) {
            Engine.foregroundPkg = pkg;
            return;
        }
        if (pkg.equals(lastWindowPkg) && pkg.equals(Engine.foregroundPkg)) return;
        if (pkg.equals(dispatchingPkg)) return;
        dispatch(pkg);
    }

    /**
     * 0.11.8: real-app floating popup (e.g. WhatsApp popup, FB
     * overlay) over a fullscreen app. Event window under 60% of
     * the screen while the previous foreground app still covers
     * at least 85% => hold: dispatch nothing, keep
     * lastPkg/foregroundPkg on the fullscreen app, its rate is
     * never touched. Split-screen is not held (previous window
     * ~50%, under the 85% bar, so it dispatches normally); a
     * PiP/small window of the same package is not held either.
     * An explicit per-app rate for the popup package always wins.
     * No windows / no bounds / any failure: fail open and
     * dispatch as before, never break normal app switching.
     * Needs FLAG_RETRIEVE_INTERACTIVE_WINDOWS for getWindows() to
     * return other apps' windows; added at runtime after bind
     * (0.11.9), never in the XML config (see the XML comment).
     */
    private boolean isPopupOverFullscreen(String pkg) {
        try {
            String prev = Engine.foregroundPkg;
            if (prev.isEmpty() || prev.equals(pkg)) return false;
            if (Prefs.rateForApp(this, pkg) > 0) return false;
            List<AccessibilityWindowInfo> windows = getWindows();
            if (windows == null || windows.isEmpty()) return false;
            long eventArea = -1, prevArea = -1, maxArea = 0;
            Rect bounds = new Rect();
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
                if (wpkg.equals(pkg)) eventArea = Math.max(eventArea, area);
                else if (wpkg.equals(prev)) prevArea = Math.max(prevArea, area);
            }
            if (eventArea < 0 || prevArea < 0) return false; // fail open
            // Area ratio is orientation-proof (width*height is the
            // same swapped); max window area guards stale metrics.
            long screenArea = (long) getResources().getDisplayMetrics().widthPixels
                    * getResources().getDisplayMetrics().heightPixels;
            if (maxArea > screenArea) screenArea = maxArea;
            if (screenArea <= 0) return false;
            boolean popup = eventArea * 100 < screenArea * 60
                    && prevArea * 100 >= screenArea * 85;
            if (popup) {
                EventLog.logThrottled(this, "I", "Accessibility",
                        "Popup " + pkg + " over " + prev + ", holding rate",
                        "popup-hold:" + pkg, 60_000L);
            }
            return popup;
        } catch (Throwable t) {
            return false; // fail open: never break normal switching
        }
    }

    private void dispatch(String pkg) {
        dispatchingPkg = pkg;
        Engine.onForeground(this, pkg, (ok, hz) -> {
            if (pkg.equals(dispatchingPkg)) dispatchingPkg = "";
            // Bug5: dedupe only after success. On failure lastWindowPkg
            // stays clear, so the next window event retries instead of
            // being permanently blocked.
            if (ok) lastWindowPkg = pkg;
            else if (pkg.equals(lastWindowPkg)) lastWindowPkg = "";
        });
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
