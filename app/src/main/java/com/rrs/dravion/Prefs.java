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
        String v = ui(c).getString("dr_writer_engine", "modify");
        return ("wireless".equals(v) || "shizuku".equals(v)) ? v : "modify";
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
