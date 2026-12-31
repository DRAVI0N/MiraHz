package com.rrs.dravion.ui;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import com.rrs.dravion.Prefs;
import com.rrs.dravion.WindowRate;
import com.rrs.dravion.R;

import java.util.Locale;

/**
 * Port of Kotlin UiKit.kt without appcompat/material-views (CONTRACT):
 * pill toast (waveform pill custom View), theme/accent/palette, jelly
 * switches, Option-4 inside-circle slider, vibration. Bottom sheet is a
 * platform Dialog anchored to the bottom instead of Material BottomSheet.
 *
 * palette(c) order (CONTRACT): {bg, card, cardInner, sage, text, muted,
 * primary, onPrimary, outline, dock, sheet}. Values are the exact Kotlin
 * ThemeOverlay Light/Dark + Accent/AccentDark + Amoled table merged in the
 * same order UiKit.applyTheme applied them (base, accent, amoled last).
 */
public final class UiKit {
    private UiKit() {}

    public static final int ACCENT_LIME = 0xFFABFF19;
    public static final int ACCENT_BLUE = 0xFF0042FF;

    /** MiraSoft Rounded, the only app font. Null = system fallback. */
    public static Typeface miraTypeface(Context c, boolean bold) {
        try {
            return c.getResources().getFont(
                    bold ? R.font.mirasoft_bold : R.font.mirasoft_regular);
        } catch (Exception e) { return null; }
    }

    public static int dp(Context c, float v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }
    public static float dpF(Context c, float v) {
        return v * c.getResources().getDisplayMetrics().density;
    }

    public static int attr(Context c, int attrRes) { return attr(c, attrRes, Color.MAGENTA); }
    public static int attr(Context c, int attrRes, int fallback) {
        TypedValue tv = new TypedValue();
        if (c.getTheme().resolveAttribute(attrRes, tv, true)) {
            if (tv.resourceId != 0) {
                try { return c.getColor(tv.resourceId); } catch (Exception e) { return tv.data; }
            }
            return tv.data;
        }
        return fallback;
    }

    public static int withAlpha(int color, int alpha) {
        return Color.argb(Math.max(0, Math.min(255, alpha)),
                Color.red(color), Color.green(color), Color.blue(color));
    }

    public static int blend(int a, int b, float f) {
        return CustomViews.ColorSliderView.blend(a, b, f);
    }

    public static int onColor(int bg) {
        double lum = (0.299 * Color.red(bg) + 0.587 * Color.green(bg)
                + 0.114 * Color.blue(bg)) / 255.0;
        return lum > 0.62 ? Color.rgb(0x17, 0x1C, 0x11) : Color.WHITE;
    }

    public static GradientDrawable rounded(int color, float radiusDp, Context c) {
        return rounded(color, radiusDp, c, null, 1f);
    }
    public static GradientDrawable rounded(int color, float radiusDp, Context c,
                                           Integer strokeColor, float strokeDp) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.RECTANGLE);
        d.setCornerRadius(dpF(c, radiusDp));
        d.setColor(color);
        if (strokeColor != null) d.setStroke(dp(c, strokeDp), strokeColor);
        return d;
    }

    // ---- Theme / accent ----------------------------------------------------

    /** First-open defaults: Light, accent #ABFF19, Dynamic off, effects on, vibration off. */
    public static void ensureDefaults(Context c) {
        SharedPreferences p = Prefs.ui(c);
        SharedPreferences.Editor e = p.edit();
        boolean dirty = false;
        if (!p.contains("dr_theme")) { e.putString("dr_theme", "light"); dirty = true; }
        if (!p.contains("dr_accent")) { e.putString("dr_accent", "lime"); dirty = true; }
        if (!p.contains("dr_dynamic")) { e.putBoolean("dr_dynamic", false); dirty = true; }
        if (!p.contains("dr_amoled")) { e.putBoolean("dr_amoled", false); dirty = true; }
        if (!p.contains("dr_motion_fx")) { e.putBoolean("dr_motion_fx", true); dirty = true; }
        if (!p.contains("dr_ripple_fx")) { e.putBoolean("dr_ripple_fx", true); dirty = true; }
        if (!p.contains("dr_haptic_fx")) { e.putBoolean("dr_haptic_fx", false); dirty = true; }
        if (!p.contains("dr_service_on")) { e.putBoolean("dr_service_on", true); dirty = true; }
        if (!p.contains("dr_boot_autostart")) { e.putBoolean("dr_boot_autostart", true); dirty = true; }
        if (!p.contains("dr_grid_density")) { e.putString("dr_grid_density", "default"); dirty = true; }
        if (dirty) e.apply();
    }

    public static String themeMode(Context c) {
        String v = Prefs.stringSafe(Prefs.ui(c), "dr_theme", null);
        if (v == null) v = Prefs.stringSafe(Prefs.ui(c), "appearance_mode", "light");
        return (v != null ? v : "light").toLowerCase(Locale.US);
    }

    /** AMOLED is a dark-mode variant only: the saved switch may stay on,
     *  but it never forces a Light theme dark. It applies again as soon
     *  as the base theme is Dark (or System with the phone in night). */
    public static boolean isAmoled(Context c) {
        return Prefs.boolSafe(c, "dr_amoled", false) && isBaseDark(c);
    }

    private static boolean isBaseDark(Context c) {
        switch (themeMode(c)) {
            case "dark":
            case "amoled":
                return true;
            case "light":
                return false;
            default:
                return (c.getResources().getConfiguration().uiMode
                        & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        }
    }
    public static boolean isDynamic(Context c) {
        return Prefs.boolSafe(c, "dr_dynamic", false);
    }

    public static boolean isDark(Context c) {
        return isBaseDark(c);
    }

    public static String accentName(Context c) {
        String v = Prefs.stringSafe(Prefs.ui(c), "dr_accent", "lime");
        return (v != null ? v : "lime").toLowerCase(Locale.US);
    }

    /** Raw accent colour (quick-picks stay exactly #ABFF19 / #0042FF). */
    public static int accent(Context c) {
        if (isDynamic(c) && Build.VERSION.SDK_INT >= 31) {
            try { return c.getColor(android.R.color.system_accent1_500); }
            catch (Exception ignored) {}
        }
        String name = accentName(c);
        if (name.startsWith("#")) {
            try { return Color.parseColor(name); } catch (Exception ignored) {}
        }
        switch (name) {
            case "blue": return ACCENT_BLUE;
            case "teal": return 0xFF009688;
            case "purple": return 0xFF7C4DFF;
            case "pink": return 0xFFFF4081;
            case "orange": return 0xFFFF6D00;
            case "custom": return Prefs.intSafe(Prefs.ui(c), "dr_accent_custom", ACCENT_LIME);
            default: return ACCENT_LIME;
        }
    }

    /** Accent adjusted so text/icons on the current background stay readable. */
    public static int accentReadable(Context c) {
        int a = accent(c);
        boolean dark = isDark(c);
        double lum = (0.299 * Color.red(a) + 0.587 * Color.green(a)
                + 0.114 * Color.blue(a)) / 255.0;
        if (!dark && lum > 0.55) return blend(a, Color.rgb(0x2E, 0x40, 0x10), 0.55f);
        if (dark && lum < 0.25) return blend(a, Color.WHITE, 0.45f);
        return a;
    }

    public static String themeSig(Context c) {
        return themeMode(c) + "|" + isAmoled(c) + "|" + accentName(c) + "|"
                + Prefs.intSafe(Prefs.ui(c), "dr_accent_custom", 0) + "|" + isDynamic(c);
    }

    // Exact Kotlin overlay table, merged base+accent. Light cardInner is a
    // tinted olive/cream family tone (0.12.6), never plain white: inner
    // cards sit one step lighter than the section card, same family.
    // {bg, card, cardInner, sage, text, muted, primary, onPrimary, outline, dock, sheet}
    private static final int[][] PALETTE_LIGHT = {
            // lime
            {0xFFF3F5EC, 0xFFE7EDDB, 0xFFEFF3E1, 0xFFDDE8CE, 0xFF171C11, 0xFF5F6656,
             0xFF4F6430, 0xFFFFFFFF, 0xFFC4CCB6, 0xFFE9EBE0, 0xFFE7EDDB},
            // blue
            {0xFFF1F6FB, 0xFFE1EBF7, 0xFFE9F1FA, 0xFFD6E4F5, 0xFF17272B, 0xFF496676,
             0xFF1565C0, 0xFFFFFFFF, 0xFFADC9E9, 0xFFE8F0F9, 0xFFE1EBF7},
            // teal
            {0xFFF0F7F6, 0xFFDEEEEC, 0xFFE7F3F1, 0xFFCCE8E2, 0xFF142A1E, 0xFF426C5C,
             0xFF00796B, 0xFFFFFFFF, 0xFFA6D0CB, 0xFFE6F2F0, 0xFFDEEEEC},
            // purple
            {0xFFF6F3FB, 0xFFEBE5F6, 0xFFF2EDF9, 0xFFE3D9F6, 0xFF23202A, 0xFF615973,
             0xFF673AB7, 0xFFFFFFFF, 0xFFCABAE6, 0xFFF0EBF8, 0xFFEBE5F6},
            // pink
            {0xFFFBF1F5, 0xFFF7E1EA, 0xFFFAEDF2, 0xFFF8D7E3, 0xFF311B1C, 0xFF7D4F58,
             0xFFC2185B, 0xFFFFFFFF, 0xFFEAAEC6, 0xFFF9E8EF, 0xFFF7E1EA},
            // orange
            {0xFFFEF5F0, 0xFFFCE8DE, 0xFFFDF0E6, 0xFFFBE3D3, 0xFF36240E, 0xFF88603C,
             0xFFE65100, 0xFFFFFFFF, 0xFFF6C2A6, 0xFFFCEEE6, 0xFFFCE8DE},
    };
    private static final int[][] PALETTE_DARK = {
            // lime
            {0xFF10130D, 0xFF232A1D, 0xFF2E3826, 0xFF33451F, 0xFFE9EFE0, 0xFFBCC7AD,
             0xFFB9D693, 0xFF1B2815, 0xFF6B7A5C, 0xFF1E2519, 0xFF232A1D},
            // blue
            {0xFF10130D, 0xFF243033, 0xFF2F3F46, 0xFF1D3A56, 0xFFC5E0EA, 0xFFAFC8C4,
             0xFF90CAF9, 0xFF0B2138, 0xFF4A6577, 0xFF1E2727, 0xFF243033},
            // teal
            {0xFF10130D, 0xFF22302A, 0xFF2B3F39, 0xFF17403A, 0xFFBFE1D5, 0xFFAAC8B4,
             0xFF80CBC4, 0xFF06231F, 0xFF42665F, 0xFF1C2721, 0xFF22302A},
            // purple
            {0xFF10130D, 0xFF2A292E, 0xFF37343E, 0xFF372A52, 0xFFD3CEDE, 0xFFB9BABB,
             0xFFB39DDB, 0xFF241047, 0xFF59516A, 0xFF222224, 0xFF2A292E},
            // pink
            {0xFF10130D, 0xFF342727, 0xFF473134, 0xFF52243A, 0xFFEDC9CD, 0xFFCDB6AE,
             0xFFF48FB1, 0xFF3D0A1E, 0xFF774B57, 0xFF29211F, 0xFF342727},
            // orange
            {0xFF10130D, 0xFF362D17, 0xFF493A1C, 0xFF54341A, 0xFFF2D9A5, 0xFFD0C290,
             0xFFFFB74D, 0xFF3A2000, 0xFF7C5D2A, 0xFF2A2514, 0xFF362D17},
    };
    // drLime pale per accent (light); dark pale = primary, as in DravionWriterChoice.
    private static final int[] PALE_LIGHT =
            {0xFFC6E89B, 0xFFBBDEFB, 0xFFB2DFDB, 0xFFD1C4E9, 0xFFF8BBD0, 0xFFFFCCBC};

    private static int accentIndex(String name) {
        switch (name) {
            case "blue": return 1;
            case "teal": return 2;
            case "purple": return 3;
            case "pink": return 4;
            case "orange": return 5;
            default: return 0; // lime, custom, #hex, unknown
        }
    }

    /**
     * CONTRACT palette: {bg, card, cardInner, sage, text, muted, primary,
     * onPrimary, outline, dock, sheet}. Custom/#hex primary+sage follow
     * DravionWriterChoice (custom colour, blended sage); Dynamic uses the
     * system accent; AMOLED overrides surfaces last, primary stays accent.
     */
    public static int[] palette(Context c) {
        boolean dark = isDark(c);
        String name = accentName(c);
        int[] p = (dark ? PALETTE_DARK : PALETTE_LIGHT)[accentIndex(name)].clone();
        if (isDynamic(c) && Build.VERSION.SDK_INT >= 31) {
            try {
                p[6] = c.getColor(android.R.color.system_accent1_500);
                p[3] = c.getColor(dark ? android.R.color.system_accent1_800
                        : android.R.color.system_accent1_100);
                p[7] = onColor(p[6]);
            } catch (Exception ignored) {}
        } else if ("custom".equals(name) || name.startsWith("#")) {
            int custom = accent(c);
            p[6] = custom;
            p[3] = blendRatio(custom, dark ? 0xFF171C11 : 0xFFFFFFFF, dark ? 0.35f : 0.22f);
            double lum = (0.299 * Color.red(custom) + 0.587 * Color.green(custom)
                    + 0.114 * Color.blue(custom)) / 255.0;
            p[7] = lum > 0.6 ? 0xFF171C11 : 0xFFFFFFFF;
        }
        if (isAmoled(c)) {
            p[0] = 0xFF000000; // bg
            p[1] = 0xFF0C0C0C; // card
            p[2] = 0xFF171717; // cardInner
            p[3] = 0xFF1E1E1E; // sage
            p[4] = 0xFFEDEDED; // text
            p[5] = 0xFFA6A6A6; // muted
            p[8] = 0xFF4D4D4D; // outline
            p[9] = 0xFF101010; // dock
            p[10] = 0xFF000000; // sheet (AMOLED black)
        }
        return p;
    }

    /** DravionWriterChoice blend: color*ratio + bg*(1-ratio). */
    private static int blendRatio(int color, int bg, float ratio) {
        return Color.rgb(
                clamp255((int) (Color.red(color) * ratio + Color.red(bg) * (1 - ratio))),
                clamp255((int) (Color.green(color) * ratio + Color.green(bg) * (1 - ratio))),
                clamp255((int) (Color.blue(color) * ratio + Color.blue(bg) * (1 - ratio))));
    }
    private static int clamp255(int v) { return Math.max(0, Math.min(255, v)); }

    public static int accentPrimary(Context c) { return palette(c)[6]; }
    public static int accentOnPrimary(Context c) { return palette(c)[7]; }
    public static int accentPale(Context c) {
        boolean dark = isDark(c);
        String name = accentName(c);
        if (isDynamic(c)) return palette(c)[3];
        if ("custom".equals(name) || name.startsWith("#")) return palette(c)[3];
        return dark ? palette(c)[6] : PALE_LIGHT[accentIndex(name)];
    }

    /**
     * Apply theme bars + own-window rate vote (0.12.14). Call after super.onCreate,
     * before setContentView. No appcompat night mode: Compose reads palette(c)
     * and the platform theme only carries font/window defaults.
     */
    public static void applyTheme(Activity a) {
        ensureDefaults(a);
        boolean dark = isDark(a);
        a.setTheme(R.style.Theme_Dravion_NoActionBar);
        // Status / navigation bars follow the page background (exact Kotlin values).
        try {
            // 0.12.2 immersive: transparent bars over the page bg.
            a.getWindow().setDecorFitsSystemWindows(false);
            a.getWindow().setStatusBarColor(Color.TRANSPARENT);
            a.getWindow().setNavigationBarColor(Color.TRANSPARENT);
            a.getWindow().setStatusBarContrastEnforced(false);
            a.getWindow().setNavigationBarContrastEnforced(false);
            @SuppressWarnings("deprecation")
            int flags = a.getWindow().getDecorView().getSystemUiVisibility();
            flags = dark ? flags & ~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
                    : flags | View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
            flags = dark ? flags & ~View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR
                    : flags | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
            @SuppressWarnings("deprecation")
            View decor = a.getWindow().getDecorView();
            decor.setSystemUiVisibility(flags);
        } catch (Exception ignored) {}
        request120(a);
    }

    /** 0.12.14: own-window vote follows the held/own rate, Auto
     *  normally (see WindowRate). Kept as a delegate so no caller
     *  can reintroduce a blanket panel-max vote. */
    public static void request120(Activity a) {
        WindowRate.apply(a);
    }

    // ---- Pill toast ---------------------------------------------------------

    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private static View pillView;
    private static TextView pillText;
    private static CustomViews.WaveMView pillWave;
    private static Runnable pillHide;

    private static Activity activityOf(Context c) {
        Context ctx = c;
        while (ctx instanceof ContextWrapper) {
            if (ctx instanceof Activity) return (Activity) ctx;
            ctx = ((ContextWrapper) ctx).getBaseContext();
        }
        return ctx instanceof Activity ? (Activity) ctx : null;
    }

    /**
     * One pill only: repeated calls update the same pill (small M inside,
     * wave animates slowly once, then stops) instead of stacking toasts.
     */
    public static void pill(Context c, String msg) {
        Runnable run = () -> {
            Activity a = activityOf(c);
            if (a == null || a.isFinishing() || a.isDestroyed()) {
                Toast.makeText(c.getApplicationContext(), msg, Toast.LENGTH_SHORT).show();
                return;
            }
            View decorView = a.getWindow().getDecorView();
            if (!(decorView instanceof ViewGroup)) return;
            ViewGroup decor = (ViewGroup) decorView;
            if (pillHide != null) HANDLER.removeCallbacks(pillHide);
            View existing = pillView;
            if (existing != null && existing.getParent() == decor) {
                int[] pal = palette(a);
                existing.setBackground(rounded(pal[1], 999f, a,
                        withAlpha(accent(a), 160), 1f));
                // Bug49: reused pill must pick up the current accent
                // on the wave too, not keep the first pill's colour.
                if (pillWave != null) {
                    pillWave.setColor(accent(a));
                    // Animations & effects OFF: wave stays fully
                    // drawn, no 900ms animator wakeups.
                    if (Prefs.boolSafe(a, "dr_motion_fx", true)) {
                        pillWave.animateOnce(900L);
                    } else {
                        pillWave.setProgress(1f);
                    }
                }
                if (pillText != null) {
                    pillText.setText(msg);
                    pillText.setTextColor(pal[4]);
                }
                existing.animate().cancel();
                existing.setAlpha(1f);
                existing.setTranslationY(0f);
            } else {
                if (existing != null && existing.getParent() instanceof ViewGroup) {
                    ((ViewGroup) existing.getParent()).removeView(existing);
                }
                int accent = accent(a);
                int[] pal = palette(a);
                LinearLayout row = new LinearLayout(a);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(dp(a, 14f), dp(a, 9f), dp(a, 18f), dp(a, 9f));
                row.setBackground(rounded(pal[1], 999f, a,
                        withAlpha(accent, 160), 1f));
                row.setElevation(dpF(a, 8f));
                row.setClickable(false);
                row.setFocusable(false);
                CustomViews.WaveMView wave = new CustomViews.WaveMView(a);
                wave.setColor(accent);
                wave.setLayoutParams(new LinearLayout.LayoutParams(dp(a, 26f), dp(a, 18f)));
                TextView tv = new TextView(a);
                tv.setText(msg);
                tv.setTextSize(14f);
                tv.setTextColor(pal[4]);
                tv.setTypeface(miraTypeface(a, true));
                tv.setMaxLines(2);
                // Bug49: long messages ellipsize inside the screen
                // instead of stretching the pill off both edges.
                tv.setEllipsize(TextUtils.TruncateAt.END);
                int screenW = a.getResources().getDisplayMetrics().widthPixels;
                tv.setMaxWidth(Math.max(dp(a, 120f), screenW - dp(a, 140f)));
                LinearLayout.LayoutParams tvLp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                tvLp.setMarginStart(dp(a, 8f));
                tv.setLayoutParams(tvLp);
                row.addView(wave);
                row.addView(tv);
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                        Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
                lp.bottomMargin = dp(a, 112f);
                lp.setMarginStart(dp(a, 24f));
                lp.setMarginEnd(dp(a, 24f));
                decor.addView(row, lp);
                pillView = row;
                pillText = tv;
                pillWave = wave;
                row.setAlpha(0f);
                row.setTranslationY(dpF(a, 18f));
                if (Prefs.boolSafe(a, "dr_motion_fx", true)) {
                    row.animate().alpha(1f).translationY(0f).setDuration(240).start();
                    wave.animateOnce(900L);
                } else {
                    row.setAlpha(1f);
                    row.setTranslationY(0f);
                    wave.setProgress(1f);
                }
            }
            Runnable hide = () -> {
                View v = pillView;
                if (v != null) {
                    Runnable remove = () -> {
                        if (v.getParent() instanceof ViewGroup) {
                            ((ViewGroup) v.getParent()).removeView(v);
                        }
                        if (pillView == v) {
                            pillView = null; pillText = null; pillWave = null;
                        }
                    };
                    if (Prefs.boolSafe(a, "dr_motion_fx", true)) {
                        v.animate().alpha(0f).translationY(dpF(a, 14f))
                                .setDuration(220)
                                .withEndAction(remove).start();
                    } else {
                        // Animations OFF: no hide animator either.
                        remove.run();
                    }
                }
            };
            pillHide = hide;
            HANDLER.postDelayed(hide, 1900L);
        };
        if (Looper.myLooper() == Looper.getMainLooper()) run.run();
        else HANDLER.post(run);
    }

    public static void pillRate(Context c, int hz) {
        pill(c, hz <= 0 ? "Auto applied" : hz + "Hz applied");
    }

    // ---- Bottom sheet (platform Dialog; no material-views) ------------------

    public static Dialog bottomSheet(Activity a, View view) {
        Dialog dialog = new Dialog(a);
        dialog.setContentView(view);
        dialog.setCanceledOnTouchOutside(true);
        dialog.setOnCancelListener(d -> vibrate(a));
        Window w = dialog.getWindow();
        if (w != null) {
            w.setBackgroundDrawableResource(android.R.color.transparent);
            w.setDimAmount(0.45f);
            w.setGravity(Gravity.BOTTOM);
            w.setLayout(WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.WRAP_CONTENT);
        }
        // 0.12.14: sheet window votes like the activity window.
        WindowRate.applyToWindow(a, dialog.getWindow());
        dialog.show();
        return dialog;
    }

    // ---- Jelly switches ------------------------------------------------------

    /** Install the one jelly/metaball switch style on every Switch under root. */
    public static void install(View root) {
        if (root instanceof Switch) {
            styleSwitch((Switch) root);
        } else if (root instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) root;
            for (int i = 0; i < g.getChildCount(); i++) install(g.getChildAt(i));
        }
    }

    public static void styleSwitch(Switch sw) {
        if (Boolean.TRUE.equals(sw.getTag(R.id.dr_gooey_tag))) return;
        try { sw.setTag(R.id.dr_gooey_tag, true); } catch (Exception ignored) {}
        Context c = sw.getContext();
        sw.setShowText(false);
        sw.setSwitchMinWidth(dp(c, 58f));
        sw.setThumbTextPadding(dp(c, 6f));
        sw.setTrackDrawable(new JellyTrackDrawable(c));
        sw.setThumbDrawable(new JellyThumbDrawable(c));
        sw.setPadding(Math.max(sw.getPaddingLeft(), dp(c, 2f)), sw.getPaddingTop(),
                Math.max(sw.getPaddingRight(), dp(c, 2f)), sw.getPaddingBottom());
        if (sw.getMinimumHeight() < dp(c, 48f)) sw.setMinimumHeight(dp(c, 48f));
    }

    // ---- Option-4 inside-circle slider ---------------------------------------

    /**
     * Option 4 Inside Circle: big pill track, white circle thumb inside the
     * track's full height, accent fill from the left edge to the thumb centre,
     * light inactive track, thumb fully inside at both ends.
     */
    public static void sliderStyle(SeekBar seek) {
        sliderStyle(seek, accent(seek.getContext()));
    }

    public static void sliderStyle(SeekBar seek, int accentColor) {
        Context c = seek.getContext();
        int trackH = dp(c, 36f);
        seek.setSplitTrack(false);
        seek.setProgressDrawable(new Option4TrackDrawable(c, accentColor, isDark(c)));
        seek.setThumb(new Option4ThumbDrawable(c, trackH));
        seek.setThumbOffset(0);
        seek.setPadding(dp(c, 18f), seek.getPaddingTop(), dp(c, 18f), seek.getPaddingBottom());
        if (seek.getMinimumHeight() < dp(c, 48f)) seek.setMinimumHeight(dp(c, 48f));
        seek.invalidate();
    }

    // ---- Vibration ------------------------------------------------------------
    // One shared haptic helper for the whole UI (0.12.6): every tap goes
    // through vibrate(), slider steps through vibrateTick(). Both respect
    // the Click vibrations switch (dr_haptic_fx, default OFF) and the
    // strength slider; a short debounce stops nested clickables / a row
    // plus its switch from buzzing twice for one tap. Devices without a
    // vibrator are a silent no-op, never a crash.

    private static volatile long lastVibrateMs = 0L;
    private static volatile long lastTickMs = 0L;

    public static void vibrate(Context c) {
        long now = System.currentTimeMillis();
        if (now - lastVibrateMs < 90L) return; // one buzz per tap
        SharedPreferences p = Prefs.ui(c);
        if (!Prefs.boolSafe(c, "dr_haptic_fx", false)) return;
        int strength = Math.max(0, Math.min(100, Prefs.intSafe(p, "dr_haptic_strength", 25)));
        if (strength <= 0) return; // 0% = no vibration
        lastVibrateMs = now;
        vibrateForced(c, strength, 24L);
    }

    /** Lighter tick for slider value steps (0.12.6). */
    public static void vibrateTick(Context c) {
        long now = System.currentTimeMillis();
        if (now - lastTickMs < 40L) return; // steps only, never per pixel
        SharedPreferences p = Prefs.ui(c);
        if (!Prefs.boolSafe(c, "dr_haptic_fx", false)) return;
        int strength = Math.max(0, Math.min(100, Prefs.intSafe(p, "dr_haptic_strength", 25)));
        if (strength <= 0) return;
        lastTickMs = now;
        lastVibrateMs = now; // a tick also covers the tap buzz
        vibrateForced(c, Math.max(1, strength * 3 / 5), 14L);
    }

    public static void vibrateForced(Context c, int strengthPercent, long durationMs) {
        if (strengthPercent <= 0) return;
        try {
            Vibrator vibrator;
            if (Build.VERSION.SDK_INT >= 31) {
                VibratorManager vm = (VibratorManager)
                        c.getSystemService(Context.VIBRATOR_MANAGER_SERVICE);
                vibrator = vm != null ? vm.getDefaultVibrator() : null;
            } else {
                @SuppressWarnings("deprecation")
                Vibrator v = (Vibrator) c.getSystemService(Context.VIBRATOR_SERVICE);
                vibrator = v;
            }
            if (vibrator == null || !vibrator.hasVibrator()) return;
            int amp = Math.max(1, Math.min(255,
                    Math.max(1, Math.min(100, strengthPercent)) * 255 / 100));
            vibrator.vibrate(VibrationEffect.createOneShot(durationMs, amp));
        } catch (Exception ignored) {}
    }

    public static void vibrateForced(Context c) { vibrateForced(c, 25); }

    public static void vibrateForced(Context c, int strengthPercent) {
        vibrateForced(c, strengthPercent, 24L);
    }

    /** Tint an icon with the readable accent (header/dock/segment icons). */
    public static void tintIcon(ImageView v, boolean selected) {
        v.setColorFilter(selected ? accentReadable(v.getContext())
                : attr(v.getContext(), R.attr.drMuted, palette(v.getContext())[5]));
        v.setAlpha(selected ? 1f : 0.75f);
    }

    // ---- Jelly / Option-4 drawables (exact Kotlin geometry) ------------------

    /** Jelly track: pill that fills with the accent and stretches while toggling. */
    static final class JellyTrackDrawable extends Drawable {
        private final Context c;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private boolean checked = false;
        private float stretch = 0f;
        private ValueAnimator anim;
        private boolean enabled = true;

        JellyTrackDrawable(Context c) { this.c = c; }

        @Override public boolean isStateful() { return true; }

        @Override
        protected boolean onStateChange(int[] state) {
            boolean now = false;
            for (int s : state) if (s == android.R.attr.state_checked) now = true;
            if (now != checked) {
                checked = now;
                if (anim != null) anim.cancel();
                anim = ValueAnimator.ofFloat(0f, 1f, 0f);
                anim.setDuration(340);
                anim.addUpdateListener(a -> {
                    stretch = (Float) a.getAnimatedValue();
                    invalidateSelf();
                });
                anim.start();
                invalidateSelf();
                return true;
            }
            return false;
        }

        @Override public int getIntrinsicWidth() { return dp(c, 58f); }
        @Override public int getIntrinsicHeight() { return dp(c, 34f); }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float h = dpF(c, 32f);
            float cy = b.centerY();
            float grow = stretch * dpF(c, 3f);
            rect.set(b.left + dpF(c, 1f) - grow, cy - h / 2f - grow * 0.4f,
                    b.right - dpF(c, 1f) + grow, cy + h / 2f + grow * 0.4f);
            int accent = accent(c);
            paint.setColor(checked ? accent
                    : isDark(c) ? Color.rgb(0x3A, 0x44, 0x30) : Color.rgb(0xD8, 0xDE, 0xCB));
            if (!enabled) paint.setAlpha(110);
            canvas.drawRoundRect(rect, h / 2f, h / 2f, paint);
        }

        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        @Override protected void onBoundsChange(Rect bounds) { invalidateSelf(); }
        void setEnabledState(boolean v) { enabled = v; invalidateSelf(); }
    }

    /** Jelly thumb: white metaball circle that elongates towards the other side. */
    static final class JellyThumbDrawable extends Drawable {
        private final Context c;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private boolean checked = false;
        private float stretch = 0f;
        private ValueAnimator anim;

        JellyThumbDrawable(Context c) { this.c = c; }

        @Override public boolean isStateful() { return true; }

        @Override
        protected boolean onStateChange(int[] state) {
            boolean now = false;
            for (int s : state) if (s == android.R.attr.state_checked) now = true;
            if (now != checked) {
                checked = now;
                if (anim != null) anim.cancel();
                anim = ValueAnimator.ofFloat(0f, 1f, 0f);
                anim.setDuration(340);
                anim.addUpdateListener(a -> {
                    stretch = (Float) a.getAnimatedValue();
                    invalidateSelf();
                });
                anim.start();
                invalidateSelf();
                return true;
            }
            return false;
        }

        @Override public int getIntrinsicWidth() { return dp(c, 28f); }
        @Override public int getIntrinsicHeight() { return dp(c, 28f); }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float d = dpF(c, 26f);
            float cy = b.centerY();
            float cx = b.centerX();
            float elongate = stretch * dpF(c, 9f);
            float squash = stretch * dpF(c, 3f);
            float dir = checked ? 1f : -1f;
            rect.set(cx - d / 2f - (dir < 0 ? elongate : 0f), cy - d / 2f + squash / 2f,
                    cx + d / 2f + (dir > 0 ? elongate : 0f), cy + d / 2f - squash / 2f);
            paint.setColor(Color.WHITE);
            paint.setShadowLayer(dpF(c, 3f), 0f, dpF(c, 1f), Color.argb(70, 0, 0, 0));
            canvas.drawRoundRect(rect, d / 2f, d / 2f, paint);
            paint.clearShadowLayer();
        }

        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** Option-4 track: light pill, accent fill from left edge to thumb centre. */
    static final class Option4TrackDrawable extends Drawable {
        private final Context c;
        private final int accentColor;
        private final boolean dark;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private float levelFraction = 0f;

        Option4TrackDrawable(Context c, int accentColor, boolean dark) {
            this.c = c;
            this.accentColor = accentColor;
            this.dark = dark;
        }

        @Override
        protected boolean onLevelChange(int level) {
            levelFraction = Math.max(0f, Math.min(1f, level / 10000f));
            invalidateSelf();
            return true;
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float h = dpF(c, 36f);
            float cy = b.centerY();
            // SeekBar insets the track by half the thumb; extend back so the fill
            // starts at the true left edge and ends at the thumb centre.
            float half = dpF(c, 18f);
            float left = b.left - half;
            float right = b.right + half;
            rect.set(left, cy - h / 2f, right, cy + h / 2f);
            paint.setColor(dark ? Color.rgb(0x2E, 0x38, 0x26) : Color.rgb(0xE4, 0xE9, 0xD8));
            canvas.drawRoundRect(rect, h / 2f, h / 2f, paint);
            float centre = b.left + levelFraction * b.width();
            if (centre > left) {
                canvas.save();
                canvas.clipRect(left, cy - h / 2f, centre, cy + h / 2f);
                paint.setColor(accentColor);
                canvas.drawRoundRect(rect, h / 2f, h / 2f, paint);
                canvas.restore();
            }
        }

        @Override public int getIntrinsicHeight() { return dp(c, 36f); }
        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** Option-4 thumb: white circle filling the track height, fully inside. */
    static final class Option4ThumbDrawable extends Drawable {
        private final Context c;
        private final int sizePx;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

        Option4ThumbDrawable(Context c, int sizePx) {
            this.c = c;
            this.sizePx = sizePx;
        }

        @Override public int getIntrinsicWidth() { return sizePx; }
        @Override public int getIntrinsicHeight() { return sizePx; }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float r = Math.min(b.width(), b.height()) / 2f - dpF(c, 2f);
            paint.setColor(Color.WHITE);
            paint.setShadowLayer(dpF(c, 4f), 0f, dpF(c, 1f), Color.argb(80, 0, 0, 0));
            canvas.drawCircle(b.centerX(), b.centerY(), r, paint);
            paint.clearShadowLayer();
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(dpF(c, 1f));
            paint.setColor(Color.argb(40, 0, 0, 0));
            canvas.drawCircle(b.centerX(), b.centerY(), r, paint);
            paint.setStyle(Paint.Style.FILL);
        }

        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
}
