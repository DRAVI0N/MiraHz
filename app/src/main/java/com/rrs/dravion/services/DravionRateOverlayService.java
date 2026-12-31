package com.rrs.dravion.services;

import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.PixelFormat;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.Choreographer;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.TextView;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.WindowRate;
import com.rrs.dravion.ShellResult;
import com.rrs.dravion.Writers;
import com.rrs.dravion.ui.UiKit;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Exact port of Kotlin DravionRateOverlayService.kt.
 * Refresh-rate overlay pill (draggable, position remembered).
 *
 * Panel mode reads the real panel period from `dumpsys SurfaceFlinger
 * --latency` through the already-connected shell writer (Wireless if
 * connected, else Shizuku) on a dedicated executor — it never triggers a
 * wireless connection by itself. Live mode estimates from Choreographer
 * frame times and is marked with "~". Auto tries Panel first and falls back
 * to Live, retrying Panel periodically.
 */
public class DravionRateOverlayService extends Service {

    public static volatile boolean running = false;

    private static final long PANEL_POLL_MS = 700L;
    // Bug17: panel shell read at most every 2s while it works;
    // the 700ms ticker only restyles/dims, it does not shell.
    private static final long PANEL_READ_MS = 2_000L;
    private static final long PANEL_RETRY_MS = 15_000L;
    private static final long IDLE_DIM_AFTER_MS = 3_000L;
    private static final int[] SNAP_RATES = {1, 24, 30, 48, 60, 72, 90, 120, 144, 165, 240};

    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService executor = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "mirahz-overlay-panel");
        t.setDaemon(true);
        return t;
    });
    private final AtomicBoolean panelInFlight = new AtomicBoolean(false);

    private WindowManager windowManager;
    private TextView pillView;
    private WindowManager.LayoutParams params;

    private volatile boolean destroyed = false;
    private volatile int displayedHz = -1;
    private volatile boolean displayedLive = false;
    private volatile long lastChangeMs = 0L;
    private volatile boolean panelWorks = false;
    private volatile boolean panelFailLogged = false;
    private volatile long nextPanelRetryMs = 0L;
    private volatile String activeMode = "";
    private volatile long lastPanelReadMs = 0L;
    private volatile long lastPanelFailLogMs = 0L;
    private volatile long lastModeLogMs = 0L;
    private String lastStyleSig = "";

    // Live estimate state (main thread only).
    private int frameCount = 0;
    private long frameWindowStartNs = 0L;
    private long lastFrameNs = 0L;
    private double emaIntervalNs = 0.0;

    /** Battery switch "Fast overlay updates": ON = panel shell
     *  read every 2s / Live frame callback every frame (previous
     *  behaviour). OFF = panel read every 10s and Live samples in
     *  ~0.5s bursts every ~5s, so the frame callback does not wake
     *  on every frame all day. */
    private boolean fastOverlay() {
        return Prefs.battOn(this, Prefs.BATT_OVERLAY_FAST);
    }

    private final Choreographer.FrameCallback frameCallback = new Choreographer.FrameCallback() {
        @Override
        public void doFrame(long frameTimeNanos) {
            if (destroyed) return;
            boolean windowDone = onFrame(frameTimeNanos);
            if (!wantsLive()) return;
            if (!fastOverlay() && windowDone) {
                // Slow Live: pause between sample bursts.
                frameWindowStartNs = 0L;
                frameCount = 0;
                main.postDelayed(() -> {
                    if (destroyed || !wantsLive()) return;
                    Choreographer.getInstance().removeFrameCallback(frameCallback);
                    Choreographer.getInstance().postFrameCallback(frameCallback);
                }, 4_500L);
                return;
            }
            Choreographer.getInstance().postFrameCallback(this);
        }
    };

    /** Screen-off: no panel shell reads, no restyle (Chowkidar
     *  round 4 B4) — overlay left on overnight must not shell
     *  dumpsys every 2s/10s in the dark. */
    private boolean screenOn() {
        try {
            PowerManager pm = (PowerManager) getSystemService(POWER_SERVICE);
            return pm == null || pm.isInteractive();
        } catch (Exception ignored) { return true; }
    }

    private final Runnable panelTicker = new Runnable() {
        @Override
        public void run() {
            if (destroyed) return;
            // One ticker chain only, ever (round 6 Bug 4).
            main.removeCallbacks(this);
            if (!screenOn()) {
                main.postDelayed(this, 30_000L);
                return;
            }
            if (wantsPanel()) requestPanelRead();
            // 0.12.14: pill window votes the held rate over a
            // forced app, Auto normally (never drags the panel).
            updateWindowVote();
            applyStyle(false);
            main.postDelayed(this, fastOverlay() ? PANEL_POLL_MS : 10_000L);
        }
    };

    // Round 5 Bug 4: wake the ticker on SCREEN_ON instead of
    // showing the pre-sleep Hz for up to 30s.
    private final BroadcastReceiver screenReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            // Never shell/tick before the start decision has
            // actually put a pill up (round 6 Bug 4).
            if (destroyed || pillView == null
                    || !Prefs.boolSafe(DravionRateOverlayService.this,
                            "dr_show_refresh_rate", false)) return;
            main.removeCallbacks(panelTicker);
            main.post(panelTicker);
            ensureEngines();
        }
    };
    private boolean screenReceiverRegistered = false;

    @Override
    public void onCreate() {
        super.onCreate();
        try {
            registerReceiver(screenReceiver,
                    new IntentFilter(Intent.ACTION_SCREEN_ON));
            screenReceiverRegistered = true;
        } catch (Exception ignored) {}
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        if (!Prefs.boolSafe(this, "dr_show_refresh_rate", false)) {
            EventLog.log(this, "I", "Overlay", "Show refresh rate is off, overlay not started");
            stopSelf();
            return START_NOT_STICKY;
        }
        if (!Settings.canDrawOverlays(this)) {
            EventLog.log(this, "W", "Overlay",
                    "Overlay permission missing: allow MiraHz to display over other apps, "
                            + "then turn Show refresh rate on again");
            stopSelf();
            return START_NOT_STICKY;
        }
        if (pillView != null) {
            // Duplicate start: restyle from current prefs, keep one pill.
            main.post(() -> { applyStyle(true); ensureEngines(); });
            return START_STICKY;
        }
        destroyed = false;
        if (!addPill()) {
            stopSelf();
            return START_NOT_STICKY;
        }
        running = true;
        lastChangeMs = System.currentTimeMillis();
        ensureEngines();
        main.removeCallbacks(panelTicker);
        main.post(panelTicker);
        EventLog.log(this, "I", "Overlay", "Overlay on (" + enginePref() + "), drag it to move it");
        return START_STICKY;
    }

    // ---- Engine selection ----

    private String enginePref() {
        String raw = Prefs.stringSafe(Prefs.ui(this), "dr_overlay_engine", "panel");
        if (raw == null) raw = "panel";
        raw = raw.toLowerCase(Locale.US);
        if (raw.contains("live")) return "live";
        if (raw.contains("auto")) return "auto";
        return "panel";
    }

    /**
     * Panel when chosen, or in Auto while it works / a retry is due.
     * Bug17: after a failure BOTH panel and auto modes respect the
     * retry backoff — previously panel mode shelled every 700ms
     * forever while failing, spamming shell + log.
     */
    private boolean wantsPanel() {
        if (!screenOn()) return false;
        long now = System.currentTimeMillis();
        switch (enginePref()) {
            case "live": return false;
            case "auto":
            default:
                if (!panelWorks && now < nextPanelRetryMs) return false;
                return now - lastPanelReadMs
                        >= (fastOverlay() ? PANEL_READ_MS : 10_000L);
        }
    }

    private boolean wantsLive() {
        switch (enginePref()) {
            case "live": return true;
            case "auto": return !panelWorks;
            default: return !panelWorks; // panel fallback until a read succeeds
        }
    }

    private void ensureEngines() {
        if (wantsLive()) {
            frameCount = 0;
            frameWindowStartNs = 0L;
            lastFrameNs = 0L;
            Choreographer.getInstance().removeFrameCallback(frameCallback);
            Choreographer.getInstance().postFrameCallback(frameCallback);
        }
        if (wantsPanel()) requestPanelRead();
    }

    private void setActiveMode(String mode) {
        if (activeMode.equals(mode)) return;
        activeMode = mode;
        Prefs.ui(this).edit().putString("dr_overlay_active", mode).apply();
        // Bug17: mode flapping must not spam the log.
        long now = System.currentTimeMillis();
        if (now - lastModeLogMs >= 30_000L) {
            lastModeLogMs = now;
            EventLog.log(this, "I", "Overlay", "Overlay engine active: " + mode);
        }
    }

    // ---- Panel mode: dumpsys SurfaceFlinger --latency via Writers.shell ----

    private void requestPanelRead() {
        if (destroyed || !panelInFlight.compareAndSet(false, true)) return;
        lastPanelReadMs = System.currentTimeMillis();
        executor.execute(() -> {
            try {
                // Writers.shell respects the chosen writer, falls back on
                // rc!=0, and only uses an already-connected Wireless or
                // authorized Shizuku; it never starts a wireless connection.
                ShellResult result = Writers.shell(this, "dumpsys SurfaceFlinger --latency");
                Integer hz = (result != null && result.rc == 0) ? parsePanelHz(result.out) : null;
                if (hz != null && hz > 0) {
                    panelWorks = true;
                    panelFailLogged = false;
                    int show = hz;
                    main.post(() -> showHz(show, false));
                } else {
                    onPanelUnavailable(result == null
                            ? "no shell writer connected"
                            : "dumpsys rc=" + result.rc + " "
                                    + result.err.substring(0, Math.min(120, result.err.length())));
                }
            } catch (Exception e) {
                onPanelUnavailable(e.getClass().getSimpleName() + " " + e.getMessage());
            } finally {
                panelInFlight.set(false);
            }
        });
    }

    private void onPanelUnavailable(String why) {
        boolean wasWorking = panelWorks;
        panelWorks = false;
        nextPanelRetryMs = System.currentTimeMillis() + PANEL_RETRY_MS;
        // Bug17: failure log deduped + throttled to once a minute;
        // the displayed Hz stays on the last stable value until the
        // Live estimate produces its first reading.
        long now = System.currentTimeMillis();
        if ((!panelFailLogged || wasWorking) && now - lastPanelFailLogMs >= 60_000L) {
            panelFailLogged = true;
            lastPanelFailLogMs = now;
            EventLog.log(this, "W", "Overlay",
                    "Panel mode unavailable (" + why + "), falling back to Live estimate");
        }
        main.post(this::ensureEngines);
    }

    /**
     * First line of `dumpsys SurfaceFlinger --latency` is the refresh period
     * in ns. If that is missing, use the median gap between frame timestamps.
     */
    private Integer parsePanelHz(String out) {
        List<String> lines = new ArrayList<>();
        for (String line : out.split("\n")) {
            String trimmed = line.trim();
            if (!trimmed.isEmpty()) lines.add(trimmed);
        }
        if (lines.isEmpty()) return null;
        Long period = parseLongOrNull(lines.get(0));
        if (period != null && period >= 1_000_000L && period <= 100_000_000L) {
            return snap(1_000_000_000.0 / period);
        }
        List<Long> stamps = new ArrayList<>();
        for (String line : lines) {
            String[] cols = line.split("\\s+");
            Long ts = cols.length > 1 ? parseLongOrNull(cols[1]) : null;
            if (ts == null && cols.length > 0) ts = parseLongOrNull(cols[0]);
            if (ts == null) continue;
            if (ts > 0L && ts != Long.MAX_VALUE) stamps.add(ts);
        }
        if (stamps.size() < 3) return null;
        List<Long> gaps = new ArrayList<>();
        for (int i = 0; i + 1 < stamps.size(); i++) {
            long gap = stamps.get(i + 1) - stamps.get(i);
            if (gap >= 1_000_000L && gap <= 100_000_000L) gaps.add(gap);
        }
        if (gaps.isEmpty()) return null;
        Collections.sort(gaps);
        long median = gaps.get(gaps.size() / 2);
        return snap(1_000_000_000.0 / median);
    }

    private static Long parseLongOrNull(String s) {
        try { return Long.parseLong(s); } catch (Exception e) { return null; }
    }

    // ---- Live mode: Choreographer frame estimate ----

    /** Returns true when a ~0.5s sample window completed. */
    private boolean onFrame(long frameTimeNanos) {
        if (frameWindowStartNs == 0L) {
            frameWindowStartNs = frameTimeNanos;
            lastFrameNs = frameTimeNanos;
            frameCount = 0;
            return false;
        }
        long interval = frameTimeNanos - lastFrameNs;
        lastFrameNs = frameTimeNanos;
        if (interval >= 1_000_000L && interval <= 100_000_000L) {
            emaIntervalNs = emaIntervalNs == 0.0 ? interval
                    : emaIntervalNs * 0.8 + interval * 0.2;
        }
        frameCount++;
        long windowNs = frameTimeNanos - frameWindowStartNs;
        if (windowNs >= 500_000_000L) {
            double fps = frameCount * 1_000_000_000.0 / windowNs;
            double emaHz = emaIntervalNs > 0 ? 1_000_000_000.0 / emaIntervalNs : fps;
            // EMA tracks the panel cadence; window fps guards against a stale EMA.
            showHz(snap(Math.min(emaHz, fps * 1.15)), true);
            frameCount = 0;
            frameWindowStartNs = frameTimeNanos;
            return true;
        }
        return false;
    }

    private int snap(double hz) {
        int rounded = (int) Math.round(hz);
        int nearest = rounded;
        int bestDiff = Integer.MAX_VALUE;
        for (int rate : SNAP_RATES) {
            int diff = Math.abs(rate - rounded);
            if (diff < bestDiff) { bestDiff = diff; nearest = rate; }
        }
        return Math.abs(nearest - rounded) <= 4 ? nearest : rounded;
    }

    // ---- Pill view ----

    private boolean addPill() {
        try {
            SharedPreferences ui = Prefs.ui(this);
            TextView view = new TextView(this);
            view.setText("-- Hz");
            view.setTypeface(UiKit.miraTypeface(this, true));
            view.setGravity(Gravity.CENTER);
            view.setPadding(dp(12), dp(6), dp(12), dp(6));
            view.setIncludeFontPadding(false);
            WindowManager.LayoutParams lp = new WindowManager.LayoutParams(
                    WindowManager.LayoutParams.WRAP_CONTENT,
                    WindowManager.LayoutParams.WRAP_CONTENT,
                    WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                            | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                            | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                    PixelFormat.TRANSLUCENT);
            lp.gravity = Gravity.TOP | Gravity.START;
            // 0.12.14: vote before the pill first appears.
            WindowRate.applyToLayoutParams(this, lp, defaultDisplay());
            // Bug31: restored position clamped onto the screen, so a
            // stale/backup x/y can never park the pill off-screen.
            lp.x = clampX(Prefs.intSafe(ui, "dr_overlay_x", dp(24)), view);
            lp.y = clampY(Prefs.intSafe(ui, "dr_overlay_y", dp(120)), view);
            view.setOnTouchListener(new DragListener());
            WindowManager wm = (WindowManager) getSystemService(WINDOW_SERVICE);
            wm.addView(view, lp);
            windowManager = wm;
            pillView = view;
            params = lp;
            applyStyle(true);
            return true;
        } catch (Exception e) {
            EventLog.log(this, "E", "Overlay",
                    "Overlay add failed " + e.getClass().getSimpleName() + " " + e.getMessage());
            return false;
        }
    }

    private android.view.Display defaultDisplay() {
        try {
            android.hardware.display.DisplayManager dm =
                    (android.hardware.display.DisplayManager)
                            getSystemService(DISPLAY_SERVICE);
            return dm != null
                    ? dm.getDisplay(android.view.Display.DEFAULT_DISPLAY)
                    : null;
        } catch (Exception ignored) { return null; }
    }

    private void updateWindowVote() {
        try {
            if (pillView != null && params != null && windowManager != null
                    && WindowRate.applyToLayoutParams(
                            this, params, defaultDisplay())) {
                windowManager.updateViewLayout(pillView, params);
            }
        } catch (Exception ignored) {}
    }

    private int clampX(int x, View view) {
        int screenW = getResources().getDisplayMetrics().widthPixels;
        int w = view != null && view.getMeasuredWidth() > 0
                ? view.getMeasuredWidth() : dp(96);
        return Math.max(0, Math.min(x, Math.max(0, screenW - w)));
    }

    private int clampY(int y, View view) {
        int screenH = getResources().getDisplayMetrics().heightPixels;
        int h = view != null && view.getMeasuredHeight() > 0
                ? view.getMeasuredHeight() : dp(48);
        return Math.max(0, Math.min(y, Math.max(0, screenH - h)));
    }

    @Override
    public void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        // Rotation/resize: keep the pill on screen (Bug31).
        if (pillView != null && params != null && windowManager != null) {
            params.x = clampX(params.x, pillView);
            params.y = clampY(params.y, pillView);
            try { windowManager.updateViewLayout(pillView, params); }
            catch (Exception ignored) {}
        }
    }

    private class DragListener implements View.OnTouchListener {
        private float downRawX = 0f;
        private float downRawY = 0f;
        private int startX = 0;
        private int startY = 0;
        private boolean dragging = false;

        @Override
        public boolean onTouch(View v, MotionEvent event) {
            WindowManager.LayoutParams lp = params;
            if (lp == null) return false;
            switch (event.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    downRawX = event.getRawX();
                    downRawY = event.getRawY();
                    startX = lp.x;
                    startY = lp.y;
                    dragging = false;
                    return true;
                case MotionEvent.ACTION_MOVE: {
                    int dx = Math.round(event.getRawX() - downRawX);
                    int dy = Math.round(event.getRawY() - downRawY);
                    if (Math.abs(dx) > dp(4) || Math.abs(dy) > dp(4)) dragging = true;
                    if (dragging) {
                        // Bug31: clamp both edges, not just top/left.
                        lp.x = clampX(startX + dx, v);
                        lp.y = clampY(startY + dy, v);
                        try {
                            if (windowManager != null) windowManager.updateViewLayout(v, lp);
                        } catch (Exception ignored) {}
                    }
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    if (dragging) {
                        lp.x = clampX(lp.x, v);
                        lp.y = clampY(lp.y, v);
                        try {
                            if (windowManager != null) windowManager.updateViewLayout(v, lp);
                        } catch (Exception ignored) {}
                        Prefs.ui(DravionRateOverlayService.this).edit()
                                .putInt("dr_overlay_x", lp.x)
                                .putInt("dr_overlay_y", lp.y).apply();
                    }
                    dragging = false;
                    return true;
                default:
                    return false;
            }
        }
    }

    private void showHz(int hz, boolean live) {
        if (destroyed || hz <= 0) return;
        // Panel readings win over Live estimates while Panel works.
        if (live && panelWorks && !"live".equals(enginePref())) return;
        if (hz != displayedHz || live != displayedLive) {
            displayedHz = hz;
            displayedLive = live;
            lastChangeMs = System.currentTimeMillis();
            if (pillView != null) pillView.setText(live ? "~" + hz + " Hz" : hz + " Hz");
            setActiveMode(live ? "live" : "panel");
        }
        applyStyle(false);
    }

    private void applyStyle(boolean force) {
        TextView view = pillView;
        if (view == null) return;
        SharedPreferences ui = Prefs.ui(this);
        if (!force) {
            // Bug17: the 700ms ticker must not rebuild drawables when
            // nothing visible changed (dim state included in the sig).
            boolean dimmedNow = Prefs.boolSafe(ui, "dr_overlay_idle_dim", false)
                    && System.currentTimeMillis() - lastChangeMs >= IDLE_DIM_AFTER_MS;
            String sig = displayedHz + "|" + dimmedNow + "|"
                    + Prefs.intSafe(ui, "dr_overlay_text_sp", 12) + "|"
                    + Prefs.boolSafe(ui, "dr_overlay_hz_color", false) + "|"
                    + Prefs.boolSafe(ui, "dr_overlay_accent", false) + "|"
                    + Prefs.intSafe(ui, "dr_overlay_hue", 0) + "|"
                    + Prefs.boolSafe(ui, "dr_overlay_pill", true) + "|"
                    + Prefs.intSafe(ui, "dr_overlay_opacity", 100) + "|"
                    + Prefs.stringSafe(ui, "dr_theme", "") + "|"
                    + Prefs.stringSafe(ui, "dr_accent", "");
            if (sig.equals(lastStyleSig)) return;
            lastStyleSig = sig;
        } else {
            lastStyleSig = "";
        }
        int textSp = Math.max(8, Math.min(32, Prefs.intSafe(ui, "dr_overlay_text_sp", 12)));
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, textSp);

        int hz = displayedHz;
        int color;
        if (Prefs.boolSafe(ui, "dr_overlay_hz_color", false) && hz > 0) {
            color = colorForHz(hz);
        } else if (Prefs.boolSafe(ui, "dr_overlay_accent", false)) {
            color = accentColor();
        } else {
            int hue = Prefs.intSafe(ui, "dr_overlay_hue", 0);
            if (hue >= 1 && hue <= 360) {
                color = Color.HSVToColor(new float[]{hue, 1f, 1f});
            } else {
                color = themeTextColor();
            }
        }
        view.setTextColor(color);

        if (Prefs.boolSafe(ui, "dr_overlay_pill", true)) {
            GradientDrawable bg = new GradientDrawable();
            bg.setShape(GradientDrawable.RECTANGLE);
            bg.setCornerRadius(dp(999));
            bg.setColor(Color.argb(165, 18, 20, 18));
            bg.setStroke(dp(1), Color.argb(90, Color.red(color), Color.green(color), Color.blue(color)));
            view.setBackground(bg);
        } else {
            view.setBackground(null);
        }

        float opacity = Math.max(30, Math.min(100, Prefs.intSafe(ui, "dr_overlay_opacity", 100))) / 100f;
        boolean dimmed = Prefs.boolSafe(ui, "dr_overlay_idle_dim", false)
                && System.currentTimeMillis() - lastChangeMs >= IDLE_DIM_AFTER_MS;
        view.setAlpha(dimmed ? opacity * 0.35f : opacity);
        if (force) view.requestLayout();
    }

    private int colorForHz(int hz) {
        if (hz <= 60) return Color.rgb(66, 165, 245);   // blue
        if (hz <= 90) return Color.rgb(255, 193, 7);    // amber
        return Color.rgb(105, 240, 120);                // green
    }

    private int accentColor() {
        try {
            return UiKit.accent(this);
        } catch (Exception e) {
            EventLog.log(this, "W", "Overlay",
                    "Accent read failed " + e.getClass().getSimpleName() + " " + e.getMessage());
            return Color.rgb(171, 255, 25);
        }
    }

    private int themeTextColor() {
        String theme = Prefs.stringSafe(Prefs.ui(this), "dr_theme", "");
        if (theme == null) theme = "";
        theme = theme.toLowerCase(Locale.US);
        boolean night = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        boolean dark = theme.contains("dark") || theme.contains("amoled")
                || (theme.isEmpty() || theme.contains("system")) && night;
        // Pill background is dark, so theme text stays light unless pill is off on light theme.
        return (dark || Prefs.boolSafe(this, "dr_overlay_pill", true))
                ? Color.WHITE : Color.rgb(20, 24, 20);
    }

    private int dp(int v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    @Override
    public void onDestroy() {
        destroyed = true;
        if (screenReceiverRegistered) {
            try { unregisterReceiver(screenReceiver); }
            catch (Exception ignored) {}
            screenReceiverRegistered = false;
        }
        running = false;
        main.removeCallbacks(panelTicker);
        try { Choreographer.getInstance().removeFrameCallback(frameCallback); }
        catch (Exception ignored) {}
        executor.shutdownNow();
        if (pillView != null) {
            try {
                if (windowManager != null) windowManager.removeView(pillView);
            } catch (Exception ignored) {}
        }
        pillView = null;
        windowManager = null;
        params = null;
        Prefs.ui(this).edit().putString("dr_overlay_active", "").apply();
        EventLog.log(this, "I", "Overlay", "Overlay off");
        super.onDestroy();
    }

    @Override
    public IBinder onBind(Intent intent) { return null; }
}
