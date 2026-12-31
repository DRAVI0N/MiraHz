package com.rrs.dravion;

/**
 * 0.12.7 popup-hold decisions, pure logic (no Android types) so the
 * exact phone scenario can be unit-tested on a JVM:
 * Free Fire forced 120Hz in front, WhatsApp opens as a floating
 * popup over it, Auto must NOT be applied. The same protection has
 * to work on both detection engines (user order 2026-12-30):
 *
 * Accessibility engine: window areas are known (percent of screen,
 * -1 = window not reported / root unreadable). Old code failed
 * open whenever either window was missing from getWindows(), and
 * the hold recheck dispatched any held window covering >=60%
 * after ~5s, so a big WhatsApp popup (60-85%) stole Auto even
 * when the first hold worked. Launcher popups held only because
 * they are package-list transients and need no bounds.
 *
 * Usage Access engine: no window size exists. The signal is the
 * activity lifecycle from UsageEvents: a floating popup PAUSES
 * the game (still visible behind), a real fullscreen switch
 * STOPs it, split-screen keeps both RESUMED. When no lifecycle
 * events are readable, fall back to a short confirmation delay
 * and let the watchdog rescue restore the game rate on return.
 *
 * 0.12.14 permanent rule (user order 2027-01-01, phone proof:
 * YouTube Music popup over Free Fire Max applied Auto at
 * 01:52:02 and the watchdog rescued 120Hz at 01:52:03 -- that
 * flip itself drops the game to 60fps): a popup/floating app is
 * NEVER counted as foreground while a forced-rate app is behind
 * it. No rate write, no foreground/header change. The forced
 * app stays foreground until a real fullscreen switch or true
 * split-screen is proven. The watchdog rescue is only a backup,
 * never the first path. Concretely:
 * - Both windows reported fullscreen = popup/transition, hold.
 * - Split-screen must tile (both <=65%, sum >=85%) and, when
 *   bounds overlap is known, not overlap the forced app; a
 *   popup overlaps it, split windows do not.
 * - Usage lifecycle RESUMED (both resumed: freeform popup or
 *   split, forced app still visible) holds; STOPPED must
 *   persist through a confirmation grace before dispatch, so
 *   UsageEvents lag can never flip Auto in first.
 * Regression: tools/check_01214.py simulates the flip scenario
 * on every build; a popup Auto write is a FAIL.
 */
public final class PopupHold {
    private PopupHold() {}

    public enum Decision { HOLD, DISPATCH, DEFER }

    /** Window at/above this percent of the screen is fullscreen. */
    public static final int FULLSCREEN_PCT = 85;
    /** Usage fallback: confirm a switch away from a forced app. */
    public static final long USAGE_CONFIRM_MS = 8_000L;
    /** 0.12.14: STOPPED must persist this long before dispatch. */
    public static final long STOPPED_CONFIRM_MS = 2_500L;
    /** Split-screen: neither window above this percent. */
    public static final int SPLIT_MAX_PCT = 65;
    /** Split-screen: the two windows together cover at least
     *  this percent (they tile the screen). */
    public static final int SPLIT_SUM_PCT = 85;
    /** Overlap at/above this percent of the event window means
     *  it floats OVER the forced app (popup), not beside it.
     *  True split windows overlap ~0 (divider/shadow only);
     *  Chowkidar round 1 proved 49% overlap dispatched as
     *  "split" at the old 50 threshold, so this is 10. */
    /** Full-bounds popup: candidate fullscreen covering a prev
     *  window at least this big, with high overlap, still holds. */
    public static final int FULL_BOUNDS_PREV_PCT = 75;
    public static final int FULL_BOUNDS_OVERLAP_PCT = 50;
    public static final int POPUP_OVERLAP_PCT = 10;
    /** Accessibility recheck cadence while a popup is held. */
    public static final long RECHECK_FIRST_MS = 1_200L;
    public static final long RECHECK_SECOND_MS = 3_500L;
    public static final long RECHECK_STEADY_MS = 6_000L;
    /** ~6 min fast rechecks, then slow cadence while held. */
    public static final int RECHECK_MAX_ATTEMPTS = 62;

    // UsageEvents.Event types (values fixed by the platform).
    public static final int EV_RESUMED = 1;   // ACTIVITY_RESUMED
    public static final int EV_PAUSED = 2;    // ACTIVITY_PAUSED
    public static final int EV_STOPPED = 23;  // ACTIVITY_STOPPED
    public static final int EV_NONE = 0;

    /**
     * Accessibility window-state event for {@code pkg} while
     * {@code prev} is the tracked foreground.
     *
     * @param eventPct  event window area % of screen, -1 unknown
     * @param prevPct   prev window area % of screen, -1 unknown/absent
     * @param prevDesiredHz desired Hz of prev (forced when &gt; 0)
     * @param eventExplicitHz explicit per-app Hz of pkg, 0 = none
     */
    public static Decision accessibilityEvent(int eventPct, int prevPct,
                                              int prevDesiredHz,
                                              int eventExplicitHz) {
        return accessibilityEvent(eventPct, prevPct, prevDesiredHz,
                eventExplicitHz, -1);
    }

    /**
     * @param overlapPct percent of the event window overlapping
     *                   the prev window, -1 unknown
     */
    public static Decision accessibilityEvent(int eventPct, int prevPct,
                                              int prevDesiredHz,
                                              int eventExplicitHz,
                                              int overlapPct) {
        // Explicit per-app rate always wins, popup or not.
        if (eventExplicitHz > 0) return Decision.DISPATCH;
        // Nothing forced to protect: normal switch, no delay.
        if (prevDesiredHz <= 0) return Decision.DISPATCH;
        if (eventPct >= FULLSCREEN_PCT) {
            // 0.12.14: candidate fullscreen AND forced app still
            // reported fullscreen behind it = floating popup with
            // full-screen bounds, or the switch animation. The
            // popup is not counted; the recheck dispatches once
            // the forced window is really gone/shrunk.
            // Chowkidar R1: prev 84% + overlap 100% also holds;
            // candidate size alone must not ignore overlap.
            return (prevPct >= FULLSCREEN_PCT
                    || (prevPct >= FULL_BOUNDS_PREV_PCT
                            && overlapPct >= FULL_BOUNDS_OVERLAP_PCT))
                    ? Decision.HOLD : Decision.DISPATCH;
        }
        if (eventPct >= 0) {
            // Small window: popup unless true split-screen is
            // proven (tiling, non-overlapping). Prev unknown/
            // absent is NOT proof the game closed.
            return isSplitScreen(eventPct, prevPct, overlapPct)
                    ? Decision.DISPATCH : Decision.HOLD;
        }
        // Event window size unknown (still animating, root null).
        // Do not dispatch Auto blind over a forced app; recheck
        // with fresh bounds.
        return Decision.DEFER;
    }

    /**
     * True split-screen proof: both windows at most 65%, together
     * tiling at least 85% of the screen, and (when bounds are
     * known) the event window not overlapping the forced app.
     * A popup over a shrunk-reported game window fails the
     * overlap test; the old "event >= 70% of prev" ratio alone
     * let such popups dispatch Auto (0.12.14 flip).
     */
    public static boolean isSplitScreen(int eventPct, int prevPct,
                                        int overlapPct) {
        if (eventPct < 0 || prevPct < 0) return false;
        if (eventPct > SPLIT_MAX_PCT || prevPct > SPLIT_MAX_PCT) {
            return false;
        }
        if (eventPct + prevPct < SPLIT_SUM_PCT) return false;
        return overlapPct < POPUP_OVERLAP_PCT;
    }

    /**
     * Accessibility hold recheck: {@code rootPkg} is the active
     * window root while {@code prev} is still tracked foreground.
     * A popup-sized root over a still-fullscreen (or unreported)
     * forced prev holds at ANY attempt; the old ">=60% after ~5s
     * is a real switch" rule is removed because WhatsApp popups
     * live exactly in that range. A real switch is recognised by
     * the root reaching fullscreen, or prev shrinking (split).
     */
    public static Decision accessibilityRecheck(int rootPct, int prevPct,
                                                int prevDesiredHz,
                                                int rootExplicitHz,
                                                int attempt) {
        return accessibilityRecheck(rootPct, prevPct, prevDesiredHz,
                rootExplicitHz, attempt, -1);
    }

    public static Decision accessibilityRecheck(int rootPct, int prevPct,
                                                int prevDesiredHz,
                                                int rootExplicitHz,
                                                int attempt,
                                                int overlapPct) {
        if (rootExplicitHz > 0) return Decision.DISPATCH;
        if (prevDesiredHz <= 0) return Decision.DISPATCH;
        if (rootPct >= FULLSCREEN_PCT) {
            // Both fullscreen: forced app still present behind a
            // full-bounds popup (or animation). Hold at every
            // attempt; dispatch only when prev is gone/shrunk,
            // which is the proven real fullscreen switch.
            return (prevPct >= FULLSCREEN_PCT
                    || (prevPct >= FULL_BOUNDS_PREV_PCT
                            && overlapPct >= FULL_BOUNDS_OVERLAP_PCT))
                    ? Decision.HOLD : Decision.DISPATCH;
        }
        if (isSplitScreen(rootPct, prevPct, overlapPct)) {
            return Decision.DISPATCH; // proven split-screen
        }
        if (attempt >= RECHECK_MAX_ATTEMPTS) {
            // Cap reached: a provably popup-sized root holds with
            // NO time limit, even if prev is unreported. Dispatch
            // at cap only when nothing is provable (root and prev
            // both unreadable): the escape hatch for a real
            // switch whose windows never became readable.
            if (rootPct >= 0) return Decision.HOLD;
            return prevPct >= FULLSCREEN_PCT
                    ? Decision.HOLD : Decision.DISPATCH;
        }
        return Decision.HOLD;
    }

    /** Delay before recheck attempt {@code attempt} (1-based). */
    public static long recheckDelayMs(int attempt) {
        if (attempt <= 1) return RECHECK_FIRST_MS;
        if (attempt == 2) return RECHECK_SECOND_MS;
        if (attempt > RECHECK_MAX_ATTEMPTS) return 30_000L;
        return RECHECK_STEADY_MS;
    }

    /**
     * Usage Access switch candidate: usage stats say {@code pkg}
     * is most recent while forced {@code prev} is tracked.
     *
     * @param prevLastEvent last UsageEvents lifecycle type of prev
     *                      (EV_RESUMED/EV_PAUSED/EV_STOPPED/EV_NONE)
     * @param pendingSinceMs when this candidate was first seen
     * @param nowMs current time
     */
    public static Decision usageSwitch(int prevLastEvent,
                                       int prevDesiredHz,
                                       int eventExplicitHz,
                                       long pendingSinceMs,
                                       long nowMs) {
        return usageSwitch(prevLastEvent, prevDesiredHz,
                eventExplicitHz, pendingSinceMs, nowMs, pendingSinceMs);
    }

    /**
     * @param stoppedSinceMs when STOPPED was FIRST seen for this
     *        candidate (0 = not seen). The grace measures
     *        STOPPED persistence from here, not candidate age:
     *        Chowkidar R1 proved a STOPPED arriving 10s into a
     *        popup hold dispatched instantly on the old clock.
     */
    public static Decision usageSwitch(int prevLastEvent,
                                       int prevDesiredHz,
                                       int eventExplicitHz,
                                       long pendingSinceMs,
                                       long nowMs,
                                       long stoppedSinceMs) {
        if (eventExplicitHz > 0) return Decision.DISPATCH;
        if (prevDesiredHz <= 0) return Decision.DISPATCH;
        switch (prevLastEvent) {
            case EV_STOPPED:
                // Game fully stopped: real fullscreen switch --
                // but only after the signal persists through a
                // confirmation grace (0.12.14). UsageEvents lag
                // meant a stale/early STOPPED (or a popup that
                // stops the game on some OEMs) flipped Auto in
                // first and the watchdog rescued a second later.
                // During the grace nothing is written and the
                // forced app stays foreground; a PAUSED arriving
                // in the grace holds instead, with no flip ever.
                long stoppedAt = stoppedSinceMs > 0
                        ? stoppedSinceMs : nowMs;
                return nowMs - stoppedAt >= STOPPED_CONFIRM_MS
                        ? Decision.DISPATCH : Decision.DEFER;
            case EV_PAUSED:
                // Game paused but not stopped: still visible
                // behind a floating popup. Hold, no time limit;
                // the tick re-evaluates every poll, so a later
                // STOP (popup expanded / game closed) dispatches.
                return Decision.HOLD;
            case EV_RESUMED:
                // Both resumed = freeform popup OR split-screen;
                // either way the forced app is still visible, so
                // the popup/focused app is not counted and its
                // rate never applies (0.12.14 permanent rule;
                // this instant dispatch was the YouTube Music
                // flip). Usage Access cannot tell popup from
                // split; when Accessibility windows are readable
                // the caller proves split/fullscreen by bounds
                // and dispatches there. Explicit rates still win
                // above, and a later STOPPED dispatches below.
                return Decision.HOLD;
            default:
                // No lifecycle signal readable on this phone:
                // confirm the switch for a few seconds so a quick
                // popup reply never drops the game rate. A popup
                // held longer than this can still steal Auto on
                // such phones; the watchdog rescue restores 120Hz
                // when the game returns. Honest limit, logged.
                return nowMs - pendingSinceMs >= USAGE_CONFIRM_MS
                        ? Decision.DISPATCH : Decision.DEFER;
        }
    }

    /**
     * 0.12.14 MiraHz own-window vote (pure, JVM-tested): which Hz
     * MiraHz's window asks for. 0 = Auto (no vote, no battery
     * waste). Service OFF = Auto. MiraHz's own desired rate wins
     * (fullscreen MiraHz, or explicit rate over a game). Else,
     * while another forced-rate app is tracked foreground,
     * MiraHz's visible window is a popup over it and votes the
     * held rate so it cannot drag the panel to 60. Else Auto.
     */
    public static int windowVoteHz(boolean serviceOn,
                                   String foregroundPkg, String ownPkg,
                                   int foregroundDesiredHz,
                                   int ownDesiredHz) {
        if (!serviceOn) return 0;
        if (ownDesiredHz > 0) return ownDesiredHz;
        if (foregroundPkg != null && !foregroundPkg.isEmpty()
                && !foregroundPkg.equals(ownPkg)
                && foregroundDesiredHz > 0) {
            return foregroundDesiredHz;
        }
        return 0;
    }

    /**
     * Watchdog rescue: Auto (or a wrong rate) was applied while a
     * forced app is still present. Rescue only when the tracked
     * foreground has no explicit rate of its own and the forced
     * app is provably still there: fullscreen window behind the
     * popup (Accessibility), or paused-not-stopped / resumed
     * (Usage events). Split-screen (forced app ~50%, both
     * resumed) and a real switch (forced app stopped/gone) never
     * rescue. Retries are capped by the caller.
     */
    public static boolean shouldRescue(int trackedExplicitHz,
                                       int forcedDesiredHz,
                                       int currentHz,
                                       int forcedWindowPct,
                                       int trackedWindowPct,
                                       int forcedLastEvent,
                                       long forcedEventAtMs,
                                       long trackedResumedAtMs) {
        if (trackedExplicitHz > 0) return false;
        if (forcedDesiredHz <= 0) return false;
        if (currentHz == forcedDesiredHz) return false;
        // Tracked app itself fullscreen = real switch, even if
        // the forced app's window/event has not settled yet.
        if (trackedWindowPct >= FULLSCREEN_PCT) return false;
        if (forcedWindowPct >= FULLSCREEN_PCT) return true;
        // Window percent unknown (-1) or small: fall back to the
        // lifecycle signal. A known small window (split-screen)
        // must not rescue even if events look paused.
        if (forcedWindowPct >= 0) return false;
        if (forcedLastEvent == EV_PAUSED) return true;
        // Resumed only counts when the forced app resumed AFTER
        // the tracked app (popup closed, game back, tracked
        // stale). Both-resumed with tracked last is split-screen.
        return forcedLastEvent == EV_RESUMED
                && forcedEventAtMs > trackedResumedAtMs;
    }
}
