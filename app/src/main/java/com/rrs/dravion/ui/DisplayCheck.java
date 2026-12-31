package com.rrs.dravion.ui;

import android.content.Context;
import android.content.SharedPreferences;
import android.hardware.display.DisplayManager;
import android.view.Display;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.Prefs;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * 0.11.7: ONE shared LTPO criteria for Settings UI and the monitor
 * service (they disagreed before). LTPO = very low minimum rate
 * (<=30Hz) or a 120Hz+ panel with 5+ modes. peek() is read-only
 * (safe in composition: no prefs/EventLog writes); ensure() persists
 * + logs only when the result changed.
 */
public final class DisplayCheck {
    private DisplayCheck() {}

    /**
     * Fix round 2: rates of the DEFAULT (internal/primary) display
     * only. Panel max, UI rate offers and LTPO must describe the
     * phone's own panel: a 240Hz external monitor or a foldable's
     * other screen in a union made panelMax 240 on a 120Hz phone,
     * so the FORCED peak=1 sentinel never fired, 144/165 were
     * offered on a 120 panel, and LTPO was polluted. The all-display
     * union survives only as diagnostics info (allDisplayRates).
     */
    private static List<Float> rates(Context c) {
        List<Float> out = new ArrayList<>();
        try {
            DisplayManager dm = (DisplayManager) c.getSystemService(Context.DISPLAY_SERVICE);
            if (dm != null) {
                Display d = dm.getDisplay(Display.DEFAULT_DISPLAY);
                if (d != null) {
                    Set<Float> set = new LinkedHashSet<>();
                    for (Display.Mode m : d.getSupportedModes()) {
                        set.add((float) snapHz(m.getRefreshRate()));
                    }
                    out.addAll(set);
                }
            }
        } catch (Exception ignored) {}
        return out;
    }

    /** Diagnostics only: union of every display (foldable/external). */
    static List<Float> allDisplayRates(Context c) {
        List<Float> out = new ArrayList<>();
        try {
            DisplayManager dm = (DisplayManager) c.getSystemService(Context.DISPLAY_SERVICE);
            if (dm != null) {
                Set<Float> set = new LinkedHashSet<>();
                Display[] displays = dm.getDisplays();
                if (displays != null) {
                    for (Display d : displays) {
                        if (d == null) continue;
                        for (Display.Mode m : d.getSupportedModes()) {
                            set.add((float) snapHz(m.getRefreshRate()));
                        }
                    }
                }
                out.addAll(set);
            }
        } catch (Exception ignored) {}
        return out;
    }

    /** 59.94->60, 119.88->120, 143.9->144, 164.9->165, 1/10/24 kept. */
    static int snapHz(float r) {
        int[] known = {1, 10, 24, 30, 48, 60, 72, 90, 120, 144, 165, 240};
        int best = Math.round(r);
        float bestDiff = Float.MAX_VALUE;
        for (int k : known) {
            float diff = Math.abs(r - k);
            if (diff < bestDiff) { bestDiff = diff; best = k; }
        }
        return bestDiff <= 2.0f ? best : Math.round(r);
    }

    private static boolean computeLtpo(List<Float> rates) {
        if (rates.isEmpty()) return false;
        float min = Float.MAX_VALUE, max = 0f;
        for (float r : rates) { min = Math.min(min, r); max = Math.max(max, r); }
        // 0.12.0: 5+ modes alone is NOT LTPO - a 165Hz gaming panel
        // (60/90/120/144/165, no low modes) was misread as LTPO and
        // Touch Adaptive got greyed out on exactly those phones.
        // LTPO = a very low mode, or a dense 1..120-style ladder.
        return Math.round(min) <= 30
                || (Math.round(max) >= 120 && rates.size() >= 7);
    }

    /** Read-only: cached value, else computed without writing/logging. */
    public static boolean peekLtpo(Context c) {
        // Live default-display modes first (like panelMaxHz): a cache
        // written by the old all-display union must not keep a wrong
        // LTPO answer alive. Cache is only the no-live-modes fallback.
        List<Float> live = rates(c);
        if (!live.isEmpty()) return computeLtpo(live);
        SharedPreferences ui = Prefs.ui(c);
        if (ui.contains("dr_display_ltpo_v2")) {
            return Prefs.boolSafe(ui, "dr_display_ltpo_v2", false);
        }
        return false;
    }

    /** Persist + log only on change. Call off the main thread. */
    public static boolean ensureLtpo(Context c) {
        List<Float> rates = rates(c);
        boolean ltpo = computeLtpo(rates);
        SharedPreferences ui = Prefs.ui(c);
        int max = 60, min = 60;
        if (!rates.isEmpty()) {
            float mn = Float.MAX_VALUE, mx = 0f;
            for (float r : rates) { mn = Math.min(mn, r); mx = Math.max(mx, r); }
            min = Math.round(mn); max = Math.round(mx);
        }
        boolean changed = !ui.contains("dr_display_ltpo_v2")
                || Prefs.boolSafe(ui, "dr_display_ltpo_v2", false) != ltpo
                || Prefs.intSafe(ui, "dr_display_max_hz", 0) != max
                || Prefs.intSafe(ui, "dr_display_min_hz", 0) != min;
        if (changed) {
            ui.edit().putBoolean("dr_display_ltpo_v2", ltpo)
                    .putBoolean("dr_display_ltpo", ltpo)
                    .putInt("dr_display_max_hz", max)
                    .putInt("dr_display_min_hz", min).apply();
            EventLog.log(c, "I", "Smart",
                    "Display check: modes " + rates
                            + " (all displays " + allDisplayRates(c) + ") -> "
                            + (ltpo ? "LTPO, Touch Adaptive greyed out"
                                    : "standard, Touch Adaptive available"));
        }
        return ltpo;
    }

    /** Contract name used by UI + service. Read-only peek. */
    public static boolean isLtpo(Context c) { return peekLtpo(c); }

    /** Panel max Hz (for peak=1 sentinel); 120 only as last fallback.
     *  Live default-display modes win over the cache (a stale 120
     *  cache on a 165Hz panel made the sentinel fire at 120; a
     *  union-polluted 240 cache must not stop it firing at 120). */
    /**
     * 0.12.8: actual panel mode rate right now (snapped), 0 when
     * unreadable. Phone log 2026-12-31 01:26: Free Fire foreground
     * capped at 60Hz (window vote 60, GameSpace setGameRefreshRate
     * 60) while MiraHz believed 120Hz was applied and the stored
     * keys were never re-checked against the real panel. The
     * monitor watchdog compares desired vs this actual rate.
     * This is the display MODE rate, not rendered fps: a game
     * rendering 60fps on a 120Hz mode still reads 120 here.
     */
    public static int actualHz(Context c) {
        try {
            DisplayManager dm = (DisplayManager)
                    c.getSystemService(Context.DISPLAY_SERVICE);
            if (dm != null) {
                Display d = dm.getDisplay(Display.DEFAULT_DISPLAY);
                if (d != null) return snapHz(d.getRefreshRate());
            }
        } catch (Exception ignored) {}
        return 0;
    }

    public static int panelMaxHz(Context c) {
        float max = 0f;
        for (float r : rates(c)) max = Math.max(max, r);
        if (max >= 60f) return Math.round(max);
        int cached = Prefs.intSafe(Prefs.ui(c), "dr_display_max_hz", 0);
        return cached >= 60 ? cached : 120;
    }
}
