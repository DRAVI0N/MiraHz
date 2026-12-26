package com.rrs.dravion.ui;

// Fix197: Writing engine choice (Modify / Wireless / Shizuku) next
// to the existing Detection engine choice (Usage Access /
// Accessibility). One detection permission + one writing
// permission is enough. An option without its permission cannot
// be selected; tapping it guides to that permission instead.
// The chosen writer is tried first; if it fails, the other ready
// writers still run as fallback and Diagnostics logs which ran.
// Fix214: Writing card matches Detection card icon layout exactly;
// both engines open the same app-style popup sheet; an option
// without permission shows a popup that takes the user to the
// Permissions page (Detection/Writing sections live there).
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.rrs.dravion.wireless.DravionWireless;

public final class DravionWriterChoice {
    private static final String TAG = "DravionWriterChoice";
    public static final String PREF = "dr_writer_engine";
    private DravionWriterChoice() {}

    public static String choice(Context ctx) {
        try {
            String v = DravionUi.prefs(ctx).getString(PREF, "modify");
            if ("wireless".equals(v) || "shizuku".equals(v)) return v;
        } catch (Throwable ignored) {}
        return "modify";
    }

    public static boolean ready(Context ctx, String which) {
        try {
            if ("wireless".equals(which)) return DravionWireless.writerReady(ctx);
            if ("shizuku".equals(which)) return DravionEngine.isShizukuAuthorized();
            return DravionDirectWrite.canWrite(ctx);
        } catch (Throwable t) { return false; }
    }

    public static String label(String which) {
        if ("wireless".equals(which)) return "Wireless debugging";
        if ("shizuku".equals(which)) return "Shizuku";
        return "Modify system settings";
    }

    // Direct writer gate: chosen Wireless/Shizuku (when ready)
    // runs instead of direct Modify writing.
    public static boolean skipDirect(Context ctx) {
        String c = choice(ctx);
        return !"modify".equals(c) && ready(ctx, c);
    }

    public static boolean isWirelessChoice() {
        Context ctx = DravionEngine.getApplicationContext();
        return ctx != null && "wireless".equals(choice(ctx))
                && DravionWireless.writerReady(ctx);
    }

    public static void logFallback(String msg) {
        Log.i(TAG, msg);
        try {
            Context ctx = DravionEngine.getApplicationContext();
            if (ctx != null) DravionEventLog.log(ctx, msg);
        } catch (Throwable ignored) {}
    }

    private static int dp(Context ctx, int v) {
        return (int) (v * ctx.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static int textColor(Context ctx) {
        return DravionUi.colorAttr(ctx, null, android.R.attr.textColorPrimary,
                DravionUi.effectiveDark(ctx) ? 0xFFE9EFE0 : 0xFF171C11);
    }

    private static int mutedColor(Context ctx) {
        return DravionUi.colorAttr(ctx, "drMuted", 0,
                DravionUi.effectiveDark(ctx) ? 0xFFBCC7AD : 0xFF5F6656);
    }

    private static GradientDrawable rounded(Context ctx, int fill, int stroke) {
        return rounded(ctx, fill, stroke, 24);
    }

    private static GradientDrawable rounded(Context ctx, int fill, int stroke,
            int radiusDp) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.RECTANGLE);
        d.setCornerRadius(dp(ctx, radiusDp));
        d.setColor(fill);
        if (stroke != 0) d.setStroke(dp(ctx, 1), stroke);
        return d;
    }

    private static TextView label(Context ctx, String text, int sp, boolean bold) {
        TextView t = new TextView(ctx);
        t.setText(text);
        t.setTextSize(sp);
        t.setTextColor(bold ? textColor(ctx) : mutedColor(ctx));
        if (bold) t.setTypeface(t.getTypeface(), android.graphics.Typeface.BOLD);
        return t;
    }

    private static void relabelDetection(View card) {
        if (card instanceof TextView) {
            TextView t = (TextView) card;
            String s = String.valueOf(t.getText());
            if ("Active Engine".equals(s)) {
                t.setText("Detection engine");
            } else if (s.startsWith("Detection:")) {
                t.setText("Which app is in front. Accessibility: instant "
                        + "events, fastest and best battery. Usage Access: "
                        + "checks every half second, slightly more battery. "
                        + "One detection permission is enough.");
            }
        }
        if (card instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) card;
            for (int i = 0; i < g.getChildCount(); i++) relabelDetection(g.getChildAt(i));
        }
    }

    public static void bind(final Activity activity, View root) {
        try {
            if (activity == null || root == null) return;
            int cardId = DravionUi.id(activity, "dr_engine_card");
            if (cardId == 0) return;
            View engineCard = root.findViewById(cardId);
            if (engineCard == null || !(engineCard.getParent() instanceof ViewGroup)) return;
            relabelDetection(engineCard);
            ViewGroup parent = (ViewGroup) engineCard.getParent();
            View existing = parent.findViewWithTag("dr_writer_card");
            if (existing != null) {
                TextView pill = (TextView) existing.findViewWithTag("dr_writer_pill");
                if (pill != null) pill.setText(pillText(activity));
                return;
            }
            final Context ctx = activity;
            // Fix214: exact Detection card layout - 20dp padding,
            // dr_card_full_bg, 52dp sage icon circle with 24dp bolt,
            // 18sp bold title, 13sp muted sub, 48dp pill.
            LinearLayout card = new LinearLayout(ctx);
            card.setTag("dr_writer_card");
            card.setOrientation(LinearLayout.VERTICAL);
            int pad = dp(ctx, 20);
            card.setPadding(pad, pad, pad, pad);
            try {
                int res = ctx.getResources().getIdentifier(
                        "dr_card_full_bg", "drawable", ctx.getPackageName());
                if (res != 0) card.setBackgroundResource(res);
                else throw new IllegalStateException("no card bg");
            } catch (Throwable t) {
                card.setBackground(rounded(ctx,
                        DravionUi.colorAttr(ctx, "drCard", 0,
                                DravionUi.effectiveDark(ctx) ? 0xFF1C2116 : 0xFFFFFFFF),
                        DravionUi.colorAttr(ctx, "drOutline", 0, 0xFFC4CCB6)));
            }
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            clp.topMargin = dp(ctx, 12);
            card.setLayoutParams(clp);

            LinearLayout head = new LinearLayout(ctx);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);
            FrameLayout circle = new FrameLayout(ctx);
            try {
                int res = ctx.getResources().getIdentifier(
                        "dr_sage_circle_bg", "drawable", ctx.getPackageName());
                if (res != 0) circle.setBackgroundResource(res);
            } catch (Throwable ignored) {}
            circle.setLayoutParams(new LinearLayout.LayoutParams(dp(ctx, 52), dp(ctx, 52)));
            ImageView icon = new ImageView(ctx);
            try {
                int res = ctx.getResources().getIdentifier(
                        "dr_ic_bolt", "drawable", ctx.getPackageName());
                if (res != 0) icon.setImageResource(res);
            } catch (Throwable ignored) {}
            icon.setColorFilter(DravionAccent.primary(ctx));
            FrameLayout.LayoutParams ilp = new FrameLayout.LayoutParams(dp(ctx, 24), dp(ctx, 24));
            ilp.gravity = Gravity.CENTER;
            icon.setLayoutParams(ilp);
            circle.addView(icon);
            head.addView(circle);

            LinearLayout texts = new LinearLayout(ctx);
            texts.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            tlp.leftMargin = dp(ctx, 12);
            texts.setLayoutParams(tlp);
            texts.addView(label(ctx, "Writing engine", 18, true));
            TextView sub = label(ctx,
                    "How rates are written. Modify system settings: direct, "
                            + "instant, best battery. Wireless debugging: local "
                            + "ADB shell, needs pairing. Shizuku: shell via "
                            + "Shizuku app. One writing permission is enough; "
                            + "others stay as fallback.", 13, false);
            sub.setPadding(0, dp(ctx, 3), 0, 0);
            texts.addView(sub);
            head.addView(texts);
            card.addView(head);

            final TextView pill = new TextView(ctx);
            pill.setTag("dr_writer_pill");
            pill.setText(pillText(ctx));
            pill.setGravity(Gravity.CENTER);
            pill.setTextSize(15);
            pill.setTypeface(pill.getTypeface(), android.graphics.Typeface.BOLD);
            pill.setTextColor(DravionAccent.onPrimary(ctx));
            pill.setBackground(rounded(ctx, DravionAccent.primary(ctx), 0, 100));
            pill.setClickable(true);
            pill.setFocusable(true);
            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 48));
            plp.topMargin = dp(ctx, 14);
            pill.setLayoutParams(plp);
            pill.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { showSheet(activity, pill); }
            });
            card.addView(pill);
            parent.addView(card, parent.indexOfChild(engineCard) + 1);
        } catch (Throwable t) {
            Log.w(TAG, "bind failed", t);
        }
    }

    private static String pillText(Context ctx) {
        String c = choice(ctx);
        return label(c) + (ready(ctx, c) ? "" : " (permission needed)");
    }

    private static String description(String which) {
        if ("wireless".equals(which)) {
            return "Writes through this phone's local ADB shell after "
                    + "one-time pairing. No Shizuku, no computer. Wireless "
                    + "debugging turns off after restart or Wi-Fi change, "
                    + "then reconnects. Battery: medium.";
        }
        if ("shizuku".equals(which)) {
            return "Writes through the Shizuku shell. Needs the Shizuku "
                    + "app running and MiraHz approved in it. "
                    + "Battery: medium.";
        }
        return "Writes rates directly, instantly, no extra app "
                + "running. Best battery saving.";
    }

    private static String detectionDescription(String which) {
        if ("accessibility".equals(which)) {
            return "Instant app detection from Accessibility events. "
                    + "Fastest and best battery. Recommended.";
        }
        return "Checks the foreground app every half second. "
                + "Slightly more battery than Accessibility.";
    }

    private static boolean detectionReady(Context ctx, String which) {
        try {
            if ("accessibility".equals(which)) {
                return DravionEngine.isAccessibilityEnabled(ctx);
            }
            return DravionEngine.isUsageGranted(ctx);
        } catch (Throwable t) { return false; }
    }

    private static String detectionLabel(String which) {
        return "accessibility".equals(which) ? "Accessibility" : "Usage Access";
    }

    // Fix214: same popup sheet for both engines, app sheet style:
    // handle, 20sp title, muted intro, rounded option rows with
    // title + description + check on the selected row.
    private static void showEngineSheet(final Activity activity,
            final TextView pill, final boolean detection) {
        try {
            final Context ctx = activity;
            LinearLayout layout = new LinearLayout(ctx);
            layout.setOrientation(LinearLayout.VERTICAL);
            int pad = dp(ctx, 20);
            layout.setPadding(pad, dp(ctx, 10), pad, pad);
            View handle = new View(ctx);
            handle.setBackground(rounded(ctx, mutedColor(ctx), 0, 100));
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(dp(ctx, 40), dp(ctx, 4));
            hlp.gravity = Gravity.CENTER_HORIZONTAL;
            hlp.bottomMargin = dp(ctx, 14);
            handle.setLayoutParams(hlp);
            layout.addView(handle);
            layout.addView(label(ctx,
                    detection ? "Detection engine" : "Writing engine", 20, true));
            TextView intro = label(ctx, detection
                    ? "One detection permission + one writing permission is "
                            + "enough to run MiraHz. Best battery: "
                            + "Accessibility detection + Modify writing."
                    : "One detection permission + one writing permission is "
                            + "enough to run MiraHz. Best battery: "
                            + "Accessibility detection + Modify writing.",
                    14, false);
            intro.setPadding(0, dp(ctx, 6), 0, dp(ctx, 6));
            layout.addView(intro);
            ScrollView scroll = new ScrollView(ctx);
            scroll.addView(layout);
            final AlertDialog dialog = DravionUi.showBottomDialog(
                    new AlertDialog.Builder(ctx).setView(scroll)
                            .setNegativeButton("Close", null));
            String[] options = detection
                    ? new String[]{"accessibility", "usage"}
                    : new String[]{"modify", "wireless", "shizuku"};
            for (final String which : options) {
                boolean isReady = detection
                        ? detectionReady(ctx, which) : ready(ctx, which);
                boolean selected = detection
                        ? which.equals(DravionEngine.preference(ctx))
                        : which.equals(choice(ctx));
                String title = detection ? detectionLabel(which)
                        : label(which) + ("modify".equals(which) ? " (recommended)" : "");
                String desc = (detection ? detectionDescription(which)
                        : description(which))
                        + (isReady ? "\nPermission: ready"
                                   : "\nPermission needed - tap to set up");
                LinearLayout row = new LinearLayout(ctx);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(dp(ctx, 16), dp(ctx, 14), dp(ctx, 16), dp(ctx, 14));
                row.setMinimumHeight(dp(ctx, 64));
                row.setClickable(true);
                row.setFocusable(true);
                row.setBackground(selected
                        ? rounded(ctx, DravionAccent.primary(ctx), 0)
                        : rounded(ctx, DravionAccent.pale(ctx),
                                DravionUi.colorAttr(ctx, "drOutline", 0, 0xFFC4CCB6)));
                LinearLayout texts = new LinearLayout(ctx);
                texts.setOrientation(LinearLayout.VERTICAL);
                texts.setLayoutParams(new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
                TextView titleView = label(ctx, title, 16, true);
                if (selected) titleView.setTextColor(DravionAccent.onPrimary(ctx));
                texts.addView(titleView);
                TextView descView = label(ctx, desc, 13, false);
                if (selected) descView.setTextColor(DravionAccent.onPrimary(ctx));
                descView.setPadding(0, dp(ctx, 3), 0, 0);
                texts.addView(descView);
                row.addView(texts);
                TextView check = label(ctx, selected ? "\u2713" : "", 20, true);
                check.setGravity(Gravity.CENTER);
                check.setTextColor(selected
                        ? DravionAccent.onPrimary(ctx) : DravionAccent.primary(ctx));
                check.setLayoutParams(new LinearLayout.LayoutParams(
                        dp(ctx, 40), ViewGroup.LayoutParams.WRAP_CONTENT));
                row.addView(check);
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.WRAP_CONTENT);
                lp.topMargin = dp(ctx, 10);
                row.setLayoutParams(lp);
                row.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        if (detection) selectDetection(activity, dialog, pill, which);
                        else select(activity, dialog, pill, which);
                    }
                });
                layout.addView(row);
            }
            try {
                android.widget.Button close = dialog.getButton(DialogInterface.BUTTON_NEGATIVE);
                if (close != null) {
                    close.setAllCaps(false);
                    close.setTextColor(DravionAccent.primary(ctx));
                }
            } catch (Throwable ignored) {}
        } catch (Throwable t) {
            Log.w(TAG, "showEngineSheet failed", t);
        }
    }

    private static void showSheet(final Activity activity, final TextView pill) {
        showEngineSheet(activity, pill, false);
    }

    // Fix214: Detection pill opens the same popup sheet.
    public static void showDetectionSheet(final Activity activity,
            final TextView pill) {
        showEngineSheet(activity, pill, true);
    }

    // Fix214: no permission -> popup that takes the user to the
    // Permissions page, where Detection/Writing sections live.
    private static void permissionPopup(final Activity activity, String name) {
        try {
            final Context ctx = activity;
            AlertDialog dialog = DravionUi.showBottomDialog(
                    new AlertDialog.Builder(ctx)
                            .setTitle("Permission needed: " + name)
                            .setMessage(("Shizuku".equals(name)
                                    ? DravionUi.str(ctx, "dr_engine_need_shizuku",
                                            "Turn on Modify system settings "
                                            + "(main rate writer, no Shizuku "
                                            + "needed), or use optional "
                                            + "Shizuku/Wireless debugging.")
                                            + "\n\n" : "")
                                    + name + " is not set up yet, so it "
                                    + "cannot be selected. Open the "
                                    + "Permissions page to set it up, "
                                    + "then come back and select it.")
                            .setPositiveButton("Open Permissions",
                                    new DialogInterface.OnClickListener() {
                                        public void onClick(DialogInterface d, int w) {
                                            try {
                                                DravionPermissionsSheet.show(activity);
                                            } catch (Throwable t) {
                                                Log.w(TAG, "open permissions failed", t);
                                            }
                                        }
                                    })
                            .setNegativeButton("Cancel", null));
            try {
                android.widget.Button open = dialog.getButton(DialogInterface.BUTTON_POSITIVE);
                if (open != null) {
                    open.setAllCaps(false);
                    open.setTextColor(DravionAccent.primary(ctx));
                }
                android.widget.Button cancel = dialog.getButton(DialogInterface.BUTTON_NEGATIVE);
                if (cancel != null) {
                    cancel.setAllCaps(false);
                    cancel.setTextColor(DravionAccent.primary(ctx));
                }
            } catch (Throwable ignored) {}
        } catch (Throwable t) {
            Log.w(TAG, "permissionPopup failed", t);
            Toast.makeText(activity, "Permission needed: " + name,
                    Toast.LENGTH_LONG).show();
        }
    }

    private static void selectDetection(Activity activity, AlertDialog dialog,
            TextView pill, String which) {
        Context ctx = activity;
        if (!detectionReady(ctx, which)) {
            logFallback("Detection engine not switched: "
                    + detectionLabel(which)
                    + " permission needed, popup to Permissions page");
            dialog.dismiss();
            permissionPopup(activity, detectionLabel(which));
            return;
        }
        boolean ok = false;
        try { ok = DravionEngine.requestSwitch(activity, which); }
        catch (Throwable t) { Log.w(TAG, "requestSwitch failed", t); }
        if (pill != null) {
            try { pill.setText(DravionEngine.label(ctx, DravionEngine.preference(ctx))); }
            catch (Throwable ignored) { pill.setText(detectionLabel(which)); }
        }
        Toast.makeText(ctx, DravionUi.str(ctx, "dr_active_engine_toast",
                "Active engine: ") + detectionLabel(which),
                Toast.LENGTH_SHORT).show();
        logFallback("Detection engine selected: " + detectionLabel(which)
                + " ok=" + ok);
        dialog.dismiss();
    }

    private static void select(Activity activity, AlertDialog dialog,
            TextView pill, String which) {
        Context ctx = activity;
        if (!ready(ctx, which)) {
            // No permission: do not select, popup to Permissions page.
            logFallback("Writing engine not switched: " + label(which)
                    + " permission needed, popup to Permissions page");
            dialog.dismiss();
            permissionPopup(activity, label(which));
            return;
        }
        try {
            DravionUi.prefs(ctx).edit().putString(PREF, which).apply();
        } catch (Throwable ignored) {}
        pill.setText(pillText(ctx));
        Toast.makeText(ctx, "Writing engine: " + label(which),
                Toast.LENGTH_SHORT).show();
        logFallback("Writing engine selected: " + label(which));
        dialog.dismiss();
    }
}
