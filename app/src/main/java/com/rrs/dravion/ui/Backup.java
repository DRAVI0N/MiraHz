package com.rrs.dravion.ui;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.provider.Settings;

import com.rrs.dravion.Categories;
import com.rrs.dravion.Engine;
import com.rrs.dravion.EventLog;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.RateWriter;
import com.rrs.dravion.ShellResult;
import com.rrs.dravion.Writers;
import com.rrs.dravion.compose.SheetsKt;
import com.rrs.dravion.shizuku.ShizukuShell;
import com.rrs.dravion.wireless.DravionWireless;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * Backup / restore. Logic only; the bottom card is Compose (Sheets.kt).
 *
 * Hardened restore (Bugs 7/8/31/51/54/55/56):
 * - Identity is an AND check: app=="MiraHz" AND a supported version.
 * - File size is capped; a huge/bad file is rejected, never OOM.
 * - Everything is validated into staging maps first; only then is
 *   anything applied (atomic-ish). Empty sections never clear rates;
 *   a section with entries but zero valid values rejects the restore.
 * - dr_writer_engine is backed up; dead dr_language / dr_refresh_method
 *   are no longer written and are ignored (no crash) in old backups.
 * - dr_active_engine only accessibility/usage; strings/keys bounded;
 *   overlay x/y clamped; service/overlay are not turned ON without
 *   the permission that makes them work.
 * - Animation scale re-applies only when the backup itself says it
 *   was applied, through a ready shell writer, with rc + readback
 *   verification; failure is reported, never claimed as applied.
 */
public final class Backup {
    public static final int REQ_EXPORT = 7101;
    public static final int REQ_IMPORT = 7102;

    private static final int BACKUP_VERSION = 1;
    private static final int MAX_BACKUP_BYTES = 2_000_000;
    private static final int MAX_RATE_ENTRIES = 5_000;
    private static final int MAX_STRING_LEN = 512;

    private static final String[] APPEARANCE_KEYS = {
            "dr_theme", "dr_accent", "dr_accent_custom", "dr_amoled", "dr_dynamic",
            "dr_animation", "dr_grid_density", "dr_shadow_level",
            "dr_haptic_strength", "dr_motion_fx", "dr_ripple_fx",
            "dr_haptic_fx", "dr_active_engine", "dr_writer_engine",
            "dr_show_refresh_rate",
            "dr_overlay_x", "dr_overlay_y", "dr_overlay_text_sp", "dr_overlay_hue",
            "dr_overlay_accent", "dr_overlay_engine", "dr_overlay_pill",
            "dr_overlay_opacity", "dr_overlay_hz_color", "dr_overlay_idle_dim",
            "dr_service_on", "dr_boot_autostart", "dr_touch_adaptive",
            "dr_anim_mode", "dr_anim_w", "dr_anim_t", "dr_anim_a", "dr_anim_applied",
            "dr_app_list_view", "dr_app_extra_filter", "dr_app_sort_filter",
            "dr_recent_colors", "dr_app_chip",
            // Battery saver switches (0.12.3). Old backups without
            // them restore untouched: every switch stays at its
            // default ON (previous behaviour), never a crash.
            "dr_batt_fast_checks", "dr_batt_reconcile",
            "dr_batt_usage_rescue", "dr_batt_event_log",
            "dr_batt_wireless_keepalive", "dr_batt_overlay_fast",
            "dr_batt_diag_refresh", "dr_batt_screen_updates",
            // Settings collapsed sections (0.12.4). Old backups
            // without them leave the current layout untouched.
            "dr_settings_collapsed_engine", "dr_settings_collapsed_battery",
            "dr_settings_collapsed_batt_savers",
            "dr_settings_collapsed_automation",
            "dr_settings_collapsed_appearance",
            "dr_settings_collapsed_overlay",
            "dr_settings_collapsed_animation", "dr_settings_collapsed_data",
            // Diagnostics Logs collapsed section (0.12.12). Old
            // backups without it leave the layout untouched.
            "dr_diag_logs_collapsed"
    };
    private static final Set<String> BOOL_KEYS = new HashSet<>(Arrays.asList(
            "dr_amoled", "dr_dynamic", "dr_motion_fx", "dr_ripple_fx", "dr_haptic_fx",
            "dr_show_refresh_rate", "dr_overlay_accent", "dr_overlay_pill",
            "dr_overlay_hz_color", "dr_overlay_idle_dim", "dr_service_on",
            "dr_boot_autostart", "dr_touch_adaptive", "dr_anim_applied",
            "dr_app_list_view", "batteryEnabled", "sched_on", "power_on",
            "dr_batt_fast_checks", "dr_batt_reconcile",
            "dr_batt_usage_rescue", "dr_batt_event_log",
            "dr_batt_wireless_keepalive", "dr_batt_overlay_fast",
            "dr_batt_diag_refresh", "dr_batt_screen_updates",
            "dr_settings_collapsed_engine", "dr_settings_collapsed_battery",
            "dr_settings_collapsed_batt_savers",
            "dr_settings_collapsed_automation",
            "dr_settings_collapsed_appearance",
            "dr_settings_collapsed_overlay",
            "dr_settings_collapsed_animation",
            "dr_settings_collapsed_data",
            "dr_diag_logs_collapsed"));
    private static final Set<String> INT_KEYS = new HashSet<>(Arrays.asList(
            "dr_accent_custom", "dr_haptic_strength", "dr_overlay_x", "dr_overlay_y",
            "dr_overlay_text_sp", "dr_overlay_hue", "dr_overlay_opacity",
            "dr_anim_mode", "dr_anim_w", "dr_anim_t", "dr_anim_a",
            "dr_app_extra_filter", "dr_app_sort_filter",
            "sched_start", "sched_end", "sched_hz", "power_hz", "power_thresh"));
    private static final String[] BATT_KEYS = {
            Prefs.BATT_FAST_CHECKS, Prefs.BATT_RECONCILE,
            Prefs.BATT_USAGE_RESCUE, Prefs.BATT_EVENT_LOG,
            Prefs.BATT_WIRELESS_KEEPALIVE, Prefs.BATT_OVERLAY_FAST,
            Prefs.BATT_DIAG_REFRESH, Prefs.BATT_SCREEN_UPDATES};
    private static final String[] SETTINGS_KEYS = {
            "batteryEnabled", "batteryLevel", "overrideRefreshMode"};
    private static final String[] RULES_KEYS = {
            "sched_on", "sched_start", "sched_end", "sched_hz",
            "power_on", "power_hz", "power_thresh"};
    private static final Map<String, Set<String>> VALID = new HashMap<>();

    static {
        VALID.put("dr_theme", set("light", "dark", "system"));
        VALID.put("dr_accent", set("lime", "blue", "teal", "purple", "pink", "orange", "custom"));
        VALID.put("dr_animation", set("low", "medium", "high"));
        VALID.put("dr_grid_density", set("compact", "default", "large"));
        VALID.put("dr_shadow_level", set("off", "subtle", "strong", "glow"));
        // Bug54: detection engine is accessibility or usage only.
        VALID.put("dr_active_engine", set("accessibility", "usage"));
        VALID.put("dr_writer_engine", set("modify", "wireless", "shizuku"));
        VALID.put("dr_overlay_engine", set("panel", "live", "auto"));
        VALID.put("dr_app_chip", set("all", "system", "sideloaded"));
        VALID.put("overrideRefreshMode", set("AUTO", "AOSP", "FORCED", "SAMSUNG", "VIVO", "XIAOMI"));
    }

    private static Set<String> set(String... v) {
        return new HashSet<>(Arrays.asList(v));
    }

    private Backup() {
    }

    /** Bottom card: Backup / Restore picker rows (Compose sheet). */
    public static void showSheet(Activity a) {
        SheetsKt.showBackupSheet(a);
    }

    /** Alias matching the Kotlin entry name. */
    public static void show(Activity a) {
        showSheet(a);
    }

    public static void startExport(Activity a) {
        String name = "MiraHz-backup-"
                + new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date())
                + ".json";
        Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("application/json");
        i.putExtra(Intent.EXTRA_TITLE, name);
        try {
            a.startActivityForResult(i, REQ_EXPORT);
        } catch (Exception e) {
            EventLog.log(a, "E", "Backup", "export picker failed " + e.getMessage());
            UiKit.pill(a, "Backup failed: no file picker");
        }
    }

    public static void startImport(Activity a) {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        i.putExtra(Intent.EXTRA_MIME_TYPES,
                new String[]{"application/json", "text/plain", "*/*"});
        try {
            a.startActivityForResult(i, REQ_IMPORT);
        } catch (Exception e) {
            EventLog.log(a, "E", "Backup", "import picker failed " + e.getMessage());
            UiKit.pill(a, "Restore failed: no file picker");
        }
    }

    /** Host activity forwards onActivityResult here. Returns true if handled. */
    public static boolean onResult(Activity a, int requestCode, int resultCode, Intent data) {
        if (requestCode != REQ_EXPORT && requestCode != REQ_IMPORT) return false;
        Uri uri = data != null ? data.getData() : null;
        if (resultCode != Activity.RESULT_OK || uri == null) return true;
        new Thread(() -> {
            String msg = requestCode == REQ_EXPORT ? writeTo(a, uri) : readFrom(a, uri);
            a.runOnUiThread(() -> {
                UiKit.pill(a, msg);
                if (requestCode == REQ_IMPORT && msg.startsWith("Backup restored")) {
                    Engine.refresh(a);
                    a.recreate();
                }
            });
        }).start();
        return true;
    }

    public static String exportJson(Context c) {
        try {
            JSONObject root = new JSONObject();
            root.put("app", "MiraHz");
            root.put("version", BACKUP_VERSION);
            JSONObject perApp = new JSONObject();
            for (Map.Entry<String, ?> e : Prefs.user(c).getAll().entrySet()) {
                if (e.getValue() instanceof Integer && (Integer) e.getValue() > 0) {
                    perApp.put(e.getKey(), e.getValue());
                }
            }
            root.put("perApp", perApp);
            JSONObject cats = new JSONObject();
            for (Map.Entry<String, ?> e : Prefs.cat(c).getAll().entrySet()) {
                if (e.getValue() instanceof Integer && (Integer) e.getValue() > 0) {
                    cats.put(e.getKey(), e.getValue());
                }
            }
            root.put("categories", cats);
            // 0.12.1: manual per-app category choices round-trip too.
            JSONObject manualCats = new JSONObject();
            for (Map.Entry<String, ?> e : Categories.manualPrefs(c).getAll().entrySet()) {
                if (e.getValue() instanceof String
                        && Categories.CATEGORIES.contains(e.getValue())) {
                    manualCats.put(e.getKey(), e.getValue());
                }
            }
            root.put("manualCategories", manualCats);
            SharedPreferences ui = Prefs.ui(c);
            JSONObject appearance = new JSONObject();
            for (String k : APPEARANCE_KEYS) {
                if (ui.contains(k)) appearance.put(k, ui.getAll().get(k));
            }
            // Battery switches always export their effective value
            // (default ON when never toggled), so a backup captures
            // the real state instead of "key absent".
            for (String k : BATT_KEYS) {
                appearance.put(k, Prefs.battOn(c, k));
            }
            // Collapsed sections export their effective value
            // (default when never toggled), like the battery
            // switches, so restore reproduces the exact layout.
            for (String k : Prefs.SETTINGS_SECTION_KEYS) {
                appearance.put(k, Prefs.sectionCollapsed(c, k));
            }
            appearance.put(Prefs.SECTION_DIAG_LOGS,
                    Prefs.sectionCollapsed(c, Prefs.SECTION_DIAG_LOGS));
            // 0.11.7: per-app Smart Session dismissals round-trip too.
            JSONObject smartDismiss = new JSONObject();
            for (Map.Entry<String, ?> e : ui.getAll().entrySet()) {
                if (e.getKey().startsWith("dr_smart_dismiss_")
                        && e.getValue() instanceof Boolean) {
                    smartDismiss.put(e.getKey(), e.getValue());
                }
            }
            appearance.put("dr_smart_dismiss", smartDismiss);
            root.put("appearance", appearance);
            JSONObject settings = new JSONObject();
            for (String k : SETTINGS_KEYS) {
                if (ui.contains(k)) settings.put(k, ui.getAll().get(k));
            }
            root.put("settings", settings);
            SharedPreferences rulesPrefs = Prefs.rules(c);
            JSONObject rules = new JSONObject();
            for (String k : RULES_KEYS) {
                if (rulesPrefs.contains(k)) rules.put(k, rulesPrefs.getAll().get(k));
            }
            root.put("rules", rules);
            return root.toString(2);
        } catch (Exception e) {
            EventLog.log(c, "E", "Backup", "exportJson failed " + e.getMessage());
            return "";
        }
    }

    public static String writeTo(Context c, Uri uri) {
        try {
            String json = exportJson(c);
            if (json == null || json.trim().isEmpty()) {
                EventLog.log(c, "E", "Backup", "backup export empty");
                return "Backup failed: nothing captured, file not touched";
            }
            new JSONObject(json); // validate before touching the file
            OutputStream out = c.getContentResolver().openOutputStream(uri, "wt");
            if (out == null) {
                EventLog.log(c, "E", "Backup", "openOutputStream returned null");
                return "Backup failed: could not open file";
            }
            try {
                out.write(json.getBytes(StandardCharsets.UTF_8));
            } finally {
                out.close();
            }
            String back = readAll(c, uri);
            if (back == null || !"MiraHz".equals(new JSONObject(back).optString("app"))) {
                EventLog.log(c, "E", "Backup", "written file did not read back matching");
                return "Backup failed: written file did not read back matching";
            }
            EventLog.log(c, "I", "Backup",
                    "Backup saved: " + json.getBytes(StandardCharsets.UTF_8).length + " bytes");
            return "Backup saved";
        } catch (Exception e) {
            EventLog.log(c, "E", "Backup",
                    "Backup failed: " + e.getClass().getSimpleName() + " " + e.getMessage());
            return "Backup failed: " + (e.getMessage() != null
                    ? e.getMessage() : e.getClass().getSimpleName());
        }
    }

    public static String readFrom(Context c, Uri uri) {
        try {
            String text = readAll(c, uri);
            if (text == null) {
                EventLog.log(c, "E", "Backup", "backup read failed or file too large");
                return "Restore failed: could not read file (missing or too large)";
            }
            if (text.startsWith("\uFEFF")) text = text.substring(1);
            return importJsonMessage(c, text);
        } catch (Exception e) {
            EventLog.log(c, "E", "Backup", "backup read failed "
                    + e.getClass().getSimpleName() + " " + e.getMessage());
            return "Restore failed: " + (e.getMessage() != null
                    ? e.getMessage() : e.getClass().getSimpleName());
        }
    }

    /** Bug55: capped read — a huge file is rejected, never OOM. */
    private static String readAll(Context c, Uri uri) throws Exception {
        InputStream in = c.getContentResolver().openInputStream(uri);
        if (in == null) return null;
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                if (bos.size() + n > MAX_BACKUP_BYTES) return null;
                bos.write(buf, 0, n);
            }
            return bos.toString("UTF-8");
        } finally {
            in.close();
        }
    }

    /** Contract entry: true when the backup was restored. */
    public static boolean importJson(Context c, String text) {
        return importJsonMessage(c, text).startsWith("Backup restored");
    }

    /**
     * Returns a user message. Validate everything first, then apply
     * (Bug56). Sections present with valid entries replace; missing
     * or empty sections are kept untouched (Bug7).
     */
    public static String importJsonMessage(Context c, String text) {
        if (text == null || text.length() > MAX_BACKUP_BYTES) {
            return "Restore failed: file too large or empty";
        }
        // Chowkidar round 4 B6: a deeply nested crafted file
        // (2MB of "[[[[...") makes org.json recurse into
        // StackOverflowError, which Exception does not catch.
        // Reject absurd nesting before parsing; a real MiraHz
        // backup nests only a few levels.
        int depth = 0;
        boolean inString = false;
        boolean escaped = false;
        for (int i = 0; i < text.length(); i++) {
            char ch = text.charAt(i);
            if (inString) {
                if (escaped) escaped = false;
                else if (ch == '\\') escaped = true;
                else if (ch == '"') inString = false;
                continue;
            }
            if (ch == '"') inString = true;
            else if (ch == '{' || ch == '[') {
                if (++depth > 64) {
                    return "Restore failed: not a MiraHz backup file";
                }
            } else if (ch == '}' || ch == ']') {
                if (depth > 0) depth--;
            }
        }
        JSONObject root;
        try {
            root = new JSONObject(text);
        } catch (Throwable e) {
            EventLog.log(c, "E", "Backup", "restore invalid JSON " + e.getMessage());
            return "Restore failed: not a MiraHz backup file";
        }
        // Bug7: identity AND-check + version validation.
        if (!"MiraHz".equals(root.optString("app"))) {
            return "Restore failed: not a MiraHz backup file";
        }
        Object versionObj = root.opt("version");
        if (!(versionObj instanceof Number)) {
            return "Restore failed: backup version missing";
        }
        int version = ((Number) versionObj).intValue();
        if (version < 1) return "Restore failed: backup version invalid";
        if (version > BACKUP_VERSION) {
            return "Restore failed: backup is from a newer MiraHz version";
        }

        // ---- Validate into staging (nothing applied yet) ----
        Map<String, Integer> stagedPerApp = null;
        Map<String, Integer> stagedCats = null;
        Map<String, String> stagedManualCats = null;
        Map<String, Object> stagedUi = new LinkedHashMap<>();
        Map<String, Object> stagedRules = new LinkedHashMap<>();
        int skipped = 0;
        List<String> notes = new ArrayList<>();
        try {
            JSONObject perApp = root.optJSONObject("perApp");
            if (perApp != null && perApp.length() > 0) {
                stagedPerApp = stageRates(perApp, false);
                if (stagedPerApp == null) {
                    return "Restore failed: per-app rates in backup are invalid";
                }
            }
            JSONObject cats = root.optJSONObject("categories");
            if (cats != null && cats.length() > 0) {
                stagedCats = stageRates(cats, true);
                if (stagedCats == null) {
                    return "Restore failed: category rates in backup are invalid";
                }
            }
            // 0.12.1: old backups have no manualCategories key; that
            // simply leaves current manual choices untouched.
            JSONObject manualCats = root.optJSONObject("manualCategories");
            if (manualCats != null && manualCats.length() > 0) {
                stagedManualCats = stageManualCategories(manualCats);
                if (stagedManualCats == null) {
                    return "Restore failed: manual categories in backup are invalid";
                }
            }
            JSONObject appearance = root.optJSONObject("appearance");
            if (appearance != null) {
                for (String k : APPEARANCE_KEYS) {
                    if (!appearance.has(k)) continue;
                    Object v = validateValue(k, appearance.get(k));
                    if (v == null) skipped++;
                    else stagedUi.put(k, v);
                }
            }
            if (appearance != null) {
                JSONObject sd = appearance.optJSONObject("dr_smart_dismiss");
                if (sd != null) {
                    Iterator<String> sdk = sd.keys();
                    int sdSeen = 0;
                    while (sdk.hasNext() && sdSeen++ < MAX_RATE_ENTRIES) {
                        String k = sdk.next();
                        if (k.startsWith("dr_smart_dismiss_")
                                && k.length() <= 255
                                && k.substring(17).matches("[A-Za-z0-9_.]+")
                                && sd.opt(k) instanceof Boolean) {
                            stagedUi.put(k, sd.optBoolean(k));
                        }
                    }
                }
            }
            // Old backup (before battery switches existed):
            // every feature was always on then, so restoring
            // it returns the switches to ON. Only when the
            // appearance section carries at least one valid
            // key: an empty/invalid section must stay a failed
            // restore (Bug56), never a false success that
            // flips switches. No appearance section at all
            // stays untouched.
            if (appearance != null && !stagedUi.isEmpty()) {
                for (String k : BATT_KEYS) {
                    if (!appearance.has(k)) stagedUi.put(k, true);
                }
            }
            JSONObject settings = root.optJSONObject("settings");
            if (settings != null) {
                for (String k : SETTINGS_KEYS) {
                    if (!settings.has(k)) continue;
                    Object v = validateValue(k, settings.get(k));
                    if (v == null) skipped++;
                    else stagedUi.put(k, v);
                }
            }
            JSONObject rules = root.optJSONObject("rules");
            if (rules != null) {
                for (String k : RULES_KEYS) {
                    if (!rules.has(k)) continue;
                    Object v = validateValue(k, rules.get(k));
                    if (v == null) skipped++;
                    else stagedRules.put(k, v);
                }
            }
        } catch (Exception e) {
            EventLog.log(c, "E", "Backup", "restore validation failed "
                    + e.getClass().getSimpleName() + " " + e.getMessage());
            return "Restore failed: backup file is damaged";
        }

        int totalStaged = (stagedPerApp != null ? stagedPerApp.size() : 0)
                + (stagedCats != null ? stagedCats.size() : 0)
                + (stagedManualCats != null ? stagedManualCats.size() : 0)
                + stagedUi.size() + stagedRules.size();
        if (totalStaged == 0) {
            // Bug56: no-op/invalid restore never claims success.
            return "Restore failed: no valid backup settings found";
        }

        // ---- Permission gates (0.11.7: keep the restored VALUE) ----
        // Missing permission must not eat the setting: the value stays
        // saved and starts working when permission arrives; only the
        // live start is skipped (overlay start below already checks).
        if (Boolean.TRUE.equals(stagedUi.get("dr_show_refresh_rate"))
                && !Settings.canDrawOverlays(c)) {
            notes.add("overlay saved, starts after permission");
            EventLog.log(c, "W", "Backup",
                    "Restore: overlay permission missing, value kept saved");
        }
        // Engine readiness: an unready restored engine is not selected;
        // the current valid choice stays.
        Object det = stagedUi.get("dr_active_engine");
        if (det instanceof String && !detectionReady(c, (String) det)) {
            stagedUi.remove("dr_active_engine");
            notes.add("detection engine kept (restored one not ready)");
            EventLog.log(c, "W", "Backup",
                    "Restore: detection " + det + " not ready, kept current");
        }
        Object wr = stagedUi.get("dr_writer_engine");
        if (wr instanceof String && !writerReady(c, (String) wr)) {
            stagedUi.remove("dr_writer_engine");
            notes.add("writing engine kept (restored one not ready)");
            EventLog.log(c, "W", "Backup",
                    "Restore: writer " + wr + " not ready, kept current");
        }
        // Service gate checks the EFFECTIVE state: backup ON, or backup
        // silent while Service is already ON with now-unready engines.
        boolean effectiveServiceOn = stagedUi.containsKey("dr_service_on")
                ? Boolean.TRUE.equals(stagedUi.get("dr_service_on"))
                : Prefs.serviceOn(c);
        if (effectiveServiceOn && !anyEnginePathReady(c)) {
            // Value kept saved (starts working when permission arrives);
            // monitor is not started by restore without a ready path.
            notes.add("service saved, starts after permission");
            EventLog.log(c, "W", "Backup",
                    "Restore: no detection/writer permission ready, "
                            + "service value kept saved");
        }

        // ---- Apply staged values ----
        List<String> done = new ArrayList<>();
        try {
            if (!stagedUi.isEmpty()) {
                SharedPreferences.Editor e = Prefs.ui(c).edit();
                for (Map.Entry<String, Object> en : stagedUi.entrySet()) {
                    putStaged(e, en.getKey(), en.getValue());
                }
                if (!e.commit()) return partial(c, "appearance commit");
                done.add("appearance/settings");
            }
            if (!stagedRules.isEmpty()) {
                SharedPreferences.Editor e = Prefs.rules(c).edit();
                for (Map.Entry<String, Object> en : stagedRules.entrySet()) {
                    putStaged(e, en.getKey(), en.getValue());
                }
                if (!e.commit()) return partial(c, "rules commit");
                done.add("rule settings");
            }
            if (stagedPerApp != null) {
                SharedPreferences.Editor e = Prefs.user(c).edit().clear();
                for (Map.Entry<String, Integer> en : stagedPerApp.entrySet()) {
                    e.putInt(en.getKey(), en.getValue());
                }
                if (!e.commit()) return partial(c, "per-app commit");
                done.add("per-app (" + stagedPerApp.size() + ")");
            }
            if (stagedCats != null) {
                SharedPreferences.Editor e = Prefs.cat(c).edit().clear();
                for (Map.Entry<String, Integer> en : stagedCats.entrySet()) {
                    e.putInt(en.getKey(), en.getValue());
                }
                if (!e.commit()) return partial(c, "categories commit");
                done.add("categories (" + stagedCats.size() + ")");
            }
            if (stagedManualCats != null) {
                SharedPreferences.Editor e = Categories.manualPrefs(c).edit().clear();
                for (Map.Entry<String, String> en : stagedManualCats.entrySet()) {
                    e.putString(en.getKey(), en.getValue());
                }
                if (!e.commit()) return partial(c, "manual categories commit");
                done.add("manual categories (" + stagedManualCats.size() + ")");
            }
        } catch (Exception e) {
            EventLog.log(c, "E", "Backup", "restore partly failed (exception) "
                    + e.getClass().getSimpleName() + " " + e.getMessage());
            return "Restore partly failed - some settings may have changed";
        }

        // ---- Animation scale (Bug51) ----
        // Only when the BACKUP itself says it was applied and carries
        // the values; never re-apply a stale current-prefs scale.
        boolean animInBackup = Boolean.TRUE.equals(stagedUi.get("dr_anim_applied"))
                && stagedUi.containsKey("dr_anim_w")
                && stagedUi.containsKey("dr_anim_t")
                && stagedUi.containsKey("dr_anim_a");
        if (animInBackup) {
            float w = ((Integer) stagedUi.get("dr_anim_w")) / 100f;
            float t = ((Integer) stagedUi.get("dr_anim_t")) / 100f;
            float an = ((Integer) stagedUi.get("dr_anim_a")) / 100f;
            String cmd = "settings put global window_animation_scale " + w
                    + "; settings put global transition_animation_scale " + t
                    + "; settings put global animator_duration_scale " + an
                    + "; settings get global window_animation_scale"
                    + "; settings get global transition_animation_scale"
                    + "; settings get global animator_duration_scale";
            ShellResult r = Writers.shell(c, cmd);
            boolean ok = r != null && r.rc == 0
                    && animReadbackOk(r.out, w, t, an);
            if (ok) {
                EventLog.log(c, "I", "Backup",
                        "Backup restore: animation scale applied w=" + w
                                + " t=" + t + " a=" + an + " (readback verified)");
            } else {
                notes.add("animation scale not applied");
                EventLog.log(c, "W", "Backup",
                        "Backup restore: animation scale saved, NOT applied ("
                                + (r == null
                                        ? "no shell writer ready: connect Wireless or authorize Shizuku"
                                        : "rc=" + r.rc + " readback mismatch")
                                + ")");
            }
        }

        SharedPreferences ui = Prefs.ui(c);
        try {
            Intent i = new Intent();
            i.setClassName(c, "com.rrs.dravion.services.DravionRateOverlayService");
            if (Prefs.boolSafe(c, "dr_show_refresh_rate", false)
                    && Settings.canDrawOverlays(c)) {
                // Restart so restored overlay/battery values apply now.
                c.stopService(i);
                c.startService(i);
            } else {
                // Restored OFF (or permission gone): stop a running
                // overlay now, never leave it spending battery
                // against the restored setting.
                c.stopService(i);
            }
        } catch (Exception e) {
            EventLog.log(c, "W", "Backup", "overlay restart failed " + e.getMessage());
        }
        // Restored Service ON/OFF applies live (Chowkidar B2):
        // OFF restores Auto and stops the monitor now (forced keys
        // must not stay), ON starts the monitor when an engine
        // path is ready. Engine.refresh alone did neither.
        if (!Prefs.serviceOn(c)) {
            Engine.serviceOff(c);
            Engine.stopMonitor(c);
        } else if (anyEnginePathReady(c)) {
            Engine.startMonitor(c);
        }
        // Restored battery switches take effect now, not next tick:
        // monitor interval, wireless keepalive thread.
        try {
            com.rrs.dravion.services.ForegroundDetectorService.pokePoll();
        } catch (Exception ignored) {}
        try { DravionWireless.refreshKeepAlive(c); } catch (Exception ignored) {}
        Engine.refresh(c);
        StringBuilder msg = new StringBuilder("Backup restored");
        if (skipped > 0) msg.append(" (").append(skipped).append(" invalid skipped)");
        if (!notes.isEmpty()) msg.append(" · ").append(String.join(", ", notes));
        EventLog.log(c, "I", "Backup",
                "Backup restored: " + String.join(", ", done)
                        + (skipped > 0 ? ", skipped=" + skipped : "")
                        + (notes.isEmpty() ? "" : ", notes=" + notes));
        return msg.toString();
    }

    private static boolean detectionReady(Context c, String which) {
        return "usage".equals(which) ? Engine.hasUsageAccess(c)
                : SelfCheck.accessibilityEnabled(c) || SelfCheck.accessibilityBound();
    }

    private static boolean writerReady(Context c, String which) {
        switch (which) {
            case "wireless": return DravionWireless.isConnected()
                    || DravionWireless.isPaired(c);
            case "shizuku": return ShizukuShell.ready(c);
            default: return RateWriter.canWrite(c);
        }
    }

    /** At least one detection path and one writer path usable. */
    private static boolean anyEnginePathReady(Context c) {
        boolean detection = SelfCheck.accessibilityEnabled(c)
                || SelfCheck.accessibilityBound()
                || Engine.hasUsageAccess(c);
        boolean writer = RateWriter.canWrite(c)
                || DravionWireless.isConnected()
                || ShizukuShell.ready(c);
        return detection && writer;
    }

    private static boolean animReadbackOk(String out, float w, float t, float an) {
        if (out == null) return false;
        String[] lines = out.trim().split("\n");
        if (lines.length < 3) return false;
        try {
            float rw = Float.parseFloat(lines[lines.length - 3].trim());
            float rt = Float.parseFloat(lines[lines.length - 2].trim());
            float ra = Float.parseFloat(lines[lines.length - 1].trim());
            return Math.abs(rw - w) < 0.005f
                    && Math.abs(rt - t) < 0.005f
                    && Math.abs(ra - an) < 0.005f;
        } catch (Exception e) { return false; }
    }

    /**
     * Stage rate entries. Returns null when the section has entries
     * but none are valid (reject whole restore, Bug7/56); bounded
     * keys/count (Bug54).
     */
    private static Map<String, Integer> stageRates(JSONObject obj, boolean categories) {
        Map<String, Integer> out = new LinkedHashMap<>();
        Iterator<String> keys = obj.keys();
        int seen = 0;
        while (keys.hasNext()) {
            String k = keys.next();
            seen++;
            if (seen > MAX_RATE_ENTRIES) return null;
            if (k == null || k.isEmpty() || k.length() > 255) continue;
            if (categories) {
                if (!Prefs.CATEGORIES.contains(k)) continue;
            } else if (!k.matches("[A-Za-z0-9_.]+")) {
                continue;
            }
            Object v = obj.opt(k);
            if (!(v instanceof Number)) continue;
            int hz = ((Number) v).intValue();
            // Non-60/90/120 restored rates snap to nearest valid so
            // the sheet/filter shows a selected option.
            if (hz >= 1) out.put(k, nearestValidHz(hz));
        }
        return out.isEmpty() ? null : out;
    }

    /** 0.12.1: one shared normalize (Prefs); 0/odd snaps to 60 here
     *  because schedule/power rules must always land on a real rate. */
    static int nearestValidHz(int hz) {
        int n = Prefs.nearestValidHz(hz);
        return n == 0 ? 60 : n;
    }

    /** Stage manual category choices; null = section present but no
     *  valid entry (reject whole restore, same rule as rates). */
    private static Map<String, String> stageManualCategories(JSONObject obj) {
        Map<String, String> out = new LinkedHashMap<>();
        Iterator<String> keys = obj.keys();
        int seen = 0;
        while (keys.hasNext()) {
            String k = keys.next();
            seen++;
            if (seen > MAX_RATE_ENTRIES) return null;
            if (k == null || k.isEmpty() || k.length() > 255) continue;
            if (!k.matches("[A-Za-z0-9_.]+")) continue;
            Object v = obj.opt(k);
            if (v instanceof String && Categories.CATEGORIES.contains(v)) {
                out.put(k, (String) v);
            }
        }
        return out.isEmpty() ? null : out;
    }

    private static void putStaged(SharedPreferences.Editor e, String key, Object v) {
        if (v instanceof Boolean) e.putBoolean(key, (Boolean) v);
        else if (v instanceof Integer) e.putInt(key, (Integer) v);
        else if (v instanceof String) e.putString(key, (String) v);
    }

    private static String partial(Context c, String why) {
        EventLog.log(c, "E", "Backup", "restore partly failed (" + why + ")");
        return "Restore partly failed - some settings may have changed";
    }

    /** Validate one value; returns the staged value or null if invalid. */
    private static Object validateValue(String key, Object value) {
        try {
            if (BOOL_KEYS.contains(key)) {
                return value instanceof Boolean ? value : null;
            }
            if (INT_KEYS.contains(key)) {
                if (!(value instanceof Number)) return null;
                int v = ((Number) value).intValue();
                switch (key) {
                    case "dr_anim_mode":
                        return v >= 0 && v <= 1 ? v : null;
                    case "dr_anim_w":
                    case "dr_anim_t":
                    case "dr_anim_a":
                        return v >= 0 && v <= 200 ? v : null;
                    case "dr_overlay_opacity":
                        return Math.max(30, Math.min(100, v));
                    case "dr_overlay_text_sp":
                        return v >= 8 && v <= 32 ? v : null;
                    case "dr_overlay_hue":
                        return v >= 0 && v <= 360 ? v : null;
                    case "dr_overlay_x":
                    case "dr_overlay_y":
                        // Bug31: clamp restored position into range;
                        // the overlay service clamps to the real
                        // display again at runtime.
                        return Math.max(0, Math.min(v, 10_000));
                    case "dr_haptic_strength":
                        return v >= 0 && v <= 100 ? v : null;
                    case "dr_app_extra_filter":
                    case "dr_app_sort_filter":
                        return v >= 0 && v <= 64 ? v : null;
                    case "sched_start":
                    case "sched_end":
                        return v >= 0 && v <= 1439 ? v : null;
                    case "sched_hz":
                    case "power_hz":
                        // Only 60/90/120 exist; restored 0/240 etc. snap
                        // to nearest valid, never reach the writer raw.
                        return nearestValidHz(v);
                    case "power_thresh":
                        return v >= 0 && v <= 100 ? v : null;
                    default:
                        return v; // dr_accent_custom (colour int)
                }
            }
            if (!(value instanceof String)) return null;
            String s = (String) value;
            int maxLen = "dr_recent_colors".equals(key) ? 4096 : MAX_STRING_LEN;
            if (s.length() > maxLen) return null;
            Set<String> valid = VALID.get(key);
            if (valid != null && !valid.contains(s)) return null;
            if ("batteryLevel".equals(key)) {
                try {
                    int lvl = Integer.parseInt(s);
                    if (lvl < 1 || lvl > 100) return null;
                } catch (NumberFormatException nfe) {
                    return null;
                }
            }
            return s;
        } catch (Exception ex) {
            return null;
        }
    }
}
