package com.rrs.dravion;

import android.content.Context;
import android.content.SharedPreferences;

import java.util.List;

/** Exact port of Kotlin Core.kt Prefs: same files, same keys. */
public final class Prefs {
    private Prefs() {}

    public static SharedPreferences ui(Context c) {
        return c.getSharedPreferences("dravion_ui", Context.MODE_PRIVATE);
    }
    public static SharedPreferences user(Context c) {
        return c.getSharedPreferences("user_preferences", Context.MODE_PRIVATE);
    }
    public static SharedPreferences cat(Context c) {
        return c.getSharedPreferences("categories_preferences", Context.MODE_PRIVATE);
    }
    public static SharedPreferences rules(Context c) {
        return c.getSharedPreferences("dravion_rules", Context.MODE_PRIVATE);
    }
    public static SharedPreferences diag(Context c) {
        return c.getSharedPreferences("dravion_diag", Context.MODE_PRIVATE);
    }
    public static SharedPreferences main(Context c) {
        return c.getSharedPreferences("com.rrs.dravion_preferences", Context.MODE_PRIVATE);
    }

    public static boolean serviceOn(Context c) {
        // 0.11.9: a corrupt/legacy pref type must never crash the
        // Accessibility bind path; wrong type = default.
        try { return ui(c).getBoolean("dr_service_on", true); }
        catch (Exception e) { return true; }
    }
    public static String detection(Context c) {
        String v;
        try { v = ui(c).getString("dr_active_engine", "accessibility"); }
        catch (Exception e) { v = "accessibility"; }
        // Bug54: only the two detection engines are valid; anything else
        // (old backup "shizuku", corrupt value) falls back safely.
        return "usage".equals(v) ? "usage" : "accessibility";
    }
    public static String writer(Context c) {
        String v;
        try { v = ui(c).getString("dr_writer_engine", "modify"); }
        catch (Exception e) { v = "modify"; }
        return ("wireless".equals(v) || "shizuku".equals(v)) ? v : "modify";
    }

    // ---- Battery saver switches (0.12.3) ----
    // Every switch defaults ON = the behaviour before these switches
    // existed, so an update or an old backup changes nothing. OFF
    // really stops the named work (poll/query/IO/shell), it is not a
    // UI-only switch. The mAh figures shown in Settings are
    // ESTIMATES from wakeup/poll/IO counts in this code (poll
    // intervals, query rates, write-per-event), never measured
    // per-feature drain: Android cannot attribute mAh to one
    // feature of one app. Ranges assume a typical day (screen on
    // part of the day); a feature that only runs in one mode
    // (Wireless writer, overlay on, Diagnostics open) costs ~0
    // outside that mode.
    public static final String BATT_FAST_CHECKS = "dr_batt_fast_checks";
    public static final String BATT_RECONCILE = "dr_batt_reconcile";
    public static final String BATT_USAGE_RESCUE = "dr_batt_usage_rescue";
    public static final String BATT_EVENT_LOG = "dr_batt_event_log";
    public static final String BATT_WIRELESS_KEEPALIVE =
            "dr_batt_wireless_keepalive";
    public static final String BATT_OVERLAY_FAST = "dr_batt_overlay_fast";
    public static final String BATT_DIAG_REFRESH = "dr_batt_diag_refresh";
    public static final String BATT_SCREEN_UPDATES = "dr_batt_screen_updates";

    /** Safe boolean read: corrupt/legacy pref type = default, never crash. */
    public static boolean boolSafe(Context c, String key, boolean def) {
        try { return ui(c).getBoolean(key, def); }
        catch (Exception e) { return def; }
    }

    /** Safe boolean read from any prefs file (corrupt type = default). */
    public static boolean boolSafe(SharedPreferences p, String key, boolean def) {
        try { return p.getBoolean(key, def); }
        catch (Exception e) { return def; }
    }

    /** Safe int/string reads: corrupt pref type = default. */
    public static int intSafe(SharedPreferences p, String key, int def) {
        try { return p.getInt(key, def); }
        catch (Exception e) { return def; }
    }
    public static String stringSafe(SharedPreferences p, String key, String def) {
        try {
            String v = p.getString(key, def);
            return v != null ? v : def;
        } catch (Exception e) { return def; }
    }
    public static long longSafe(SharedPreferences p, String key, long def) {
        try { return p.getLong(key, def); }
        catch (Exception e) { return def; }
    }
    public static String stringSafe(Context c, String key, String def) {
        try {
            String v = ui(c).getString(key, def);
            return v != null ? v : def;
        } catch (Exception e) { return def; }
    }

    // ---- Settings collapsible sections (0.12.4) ----
    // Plain booleans in the ui prefs, safe-read everywhere, so
    // rotation/process death restore the layout and a corrupt or
    // crafted value can never crash Settings. Defaults keep the
    // page short: the long Battery saver switches, Refresh
    // overlay and Animation sections start collapsed; the rest
    // start expanded. Search ignores collapsed state (forced
    // open) without rewriting it.
    public static final String SECTION_ENGINE =
            "dr_settings_collapsed_engine";
    public static final String SECTION_BATTERY =
            "dr_settings_collapsed_battery";
    public static final String SECTION_BATT_SAVERS =
            "dr_settings_collapsed_batt_savers";
    public static final String SECTION_AUTOMATION =
            "dr_settings_collapsed_automation";
    public static final String SECTION_APPEARANCE =
            "dr_settings_collapsed_appearance";
    public static final String SECTION_OVERLAY =
            "dr_settings_collapsed_overlay";
    public static final String SECTION_ANIMATION =
            "dr_settings_collapsed_animation";
    public static final String SECTION_DATA =
            "dr_settings_collapsed_data";
    // Diagnostics Logs section (0.12.12): same collapsed-section
    // pattern, default expanded (sectionCollapsedDefault is
    // false for it), remembered across rotation/process death
    // and round-tripped in backup like the Settings sections.
    public static final String SECTION_DIAG_LOGS =
            "dr_diag_logs_collapsed";
    public static final String[] SETTINGS_SECTION_KEYS = {
            SECTION_ENGINE, SECTION_BATTERY, SECTION_BATT_SAVERS,
            SECTION_AUTOMATION, SECTION_APPEARANCE, SECTION_OVERLAY,
            SECTION_ANIMATION, SECTION_DATA};

    public static boolean sectionCollapsedDefault(String key) {
        return SECTION_BATT_SAVERS.equals(key)
                || SECTION_OVERLAY.equals(key)
                || SECTION_ANIMATION.equals(key);
    }

    public static boolean sectionCollapsed(Context c, String key) {
        return boolSafe(c, key, sectionCollapsedDefault(key));
    }

    /** Battery switch state; default ON (previous behaviour). */
    public static boolean battOn(Context c, String key) {
        return boolSafe(c, key, true);
    }

    /** Auto/60/90/120 everywhere; 144/165 on panels that support
     *  them (0.12.0). Restored odd values snap to the nearest. */
    public static int nearestValidHz(int hz) {
        if (hz <= 0) return 0;
        if (hz <= 75) return 60;
        if (hz <= 105) return 90;
        if (hz <= 132) return 120;
        if (hz <= 154) return 144;
        return 165;
    }

    public static int rateForApp(Context c, String pkg) {
        try {
            return nearestValidHz(user(c).getInt(pkg, 0));
        } catch (Exception e) { return 0; }
    }
    public static void setRateApp(Context c, String pkg, int hz) {
        if (hz <= 0) user(c).edit().remove(pkg).apply();
        else user(c).edit().putInt(pkg, hz).apply();
    }

    /** 0.12.1: single shared resolver (Categories) for engine + UI. */
    public static String categoryName(Context c, String pkg) {
        return Categories.categoryName(c, pkg);
    }

    public static int rateForCategory(Context c, String name) {
        try {
            return nearestValidHz(cat(c).getInt(name, 0));
        } catch (Exception e) { return 0; }
    }
    public static void setRateCategory(Context c, String name, int hz) {
        if (hz <= 0) cat(c).edit().remove(name).apply();
        else cat(c).edit().putInt(name, hz).apply();
    }

    public static final List<String> CATEGORIES = Categories.CATEGORIES;
}
