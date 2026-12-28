package com.rrs.dravion.ui;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.LinearInterpolator;

/**
 * Exact port of Kotlin CustomViews.kt, minus DravionNoSwipePager (ViewPager
 * is gone in the Compose rebuild; CONTRACT: no viewpager).
 * WaveMView is the waveform pill-toast mark used by UiKit.pill.
 */
public final class CustomViews {
    private CustomViews() {}

    /** Small waveform "M" mark used inside the pill toast and the pull pill. */
    public static class WaveMView extends View {
        private int color = Color.WHITE;
        /** 0..1 reveal of the wave; animate once, then it stays drawn. */
        private float progress = 1f;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();

        public WaveMView(Context context) { this(context, null); }
        public WaveMView(Context context, AttributeSet attrs) {
            super(context, attrs);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
        }

        public int getColor() { return color; }
        public void setColor(int v) { color = v; invalidate(); }
        public float getProgress() { return progress; }
        public void setProgress(float v) {
            progress = Math.max(0f, Math.min(1f, v));
            invalidate();
        }

        public void animateOnce() { animateOnce(900L); }
        public void animateOnce(long durationMs) {
            setProgress(0f);
            ValueAnimator anim = ValueAnimator.ofFloat(0f, 1f);
            anim.setDuration(durationMs);
            anim.setInterpolator(new LinearInterpolator());
            anim.addUpdateListener(a -> setProgress((Float) a.getAnimatedValue()));
            anim.start();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            if (getWidth() == 0 || getHeight() == 0) return;
            paint.setColor(color);
            paint.setStrokeWidth(Math.max(getHeight() * 0.13f, 2f));
            float pad = paint.getStrokeWidth();
            float w = getWidth() - pad * 2f;
            float top = pad + getHeight() * 0.08f;
            float bottom = getHeight() - pad - getHeight() * 0.08f;
            float mid = (top + bottom) / 2f;
            // M as a refresh waveform: up, down to centre, up, down.
            float[][] pts = {
                    {0f, bottom}, {0.18f, top}, {0.38f, mid + (bottom - mid) * 0.35f},
                    {0.5f, mid}, {0.62f, mid + (bottom - mid) * 0.35f}, {0.82f, top}, {1f, bottom}
            };
            path.reset();
            int total = pts.length - 1;
            float upto = progress * total;
            for (int i = 0; i < pts.length; i++) {
                float x = pad + pts[i][0] * w;
                float y = pts[i][1];
                if (i == 0) { path.moveTo(x, y); continue; }
                if (i <= upto) {
                    path.lineTo(x, y);
                } else {
                    float f = upto - (i - 1);
                    if (f > 0f) {
                        float px = pad + pts[i - 1][0] * w;
                        path.lineTo(px + (x - px) * f, pts[i - 1][1] + (y - pts[i - 1][1]) * f);
                    }
                    break;
                }
            }
            canvas.drawPath(path, paint);
        }
    }

    /**
     * Pull-to-refresh wave pill (184x40dp). setPull follows the finger,
     * start spins the wave while refreshing, stop settles and hides.
     * Single pill only; callers reuse the layout one.
     */
    public static class DravionWavePill extends View {
        private final Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint wave = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private final RectF rect = new RectF();
        private float phase = 0f;
        private float pull = 0f;
        private boolean spinning = false;
        private ValueAnimator animator;
        private String label = "Refreshing apps";

        public DravionWavePill(Context context) { this(context, null); }
        public DravionWavePill(Context context, AttributeSet attrs) {
            super(context, attrs);
            wave.setStyle(Paint.Style.STROKE);
            wave.setStrokeCap(Paint.Cap.ROUND);
            wave.setStrokeJoin(Paint.Join.ROUND);
            text.setTextAlign(Paint.Align.LEFT);
            text.setFakeBoldText(true);
            setContentDescription("Refreshing apps");
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_YES);
        }

        public String getLabel() { return label; }
        public void setLabel(String v) { label = v; invalidate(); }

        public void setPull(float fraction) {
            pull = Math.max(0f, Math.min(1.4f, fraction));
            if (getVisibility() != VISIBLE) setVisibility(VISIBLE);
            setAlpha(Math.max(0f, Math.min(1f, 0.35f + pull * 0.65f)));
            float s = 0.82f + Math.min(pull, 1f) * 0.18f;
            setScaleX(s);
            setScaleY(s);
            setTranslationY(pull * dp(10f));
            phase = pull * 6.28f;
            invalidate();
        }

        public void start() {
            spinning = true;
            setVisibility(VISIBLE);
            animate().alpha(1f).scaleX(1f).scaleY(1f).translationY(dp(10f)).setDuration(160).start();
            if (animator != null) animator.cancel();
            animator = ValueAnimator.ofFloat(0f, 6.28318f);
            animator.setDuration(900);
            animator.setRepeatCount(ValueAnimator.INFINITE);
            animator.setInterpolator(new LinearInterpolator());
            animator.addUpdateListener(a -> {
                phase = (Float) a.getAnimatedValue();
                invalidate();
            });
            animator.start();
        }

        public void stop() { stop(true); }
        public void stop(boolean hide) {
            spinning = false;
            if (animator != null) { animator.cancel(); animator = null; }
            pull = 0f;
            if (hide) {
                animate().alpha(0f).translationY(0f).setDuration(220)
                        .withEndAction(() -> { setVisibility(GONE); setAlpha(1f); }).start();
            } else {
                invalidate();
            }
        }

        @Override
        protected void onDetachedFromWindow() {
            if (animator != null) { animator.cancel(); animator = null; }
            super.onDetachedFromWindow();
        }

        private float dp(float v) { return v * getResources().getDisplayMetrics().density; }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int w = resolveSize((int) dp(184f), widthMeasureSpec);
            int h = resolveSize((int) dp(40f), heightMeasureSpec);
            setMeasuredDimension(w, h);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            int accent = UiKit.accent(getContext());
            boolean dark = UiKit.isDark(getContext());
            bg.setColor(dark ? Color.rgb(0x1E, 0x25, 0x19) : Color.rgb(0xE9, 0xEB, 0xE0));
            bg.setShadowLayer(dp(6f), 0f, dp(2f), Color.argb(50, 0, 0, 0));
            rect.set(dp(2f), dp(2f), getWidth() - dp(2f), getHeight() - dp(2f));
            canvas.drawRoundRect(rect, getHeight() / 2f, getHeight() / 2f, bg);
            bg.clearShadowLayer();
            // Waveform M, fully inside the pill, left of the label.
            wave.setColor(accent);
            wave.setStrokeWidth(dp(2.6f));
            float cx = dp(24f);
            float cy = getHeight() / 2f;
            float amp = dp(7f) * (spinning
                    ? 0.75f + 0.25f * (float) Math.sin(phase)
                    : Math.max(0.25f, Math.min(1f, pull)));
            path.reset();
            int steps = 28;
            for (int i = 0; i <= steps; i++) {
                float t = (float) i / steps;
                float x = cx - dp(11f) + t * dp(22f);
                // Two humps make the M silhouette while still reading as a wave.
                float y = cy - amp * (float) Math.sin(t * Math.PI * 2.0 + phase)
                        * (0.55f + 0.45f * (float) Math.sin(t * Math.PI));
                if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
            }
            canvas.drawPath(path, wave);
            text.setColor(dark ? Color.rgb(0xE9, 0xEF, 0xE0) : Color.rgb(0x17, 0x1C, 0x11));
            text.setTextSize(dp(13f));
            float ty = cy - (text.descent() + text.ascent()) / 2f;
            canvas.drawText(label, dp(44f), ty, text);
        }
    }

    /** HSV colour wheel: angle = hue, radius = saturation. Value comes from the slider. */
    public static class ColorWheelView extends View {
        public interface OnColorChanged { void onColorChanged(float hue, float saturation); }

        private float hue = 90f;
        private float saturation = 0.9f;
        private float value = 1f;
        private OnColorChanged onColorChanged;

        private final Paint wheelPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint satPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint ringPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint thumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        public ColorWheelView(Context context) { this(context, null); }
        public ColorWheelView(Context context, AttributeSet attrs) {
            super(context, attrs);
            ringPaint.setStyle(Paint.Style.STROKE);
            ringPaint.setColor(Color.WHITE);
        }

        public float getHue() { return hue; }
        public void setHue(float v) { hue = ((v % 360f) + 360f) % 360f; invalidate(); }
        public float getSaturation() { return saturation; }
        public void setSaturation(float v) {
            saturation = Math.max(0f, Math.min(1f, v));
            invalidate();
        }
        public float getValue() { return value; }
        public void setValue(float v) { value = Math.max(0f, Math.min(1f, v)); invalidate(); }
        public OnColorChanged getOnColorChanged() { return onColorChanged; }
        public void setOnColorChanged(OnColorChanged l) { onColorChanged = l; }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int size = Math.min(
                    resolveSize((int) (240 * getResources().getDisplayMetrics().density), widthMeasureSpec),
                    resolveSize((int) (240 * getResources().getDisplayMetrics().density), heightMeasureSpec));
            setMeasuredDimension(size, size);
        }

        private float radius() {
            return Math.min(getWidth(), getHeight()) / 2f
                    - 14f * getResources().getDisplayMetrics().density;
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float cx = getWidth() / 2f;
            float cy = getHeight() / 2f;
            float r = radius();
            if (r <= 0f) return;
            int[] hues = new int[13];
            for (int i = 0; i < 13; i++) {
                hues[i] = Color.HSVToColor(new float[]{(i * 30f) % 360f, 1f, Math.max(value, 0.25f)});
            }
            wheelPaint.setShader(new SweepGradient(cx, cy, hues, null));
            canvas.drawCircle(cx, cy, r, wheelPaint);
            // White centre fading out = saturation.
            satPaint.setShader(new RadialGradient(cx, cy, r,
                    new int[]{Color.argb(255, 255, 255, 255), Color.argb(0, 255, 255, 255)},
                    new float[]{0f, 1f}, Shader.TileMode.CLAMP));
            canvas.drawCircle(cx, cy, r, satPaint);
            if (value < 1f) {
                satPaint.setShader(null);
                satPaint.setColor(Color.argb((int) ((1f - value) * 255), 0, 0, 0));
                canvas.drawCircle(cx, cy, r, satPaint);
            }
            double ang = Math.toRadians(hue);
            float tx = cx + (float) (Math.cos(ang) * saturation * r);
            float ty = cy + (float) (Math.sin(ang) * saturation * r);
            float tr = 13f * getResources().getDisplayMetrics().density;
            thumbPaint.setColor(Color.HSVToColor(new float[]{hue, saturation, value}));
            thumbPaint.setShadowLayer(6f, 0f, 2f, Color.argb(90, 0, 0, 0));
            canvas.drawCircle(tx, ty, tr, thumbPaint);
            thumbPaint.clearShadowLayer();
            ringPaint.setStrokeWidth(3f * getResources().getDisplayMetrics().density);
            canvas.drawCircle(tx, ty, tr, ringPaint);
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            switch (event.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                case MotionEvent.ACTION_MOVE: {
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                    float cx = getWidth() / 2f;
                    float cy = getHeight() / 2f;
                    float r = radius();
                    float dx = event.getX() - cx;
                    float dy = event.getY() - cy;
                    setHue((float) Math.toDegrees(Math.atan2(dy, dx)));
                    setSaturation((float) Math.max(0.0, Math.min(1.0, Math.hypot(dx, dy) / r)));
                    if (onColorChanged != null) onColorChanged.onColorChanged(hue, saturation);
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                    performClick();
                    return true;
                default:
                    return super.onTouchEvent(event);
            }
        }

        @Override
        public boolean performClick() { return super.performClick(); }
    }

    /** Horizontal gradient slider (brightness / alpha) with an inside-circle thumb. */
    public static class ColorSliderView extends View {
        public interface OnFractionChanged { void onFractionChanged(float fraction); }

        private float fraction = 1f;
        private int startColor = Color.BLACK;
        private int endColor = Color.WHITE;
        private OnFractionChanged onFractionChanged;
        private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint thumb = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();

        public ColorSliderView(Context context) { this(context, null); }
        public ColorSliderView(Context context, AttributeSet attrs) {
            super(context, attrs);
            ring.setStyle(Paint.Style.STROKE);
            ring.setColor(Color.WHITE);
        }

        public float getFraction() { return fraction; }
        public void setFraction(float v) {
            fraction = Math.max(0f, Math.min(1f, v));
            invalidate();
        }
        public int getStartColor() { return startColor; }
        public void setStartColor(int v) { startColor = v; invalidate(); }
        public int getEndColor() { return endColor; }
        public void setEndColor(int v) { endColor = v; invalidate(); }
        public OnFractionChanged getOnFractionChanged() { return onFractionChanged; }
        public void setOnFractionChanged(OnFractionChanged l) { onFractionChanged = l; }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            setMeasuredDimension(
                    resolveSize((int) (280 * getResources().getDisplayMetrics().density), widthMeasureSpec),
                    resolveSize((int) (48 * getResources().getDisplayMetrics().density), heightMeasureSpec));
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float density = getResources().getDisplayMetrics().density;
            float h = 34f * density;
            float top = (getHeight() - h) / 2f;
            rect.set(0f, top, getWidth(), top + h);
            track.setShader(new android.graphics.LinearGradient(
                    0f, 0f, getWidth(), 0f, startColor, endColor, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rect, h / 2f, h / 2f, track);
            float r = h / 2f - 3f * density;
            float cx = (r + 3f * density)
                    + fraction * (getWidth() - 2f * (r + 3f * density));
            thumb.setColor(blend(startColor, endColor, fraction));
            thumb.setShadowLayer(5f, 0f, 1f, Color.argb(80, 0, 0, 0));
            canvas.drawCircle(cx, getHeight() / 2f, r, thumb);
            thumb.clearShadowLayer();
            ring.setStrokeWidth(3f * density);
            canvas.drawCircle(cx, getHeight() / 2f, r, ring);
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            switch (event.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                case MotionEvent.ACTION_MOVE: {
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                    setFraction(event.getX() / Math.max(getWidth(), 1));
                    if (onFractionChanged != null) onFractionChanged.onFractionChanged(fraction);
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                    performClick();
                    return true;
                default:
                    return super.onTouchEvent(event);
            }
        }

        @Override
        public boolean performClick() { return super.performClick(); }

        public static int blend(int a, int b, float f) {
            return Color.rgb(
                    channel(Color.red(a), Color.red(b), f),
                    channel(Color.green(a), Color.green(b), f),
                    channel(Color.blue(a), Color.blue(b), f));
        }

        private static int channel(int x, int y, float f) {
            return Math.max(0, Math.min(255, (int) (x + (y - x) * f)));
        }
    }
}
