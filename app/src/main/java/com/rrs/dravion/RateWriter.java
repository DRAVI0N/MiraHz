package com.rrs.dravion;

import android.content.ContentResolver;
import android.content.Context;
import android.os.Build;
import android.provider.Settings;

import com.rrs.dravion.ui.DisplayCheck;

import java.util.Locale;

/**
 * Refresh-rate keys + direct Modify write.
 *
 * Bug29: readback verifies peak + min + user (+ oneplus on FORCED,
 * + brand key on SAMSUNG/VIVO), not peak alone, and the stored value
 * follows the brand method: OPPO/OnePlus/Realme (FORCED, phone-proven
 * on the user's OPPO) store peak/min=1 for 120Hz+ and delete
 * user_refresh_rate; Samsung/Vivo/Xiaomi/AOSP store the real Hz in
 * peak/min (peak=1 there would cap the panel at 1Hz).
 *
 * 0.12.0 all-phones: Xiaomi/Redmi/POCO (HyperOS/MIUI) get their own
 * XIAOMI method (real Hz in peak/min/user + best-effort
 * miui_refresh_rate, never verified, deleted on Auto); the FORCED
 * peak=1 sentinel is only used at/above the real panel max, so a
 * 144Hz pick on a 165Hz ColorOS panel writes 144, not panel-max;
 * non-FORCED methods delete a leftover oneplus key instead of
 * writing it on Pixel/Xiaomi/Samsung phones.
 *
 * Fix round 2: EVERY apply (Modify + shell, hz>0 and Auto) deletes
 * every brand/extra key except the current method's own brand +
 * extra keys. Before, the oneplus delete sat in an else branch that
 * only ran when brandKey==null (AOSP/XIAOMI), so SAMSUNG/VIVO kept a
 * leftover oneplus key, and miui_refresh_rate survived a
 * XIAOMI -> AOSP/Samsung method switch.
 */
public final class RateWriter {
    private RateWriter() {}

    public static boolean canWrite(Context c) {
        try { return Settings.System.canWrite(c); }
        catch (Exception e) { return false; }
    }

    public static String method(Context c) {
        String m = Prefs.stringSafe(Prefs.ui(c), "overrideRefreshMode", "AUTO");
        if (m == null) m = "AUTO";
        if (!"AUTO".equals(m)) {
            // Only known methods; a corrupt/old value must not pick a
            // random key set.
            if ("AOSP".equals(m) || "FORCED".equals(m)
                    || "SAMSUNG".equals(m) || "VIVO".equals(m)
                    || "XIAOMI".equals(m)) return m;
        }
        return autoMethod();
    }

    /** Brand auto-detection (0.12.0: Xiaomi family + oplus maker). */
    public static String autoMethod() {
        String b = (Build.MANUFACTURER + " " + Build.BRAND)
                .toLowerCase(Locale.US);
        if (b.contains("samsung")) return "SAMSUNG";
        if (b.contains("vivo") || b.contains("iqoo")) return "VIVO";
        if (b.contains("oneplus") || b.contains("oppo")
                || b.contains("realme") || b.contains("oplus")) return "FORCED";
        if (b.contains("xiaomi") || b.contains("redmi")
                || b.contains("poco")) return "XIAOMI";
        // Pixel/AOSP, Motorola, Nothing, Sony, Asus, Honor/Huawei,
        // Infinix/Tecno and everything else: standard peak/min/user.
        return "AOSP";
    }

    /** FORCED sentinel only at/above the real panel max (0.12.0). */
    private static boolean forcedSentinel(String method, int hz, int panelMax) {
        return "FORCED".equals(method) && hz >= 120 && hz >= panelMax;
    }

    /** Value stored in peak/min for this method. */
    private static int peakValue(String method, int hz, int panelMax) {
        return forcedSentinel(method, hz, panelMax) ? 1 : hz;
    }

    /** user_refresh_rate value, or -1 when the key must be deleted. */
    private static int userValue(String method, int hz, int panelMax) {
        if (hz <= 0) return -1;
        return forcedSentinel(method, hz, panelMax) ? -1 : hz;
    }

    /**
     * Best-effort extra key (written, never verified, deleted on
     * Auto): some HyperOS/MIUI builds also read miui_refresh_rate.
     * An unused settings key is harmless; requiring its readback
     * would fail the whole apply on builds that ignore it.
     */
    private static String extraKey(String method) {
        return "XIAOMI".equals(method) ? "miui_refresh_rate" : null;
    }

    /** Brand extra key for the method, or null. */
    private static String brandKey(String method) {
        switch (method) {
            case "FORCED": return "oneplus_screen_refresh_rate";
            case "SAMSUNG": return "refresh_rate_mode";
            case "VIVO": return "vivo_screen_refresh_rate";
            default: return null;
        }
    }

    /** Brand extra value: Samsung mode 1=high/adaptive-capable, 0=standard. */
    private static int brandValue(String method, int hz) {
        if ("SAMSUNG".equals(method)) return hz > 60 ? 1 : 0;
        return hz;
    }

    /** Every brand/extra key any method may write. */
    private static final String[] ALL_BRAND_KEYS = {
            "oneplus_screen_refresh_rate", "refresh_rate_mode",
            "vivo_screen_refresh_rate", "miui_refresh_rate"};

    /**
     * Keys to delete on apply: all brand/extra keys except the
     * current method's own brand key and extra key (never delete a
     * key this apply is about to write). Auto (hz<=0) deletes all.
     */
    private static java.util.List<String> staleKeys(String method) {
        java.util.List<String> out = new java.util.ArrayList<>();
        for (String k : ALL_BRAND_KEYS) {
            if (k.equals(brandKey(method))) continue;
            if (k.equals(extraKey(method))) continue;
            out.add(k);
        }
        return out;
    }

    private static boolean valueMatches(String stored, int expected) {
        if (expected < 0) return stored == null || "null".equals(stored);
        if (stored == null || "null".equals(stored)) return false;
        try {
            // The system may rewrite "120" as "120.0".
            return Math.abs(Float.parseFloat(stored.trim()) - expected) < 0.01f;
        } catch (Exception e) { return false; }
    }

    /** Direct Modify write. targetSdk 22 = phone-proven. hz<=0 Auto (delete keys). */
    public static boolean applyDirect(Context c, int hz) {
        if (!canWrite(c)) {
            EventLog.logThrottled(c, "W", "Writer",
                    "Modify system settings permission missing",
                    "modify-noperm", 60_000L);
            return false;
        }
        try {
            ContentResolver r = c.getContentResolver();
            String m = method(c);
            String brand = brandKey(m);
            int panelMax = DisplayCheck.panelMaxHz(c);
            if (hz <= 0) {
                Settings.System.putString(r, "peak_refresh_rate", null);
                Settings.System.putString(r, "min_refresh_rate", null);
                Settings.System.putString(r, "user_refresh_rate", null);
                // Clear every known brand/extra key on Auto,
                // whichever method wrote it (method may have changed).
                for (String k : ALL_BRAND_KEYS) {
                    try { Settings.System.putString(r, k, null); }
                    catch (Exception ignored) {}
                }
            } else {
                // Fix round 2: delete every other method's brand/
                // extra key first (SAMSUNG/VIVO leftover oneplus,
                // miui after a XIAOMI switch, ...). Own keys excluded.
                for (String k : staleKeys(m)) {
                    try { Settings.System.putString(r, k, null); }
                    catch (Exception ignored) {}
                }
                int v = peakValue(m, hz, panelMax);
                Settings.System.putInt(r, "peak_refresh_rate", v);
                Settings.System.putInt(r, "min_refresh_rate", v);
                int user = userValue(m, hz, panelMax);
                if (user < 0) Settings.System.putString(r, "user_refresh_rate", null);
                else Settings.System.putInt(r, "user_refresh_rate", user);
                if (brand != null) {
                    try { Settings.System.putInt(r, brand, brandValue(m, hz)); }
                    catch (Exception ignored) {}
                }
                String extra = extraKey(m);
                if (extra != null) {
                    try { Settings.System.putInt(r, extra, hz); }
                    catch (Exception ignored) {}
                }
            }
            // Bug29: verify every key we wrote, not just peak. The brand
            // key is verified where the method has one; oneplus is also
            // verified on Auto (it must be gone or it keeps forcing).
            String peak = Settings.System.getString(r, "peak_refresh_rate");
            String min = Settings.System.getString(r, "min_refresh_rate");
            String user = Settings.System.getString(r, "user_refresh_rate");
            boolean ok = hz <= 0
                    ? peak == null && min == null && user == null
                    : valueMatches(peak, peakValue(m, hz, panelMax))
                            && valueMatches(min, peakValue(m, hz, panelMax))
                            && valueMatches(user, userValue(m, hz, panelMax));
            String brandStored = null;
            if (brand != null) {
                brandStored = Settings.System.getString(r, brand);
                if (hz <= 0) {
                    // Auto: brand key deleted above (oneplus always).
                    if (brandStored != null) ok = false;
                } else if (!valueMatches(brandStored, brandValue(m, hz))) {
                    ok = false;
                }
            }
            String line = "Modify " + (ok ? "applied " : "readback FAILED ")
                    + (hz <= 0 ? "Auto" : hz + "Hz") + " method=" + m
                    + " peak=" + peak + " min=" + min + " user=" + user
                    + (brand != null ? " " + brand + "=" + brandStored : "");
            if (ok) {
                EventLog.logThrottled(c, "I", "Writer", line,
                        "modify-ok:" + line, 60_000L);
            } else {
                // 0.11.7: throttled (usage poll retries must not spam).
                EventLog.logThrottled(c, "W", "Writer", line,
                        "modify-fail:" + line, 60_000L);
            }
            return ok;
        } catch (Exception e) {
            EventLog.logThrottled(c, "E", "Writer",
                    "Modify failed " + e.getClass().getSimpleName() + " " + e.getMessage(),
                    "modify-ex:" + e.getClass().getSimpleName(), 60_000L);
            return false;
        }
    }

    /**
     * 0.12.3 watchdog readback: true when the stored keys still
     * hold exactly the values for hz (Auto = keys deleted). The
     * monitor uses this to notice Game Space / system / another
     * app changing the keys behind MiraHz's back and re-apply.
     */
    public static boolean matchesDesired(Context c, int hz) {
        try {
            ContentResolver r = c.getContentResolver();
            String m = method(c);
            String brand = brandKey(m);
            int panelMax = DisplayCheck.panelMaxHz(c);
            String peak = Settings.System.getString(r, "peak_refresh_rate");
            String min = Settings.System.getString(r, "min_refresh_rate");
            String user = Settings.System.getString(r, "user_refresh_rate");
            boolean ok = hz <= 0
                    ? peak == null && min == null && user == null
                    : valueMatches(peak, peakValue(m, hz, panelMax))
                            && valueMatches(min, peakValue(m, hz, panelMax))
                            && valueMatches(user, userValue(m, hz, panelMax));
            if (ok && brand != null) {
                String brandStored = Settings.System.getString(r, brand);
                ok = hz <= 0 ? brandStored == null
                        : valueMatches(brandStored, brandValue(m, hz));
            }
            return ok;
        } catch (Exception e) {
            return true; // fail open: never fight on a read error
        }
    }

    /** Raw stored keys for Diagnostics (desired vs actual proof). */
    public static String keysSummary(Context c) {
        try {
            ContentResolver r = c.getContentResolver();
            String brand = brandKey(method(c));
            return "peak=" + Settings.System.getString(r, "peak_refresh_rate")
                    + " min=" + Settings.System.getString(r, "min_refresh_rate")
                    + " user=" + Settings.System.getString(r, "user_refresh_rate")
                    + (brand != null
                            ? " " + brand + "="
                                    + Settings.System.getString(r, brand)
                            : "");
        } catch (Exception e) { return "unavailable"; }
    }

    /**
     * Shell write + readback in one command (Bug1): the last four
     * output lines are peak/min/user/brand readbacks, verified by
     * {@link #verifyShellReadback}. rc alone is never trusted.
     */
    public static String shellCmd(Context c, int hz) {
        String m = method(c);
        String brand = brandKey(m);
        int panelMax = DisplayCheck.panelMaxHz(c);
        StringBuilder sb = new StringBuilder();
        if (hz <= 0) {
            sb.append("settings delete system peak_refresh_rate")
                    .append("; settings delete system min_refresh_rate")
                    .append("; settings delete system user_refresh_rate");
            for (String k : ALL_BRAND_KEYS) {
                sb.append("; settings delete system ").append(k);
            }
        } else {
            // Fix round 2: same stale-key sweep as Modify.
            for (String k : staleKeys(m)) {
                sb.append("settings delete system ").append(k).append("; ");
            }
            int v = peakValue(m, hz, panelMax);
            sb.append("settings put system peak_refresh_rate ").append(v)
                    .append("; settings put system min_refresh_rate ").append(v)
                    .append("; ");
            int user = userValue(m, hz, panelMax);
            if (user < 0) sb.append("settings delete system user_refresh_rate");
            else sb.append("settings put system user_refresh_rate ").append(user);
            if (brand != null) {
                sb.append("; settings put system ").append(brand)
                        .append(' ').append(brandValue(m, hz));
            }
            String extra = extraKey(m);
            if (extra != null) {
                sb.append("; settings put system ").append(extra)
                        .append(' ').append(hz);
            }
        }
        sb.append("; settings get system peak_refresh_rate")
                .append("; settings get system min_refresh_rate")
                .append("; settings get system user_refresh_rate")
                .append("; settings get system ")
                .append(brand != null ? brand : "peak_refresh_rate");
        return sb.toString();
    }

    /**
     * Bug1/29: true only when the shell readback lines prove peak, min,
     * user (and the brand key, when the method has one) hold the values
     * for hz. Missing/garbled readback = failure, never success.
     */
    public static boolean verifyShellReadback(Context c, int hz, String out) {
        if (out == null) return false;
        String[] lines = out.trim().split("\n");
        if (lines.length < 4) return false;
        String peak = lines[lines.length - 4].trim();
        String min = lines[lines.length - 3].trim();
        String user = lines[lines.length - 2].trim();
        String brandStored = lines[lines.length - 1].trim();
        String m = method(c);
        int panelMax = DisplayCheck.panelMaxHz(c);
        boolean hasBrand = brandKey(m) != null;
        if (hz <= 0) {
            // 4th line is the brand key, or peak again when the
            // method has no brand key (0.12.0 shell shape).
            return "null".equals(peak) && "null".equals(min) && "null".equals(user)
                    && "null".equals(brandStored);
        }
        return valueMatches(peak, peakValue(m, hz, panelMax))
                && valueMatches(min, peakValue(m, hz, panelMax))
                && valueMatches(user, userValue(m, hz, panelMax))
                && (!hasBrand || valueMatches(brandStored, brandValue(m, hz)));
    }
}
