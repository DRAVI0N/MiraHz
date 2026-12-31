package com.rrs.dravion;

import android.app.Activity;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Display;
import android.view.Window;
import android.view.WindowManager;

import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/**
 * 0.12.14: MiraHz's OWN window must vote for the held rate while it
 * sits as a popup over a forced-rate app.
 *
 * Phone proof 2027-01-01: Free Fire Max forced 120Hz (keys
 * peak=1 min=1 oneplus_screen_refresh_rate=120, watchdog restoring
 * 120Hz), yet opening the MiraHz Diagnostics popup dropped the
 * display to 60Hz until the popup closed. The keys were right;
 * the Diagnostics window itself cast no frame-rate vote, so the
 * system followed the popup window's default (60Hz) vote.
 * Tab/Category/Tutorial already requested the panel max for their
 * window, but Diagnostics/Settings/Permissions never did, and a
 * blanket panel-max vote is wrong anyway: over a 90Hz game the
 * window must ask 90, not 120, and in normal use it must ask
 * nothing (Auto) so it wastes no battery.
 *
 * API choice (researched, not guessed): the public, safe route is
 * WindowManager.LayoutParams.preferredRefreshRate +
 * preferredDisplayModeId on MiraHz's own window. Android documents
 * preferredRefreshRate as the equivalent of
 * Surface.setFrameRate(rate, FRAME_RATE_COMPATIBILITY_DEFAULT,
 * CHANGE_FRAME_RATE_ONLY_IF_SEAMLESS); there is no public Surface
 * for an Activity's decor view to call setFrameRate on directly.
 * A nonzero preferredDisplayModeId takes precedence over
 * preferredRefreshRate, so both are always set to the SAME rate
 * (the matching display mode at the current resolution) or both
 * cleared to 0 = Auto. It is a vote, not a guarantee: the system
 * can still refuse (thermal, battery saver, OEM policy).
 *
 * Honest limit: this only fixes MiraHz's own windows (activities,
 * its sheets/dialogs, its overlay pill). Another app's popup
 * (WhatsApp, GameSpace, ...) casts its own vote and MiraHz cannot
 * change it; the popup-hold engine + watchdog still protect the
 * stored keys there, but the panel may dip while that popup is up.
 */
public final class WindowRate {
    private WindowRate() {}

    /** Re-check cadence while a MiraHz window is resumed. The vote
     *  must follow hold start/end and fullscreen switches, which
     *  the detection engines report asynchronously; 700ms matches
     *  the overlay ticker and only writes on change. */
    static final long TICK_MS = 700L;

    /**
     * Pure decision (unit-testable, no Android types): which Hz
     * MiraHz's own window should vote for right now. 0 = Auto
     * (no vote).
     *
     * - Service OFF: Auto. No forcing of any kind.
     * - MiraHz itself has a desired rate (explicit per-app /
     *   category / rule): vote that. This covers fullscreen
     *   MiraHz at its own rate, and a popup over a game where the
     *   user's explicit MiraHz rate wins the dispatch anyway.
     * - Otherwise, while the tracked foreground is another app
     *   with a forced desired rate, MiraHz's visible window is a
     *   popup over it (popup-hold keeps that app tracked): vote
     *   the held rate so the popup does not drag the panel down.
     *   currentHz is deliberately not consulted: if Auto slipped
     *   in and the watchdog has not restored yet, the vote still
     *   asks for the held rate.
     * - Anything else (MiraHz fullscreen on Auto, foreground app
     *   on Auto, nothing tracked): Auto, no battery waste.
     *
     * A fullscreen switch to MiraHz is recognised when the engine
     * dispatches it (foreground becomes MiraHz / its desired rate
     * applies); the resumed-window ticker re-runs this decision,
     * so a brief held-rate vote during the switch settles to the
     * normal vote within one tick.
     */
    public static int decideHz(boolean serviceOn, String foregroundPkg,
                               String ownPkg, int foregroundDesiredHz,
                               int ownDesiredHz) {
        return PopupHold.windowVoteHz(serviceOn, foregroundPkg, ownPkg,
                foregroundDesiredHz, ownDesiredHz);
    }

    /** Live decision from engine state. Never throws. */
    public static int currentVoteHz(Context c) {
        try {
            String own = c.getPackageName();
            String fg = Engine.foregroundPkg;
            int fgDesired = (fg == null || fg.isEmpty() || fg.equals(own))
                    ? 0 : Engine.desiredHz(c, fg);
            // Chowkidar R1: own vote uses the EXPLICIT rate
            // (per-app/named category), never the Others
            // category rate that popup dispatch also excludes;
            // an Others=60 must not drag a held 120 game down.
            // Rules (schedule/power) still cap it via desiredHz.
            int ownExplicit = Engine.explicitRateForApp(c, own);
            int ownVote = ownExplicit > 0
                    ? Math.min(ownExplicit, Engine.desiredHz(c, own) > 0
                            ? Engine.desiredHz(c, own) : ownExplicit)
                    : 0;
            return decideHz(Prefs.serviceOn(c), fg, own, fgDesired,
                    ownVote);
        } catch (Throwable t) {
            return 0;
        }
    }

    /**
     * Vote attrs for wantHz: {modeId, rate}. Exact-ish mode
     * (within 2Hz, same resolution as current) votes mode+rate.
     * No exact mode (held 90 on a 60/120 panel) votes RATE ONLY
     * at the held Hz -- never the next mode up, which would ask
     * 120 for a 90 game (Chowkidar R1 Bug 6). Want above every
     * mode clamps to the fastest mode. No readable display =
     * rate-only.
     */
    static float[] voteAttrs(Display display, int wantHz) {
        if (wantHz <= 0) return new float[]{0f, 0f};
        if (display == null) return new float[]{0f, wantHz};
        Display.Mode cur = null;
        try { cur = display.getMode(); } catch (Exception ignored) {}
        Display.Mode exact = null, fastest = null;
        for (Display.Mode mode : display.getSupportedModes()) {
            if (cur != null
                    && (mode.getPhysicalWidth() != cur.getPhysicalWidth()
                    || mode.getPhysicalHeight()
                            != cur.getPhysicalHeight())) {
                continue;
            }
            if (fastest == null
                    || mode.getRefreshRate() > fastest.getRefreshRate()) {
                fastest = mode;
            }
            if (Math.abs(mode.getRefreshRate() - wantHz) <= 2f
                    && (exact == null
                    || Math.abs(mode.getRefreshRate() - wantHz)
                            < Math.abs(exact.getRefreshRate() - wantHz))) {
                exact = mode;
            }
        }
        if (exact != null) {
            return new float[]{exact.getModeId(), exact.getRefreshRate()};
        }
        if (fastest != null && wantHz > fastest.getRefreshRate() + 2f) {
            return new float[]{fastest.getModeId(),
                    fastest.getRefreshRate()};
        }
        return new float[]{0f, wantHz};
    }

    /** Apply the current vote to an activity window. Safe to call
     *  after super.onCreate and on every resume; writes only when
     *  the vote actually changed. Never throws. */
    public static void apply(Activity a) {
        if (a == null) return;
        try {
            applyToWindow(a, a.getWindow());
        } catch (Throwable ignored) {}
    }

    /** Apply the current vote to any MiraHz window (activity,
     *  sheet/dialog). Display is read from the window's decor
     *  view when attached, else the activity/default display. */
    public static void applyToWindow(Context c, Window window) {
        if (c == null || window == null) return;
        try {
            int hz = currentVoteHz(c);
            WindowManager.LayoutParams lp = window.getAttributes();
            float wantRate = 0f;
            int wantModeId = 0;
            if (hz > 0) {
                Display display = null;
                if (c instanceof Activity
                        && Build.VERSION.SDK_INT >= 30) {
                    display = ((Activity) c).getDisplay();
                }
                if (display == null) {
                    try {
                        display = window.getDecorView().getDisplay();
                    } catch (Exception ignored) {}
                }
                float[] attrs = voteAttrs(display, hz);
                wantModeId = (int) attrs[0];
                wantRate = attrs[1];
            }
            if (lp.preferredDisplayModeId == wantModeId
                    && Math.abs(lp.preferredRefreshRate - wantRate) < 0.01f) {
                return; // already voting right; no relayout churn
            }
            lp.preferredDisplayModeId = wantModeId;
            lp.preferredRefreshRate = wantRate;
            window.setAttributes(lp);
            noteVote(c, hz);
        } catch (Throwable ignored) {}
    }

    /**
     * Overlay-pill variant: vote on raw LayoutParams (no Window).
     * Returns true when the params changed and the caller must
     * updateViewLayout. Same decision, same honest limit.
     */
    public static boolean applyToLayoutParams(Context c,
            WindowManager.LayoutParams lp, Display display) {
        if (c == null || lp == null) return false;
        try {
            int hz = currentVoteHz(c);
            float wantRate = 0f;
            int wantModeId = 0;
            if (hz > 0) {
                float[] attrs = voteAttrs(display, hz);
                wantModeId = (int) attrs[0];
                wantRate = attrs[1];
            }
            if (lp.preferredDisplayModeId == wantModeId
                    && Math.abs(lp.preferredRefreshRate - wantRate) < 0.01f) {
                return false;
            }
            lp.preferredDisplayModeId = wantModeId;
            lp.preferredRefreshRate = wantRate;
            noteVote(c, hz);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** Throttled honest log: own-window vote only. */
    private static void noteVote(Context c, int hz) {
        try {
            String fg = Engine.foregroundPkg;
            String own = c.getPackageName();
            if (hz > 0 && fg != null && !fg.isEmpty()
                    && !fg.equals(own)) {
                EventLog.logThrottled(c, "I", "Window",
                        "MiraHz window voting " + hz + "Hz over " + fg
                                + " (popup hold; only MiraHz windows"
                                + " can vote, other apps' popups may"
                                + " still dip the panel)",
                        "window-vote:" + hz + ":" + fg, 600_000L);
            } else {
                EventLog.logThrottled(c, "I", "Window",
                        "MiraHz window vote "
                                + (hz > 0 ? hz + "Hz (own rate)" : "Auto"),
                        "window-vote-own:" + hz, 600_000L);
            }
        } catch (Throwable ignored) {}
    }

    // ---- Resumed-window ticker -----------------------------------
    // One ticker per resumed activity, removed on pause. Weak keys
    // + finishing/destroyed checks: a leaked ticker can never keep
    // an activity alive or write to a dead window.

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final WeakHashMap<Activity, Runnable> TICKERS =
            new WeakHashMap<>();

    /** Call from onResume: vote now, then follow hold changes. */
    public static void resume(Activity a) {
        if (a == null) return;
        apply(a);
        synchronized (TICKERS) {
            Runnable old = TICKERS.remove(a);
            if (old != null) MAIN.removeCallbacks(old);
            WeakReference<Activity> ref = new WeakReference<>(a);
            Runnable tick = new Runnable() {
                @Override public void run() {
                    Activity act = ref.get();
                    if (act == null || act.isFinishing()
                            || act.isDestroyed()) {
                        synchronized (TICKERS) { TICKERS.remove(act); }
                        return;
                    }
                    apply(act);
                    MAIN.postDelayed(this, TICK_MS);
                }
            };
            TICKERS.put(a, tick);
            MAIN.postDelayed(tick, TICK_MS);
        }
    }

    /** Call from onPause: stop following (window not visible). The
     *  last vote stays on the hidden window and is re-decided on
     *  the next resume before it can matter. */
    public static void pause(Activity a) {
        if (a == null) return;
        synchronized (TICKERS) {
            Runnable tick = TICKERS.remove(a);
            if (tick != null) MAIN.removeCallbacks(tick);
        }
    }
}
