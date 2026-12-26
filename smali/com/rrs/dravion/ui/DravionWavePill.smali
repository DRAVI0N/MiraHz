.class public final Lcom/rrs/dravion/ui/DravionWavePill;
.super Landroid/view/View;
.source "DravionWavePill.java"
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;

# Fix171: waveform refresh pill (original code, reference-video
# inspiration only). Fully rounded pill centred below the header
# card: short MiraHz-style waveform left of "Refreshing apps".
# Pulling draws the wave in step with the finger (setPullProgress),
# loading loops the draw smoothly (startLoading), done shows a
# tick (showTick) before DravionPullRefresh fades it out and
# collapses the list space it reserved, so it never covers a row.
# Colours come from the app theme/accent only: pill surface is
# drCard accent-mapped like every card (Light pale sage, Dark
# dark raised, AMOLED #0C0C0C on true-black page), text is
# colorOnBackground, wave/tick is the accent primary (green with
# the olive identity, follows preset/custom/dynamic accent).
# No shadow in Dark/AMOLED (elevation 0); Light gets a soft 2dp
# elevation when Motion shadows are on. System animator duration
# scale is respected: ValueAnimator frame time is scaled by the
# system, and scale 0 shows the full wave/tick with no loop.

.field private wavePaint:Landroid/graphics/Paint;
.field private textPaint:Landroid/graphics/Paint;
.field private density:F
.field private state:I
.field private progress:F
.field private animator:Landroid/animation/ValueAnimator;
.field private xs:[F
.field private ys:[F
.field private drawX:F
.field private drawW:F
.field private drawCY:F
.field private drawAmp:F

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionWavePill;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionWavePill;->init()V
    return-void
.end method

.method private init()V
    .registers 6
    :try_start
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->density:F
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->wavePaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->textPaint:Landroid/graphics/Paint;
    # waveform points (x fraction, y in amplitude units):
    # flat, peak, valley, peak, settle flat -- logo-like M wave
    const/4 v0, 0x7
    new-array v0, v0, [F
    const/4 v1, 0x0
    int-to-float v2, v1
    aput v2, v0, v1
    const v2, 0x3e23d70a
    const/4 v1, 0x1
    aput v2, v0, v1
    const v2, 0x3eae147b
    const/4 v1, 0x2
    aput v2, v0, v1
    const v2, 0x3f051eb8
    const/4 v1, 0x3
    aput v2, v0, v1
    const v2, 0x3f333333
    const/4 v1, 0x4
    aput v2, v0, v1
    const v2, 0x3f5c28f6
    const/4 v1, 0x5
    aput v2, v0, v1
    const/high16 v2, 0x3f800000
    const/4 v1, 0x6
    aput v2, v0, v1
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->xs:[F
    const/4 v0, 0x7
    new-array v0, v0, [F
    const v2, 0x3e19999a
    const/4 v1, 0x0
    aput v2, v0, v1
    const v2, -0x3f59999a
    const/4 v1, 0x1
    aput v2, v0, v1
    const v2, 0x3f400000
    const/4 v1, 0x2
    aput v2, v0, v1
    const v2, -0x3f59999a
    const/4 v1, 0x3
    aput v2, v0, v1
    const v2, 0x3eb33333
    const/4 v1, 0x4
    aput v2, v0, v1
    const v2, 0x3e19999a
    const/4 v1, 0x5
    aput v2, v0, v1
    const v2, 0x3e19999a
    const/4 v1, 0x6
    aput v2, v0, v1
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->ys:[F
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V
    const-string v0, "Refreshing apps"
    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Landroid/view/View;->setAccessibilityLiveRegion(I)V
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionWavePill;->refreshColors()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

# System animator duration scale (1 = normal, 0 = animations off).
.method public static animScale(Landroid/content/Context;)F
    .registers 5
    const/high16 v0, 0x3f800000
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "animator_duration_scale"
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/high16 v0, 0x3f800000
    :done
    return v0
.end method

.method private dpF(F)F
    .registers 3
    iget v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->density:F
    mul-float/2addr v0, p1
    return v0
.end method

.method public refreshColors()V
    .registers 9
    :try_start
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :done_try
    # pill surface: drCard, accent-mapped like every card surface
    const-string v1, "drCard"
    const/4 v2, 0x0
    const v3, -0x1a1611
    invoke-static {v0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v1
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v1
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v3, 0x41a00000
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v3
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    # shadow: Light only, and only when Motion shadows are on;
    # Dark/AMOLED elevation 0 (no shadow, raised surface only)
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    const/4 v2, 0x0
    int-to-float v2, v2
    if-nez v1, :elev_apply
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :elev_apply
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->shadowLevel(Landroid/content/Context;)I
    move-result v1
    if-eqz v1, :elev_apply
    const/4 v2, 0x2
    int-to-float v2, v2
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v2
    :elev_apply
    invoke-virtual {p0, v2}, Landroid/view/View;->setElevation(F)V
    const/4 v1, 0x0
    int-to-float v1, v1
    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationZ(F)V
    # wave/tick: accent primary
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionWavePill;->wavePaint:Landroid/graphics/Paint;
    if-eqz v1, :text
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V
    const v2, 0x400ccccd
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v2
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    :text
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionWavePill;->textPaint:Landroid/graphics/Paint;
    if-eqz v1, :done_try
    const-string v2, "colorOnBackground"
    const/4 v3, 0x0
    const v4, -0x1
    invoke-static {v0, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->scaledDensity:F
    const/high16 v3, 0x41500000
    mul-float/2addr v2, v3
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V
    const/4 v2, 0x0
    const/16 v3, 0x258
    invoke-static {v0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->font(Landroid/content/Context;ZI)Landroid/graphics/Typeface;
    move-result-object v2
    if-eqz v2, :done_try
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    return-void
.end method

.method private cancelAnimator()V
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->animator:Landroid/animation/ValueAnimator;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->animator:Landroid/animation/ValueAnimator;
    :done
    return-void
.end method

.method private clamp01(F)F
    .registers 4
    const/4 v0, 0x0
    int-to-float v0, v0
    cmpl-float v1, p1, v0
    if-gez v1, :high
    return v0
    :high
    const/high16 v0, 0x3f800000
    cmpl-float v1, p1, v0
    if-lez v1, :ok
    return v0
    :ok
    return p1
.end method

# Pulling: wave draws in step with the finger.
.method public setPullProgress(F)V
    .registers 3
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionWavePill;->cancelAnimator()V
    const/4 v0, 0x0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->state:I
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result p1
    iput p1, p0, Lcom/rrs/dravion/ui/DravionWavePill;->progress:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    return-void
.end method

# Loading: wave draw loops smoothly (draw, brief hold, restart).
.method public startLoading()V
    .registers 8
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionWavePill;->cancelAnimator()V
    const/4 v0, 0x1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->state:I
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionWavePill;->animScale(Landroid/content/Context;)F
    move-result v0
    const/4 v1, 0x0
    int-to-float v1, v1
    cmpl-float v2, v0, v1
    if-gtz v2, :animate
    # animations off: full wave, static
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->progress:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    return-void
    :animate
    const/4 v0, 0x2
    new-array v0, v0, [F
    const/4 v1, 0x0
    int-to-float v2, v1
    aput v2, v0, v1
    const/high16 v2, 0x3f800000
    const/4 v1, 0x1
    aput v2, v0, v1
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->animator:Landroid/animation/ValueAnimator;
    const-wide/16 v1, 0x47e
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V
    new-instance v1, Landroid/view/animation/LinearInterpolator;
    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

# Done: tick draws briefly, then the caller fades the pill out.
.method public showTick()V
    .registers 8
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionWavePill;->cancelAnimator()V
    const/4 v0, 0x2
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->state:I
    const-string v0, "Updated"
    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionWavePill;->animScale(Landroid/content/Context;)F
    move-result v0
    const/4 v1, 0x0
    int-to-float v1, v1
    cmpl-float v2, v0, v1
    if-gtz v2, :animate
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->progress:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    return-void
    :animate
    const/4 v0, 0x2
    new-array v0, v0, [F
    const/4 v1, 0x0
    int-to-float v2, v1
    aput v2, v0, v1
    const/high16 v2, 0x3f800000
    const/4 v1, 0x1
    aput v2, v0, v1
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->animator:Landroid/animation/ValueAnimator;
    const-wide/16 v1, 0x118
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

# Failure: full wave, no tick, caller fades out.
.method public showStaticFull()V
    .registers 3
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionWavePill;->cancelAnimator()V
    const/4 v0, 0x0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->state:I
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->progress:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    return-void
.end method

.method public hidePill()V
    .registers 3
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionWavePill;->cancelAnimator()V
    const/4 v0, 0x0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->state:I
    int-to-float v1, v0
    iput v1, p0, Lcom/rrs/dravion/ui/DravionWavePill;->progress:F
    const/high16 v1, 0x3f800000
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V
    const/4 v1, 0x0
    int-to-float v1, v1
    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V
    const/16 v1, 0x8
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5
    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F
    move-result v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionWavePill;->state:I
    const/4 v2, 0x1
    if-ne v1, v2, :store
    # loading: draw in first 80% of the loop, hold full wave
    const v1, 0x3fa00000
    mul-float/2addr v0, v1
    :store
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionWavePill;->progress:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :done
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionWavePill;->cancelAnimator()V
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V
    return-void
.end method

.method protected onMeasure(II)V
    .registers 8
    :try_start
    const/high16 v0, 0x43380000
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v0
    float-to-int v0, v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionWavePill;->textPaint:Landroid/graphics/Paint;
    if-eqz v1, :width_ready
    const-string v2, "Refreshing apps"
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F
    move-result v1
    const/high16 v2, 0x42b40000
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v2
    add-float/2addr v1, v2
    float-to-int v1, v1
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I
    move-result v0
    :width_ready
    invoke-static {v0, p1}, Landroid/view/View;->resolveSize(II)I
    move-result v0
    const/high16 v1, 0x42200000
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v1
    float-to-int v1, v1
    invoke-static {v1, p2}, Landroid/view/View;->resolveSize(II)I
    move-result v1
    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setMeasuredDimension(II)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V
    :done
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-super {v0, v1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
    if-eqz v1, :done
    :try_start
    # Fix172: clip wave + tick + text to the rounded pill
    # bounds so nothing paints outside the pill.
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I
    new-instance v2, Landroid/graphics/Path;
    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I
    move-result v3
    int-to-float v3, v3
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I
    move-result v4
    int-to-float v4, v4
    const/4 v5, 0x0
    int-to-float v5, v5
    new-instance v6, Landroid/graphics/RectF;
    invoke-direct {v6, v5, v5, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v3, 0x41a00000
    invoke-direct {v0, v3}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v3
    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual {v2, v6, v3, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I
    move-result v3
    if-lez v2, :done_try
    if-lez v3, :done_try
    int-to-float v3, v3
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    iput v3, v0, Lcom/rrs/dravion/ui/DravionWavePill;->drawCY:F
    const/high16 v4, 0x41900000
    invoke-direct {v0, v4}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v4
    iput v4, v0, Lcom/rrs/dravion/ui/DravionWavePill;->drawX:F
    const/high16 v4, 0x42100000
    invoke-direct {v0, v4}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v4
    iput v4, v0, Lcom/rrs/dravion/ui/DravionWavePill;->drawW:F
    const/high16 v4, 0x40c00000
    invoke-direct {v0, v4}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v4
    iput v4, v0, Lcom/rrs/dravion/ui/DravionWavePill;->drawAmp:F
    iget v7, v0, Lcom/rrs/dravion/ui/DravionWavePill;->state:I
    const/4 v8, 0x2
    if-eq v7, v8, :tick
    # ---- waveform segments, each clipped by pull/loop progress ----
    # points: (0,.10) (.16,-.85) (.34,.75) (.52,-.85) (.70,.35)
    #         (.86,.10) (1,.10)
    iget v7, v0, Lcom/rrs/dravion/ui/DravionWavePill;->progress:F
    move-object v1, v1
    const/4 v2, 0x0
    int-to-float v2, v2
    const v3, 0x3dcccccd
    const v4, 0x3e23d70a
    const v5, -0x3f59999a
    move v6, v7
    const v8, 0x3e23d70a
    div-float/2addr v6, v8
    invoke-direct {v0, v6}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result v6
    move-object/from16 v1, p1
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionWavePill;->drawSeg(Landroid/graphics/Canvas;FFFFF)V
    const v2, 0x3e23d70a
    const v3, -0x3f59999a
    const v4, 0x3eae147b
    const v5, 0x3f400000
    move v6, v7
    const v8, 0x3e23d70a
    sub-float/2addr v6, v8
    const v8, 0x3e3851ec
    div-float/2addr v6, v8
    invoke-direct {v0, v6}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result v6
    move-object/from16 v1, p1
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionWavePill;->drawSeg(Landroid/graphics/Canvas;FFFFF)V
    const v2, 0x3eae147b
    const v3, 0x3f400000
    const v4, 0x3f051eb8
    const v5, -0x3f59999a
    move v6, v7
    const v8, 0x3eae147b
    sub-float/2addr v6, v8
    const v8, 0x3e3851ec
    div-float/2addr v6, v8
    invoke-direct {v0, v6}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result v6
    move-object/from16 v1, p1
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionWavePill;->drawSeg(Landroid/graphics/Canvas;FFFFF)V
    const v2, 0x3f051eb8
    const v3, -0x3f59999a
    const v4, 0x3f333333
    const v5, 0x3eb33333
    move v6, v7
    const v8, 0x3f051eb8
    sub-float/2addr v6, v8
    const v8, 0x3e3851ec
    div-float/2addr v6, v8
    invoke-direct {v0, v6}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result v6
    move-object/from16 v1, p1
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionWavePill;->drawSeg(Landroid/graphics/Canvas;FFFFF)V
    const v2, 0x3f333333
    const v3, 0x3eb33333
    const v4, 0x3f5c28f6
    const v5, 0x3dcccccd
    move v6, v7
    const v8, 0x3f333333
    sub-float/2addr v6, v8
    const v8, 0x3e23d70a
    div-float/2addr v6, v8
    invoke-direct {v0, v6}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result v6
    move-object/from16 v1, p1
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionWavePill;->drawSeg(Landroid/graphics/Canvas;FFFFF)V
    const v2, 0x3f5c28f6
    const v3, 0x3dcccccd
    const/high16 v4, 0x3f800000
    const v5, 0x3dcccccd
    move v6, v7
    const v8, 0x3f5c28f6
    sub-float/2addr v6, v8
    const v8, 0x3e0f5c29
    div-float/2addr v6, v8
    invoke-direct {v0, v6}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result v6
    move-object/from16 v1, p1
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionWavePill;->drawSeg(Landroid/graphics/Canvas;FFFFF)V
    goto :text
    :tick
    # ---- tick: A (.18,.05) B (.42,.72) C (.88,-.78) ----
    iget v7, v0, Lcom/rrs/dravion/ui/DravionWavePill;->progress:F
    const v2, 0x3e3851ec
    const v3, 0x3da3d70a
    const v4, 0x3ed70a3d
    const v5, 0x3f3851ec
    move v6, v7
    const v8, 0x3ecccccd
    div-float/2addr v6, v8
    invoke-direct {v0, v6}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result v6
    move-object/from16 v1, p1
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionWavePill;->drawSeg(Landroid/graphics/Canvas;FFFFF)V
    const v2, 0x3ed70a3d
    const v3, 0x3f3851ec
    const v4, 0x3f6147ae
    const v5, -0x3f47ae14
    move v6, v7
    const v8, 0x3ecccccd
    sub-float/2addr v6, v8
    const v8, 0x3f19999a
    div-float/2addr v6, v8
    invoke-direct {v0, v6}, Lcom/rrs/dravion/ui/DravionWavePill;->clamp01(F)F
    move-result v6
    move-object/from16 v1, p1
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionWavePill;->drawSeg(Landroid/graphics/Canvas;FFFFF)V
    :text
    iget-object v7, v0, Lcom/rrs/dravion/ui/DravionWavePill;->textPaint:Landroid/graphics/Paint;
    if-eqz v7, :done_try
    iget v4, v0, Lcom/rrs/dravion/ui/DravionWavePill;->drawX:F
    iget v5, v0, Lcom/rrs/dravion/ui/DravionWavePill;->drawW:F
    add-float/2addr v4, v5
    const/high16 v5, 0x41200000
    invoke-direct {v0, v5}, Lcom/rrs/dravion/ui/DravionWavePill;->dpF(F)F
    move-result v5
    add-float/2addr v4, v5
    iget v3, v0, Lcom/rrs/dravion/ui/DravionWavePill;->drawCY:F
    invoke-virtual {v7}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;
    move-result-object v5
    iget v6, v5, Landroid/graphics/Paint$FontMetrics;->ascent:F
    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->descent:F
    add-float/2addr v5, v6
    const/high16 v6, 0x40000000
    div-float/2addr v5, v6
    sub-float/2addr v3, v5
    iget v5, v0, Lcom/rrs/dravion/ui/DravionWavePill;->state:I
    const/4 v6, 0x2
    if-ne v5, v6, :text_refreshing
    const-string v5, "Updated"
    goto :text_draw
    :text_refreshing
    const-string v5, "Refreshing apps"
    :text_draw
    move-object/from16 v1, p1
    invoke-virtual {v1, v5, v4, v3, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :done_try
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v2
    :done
    return-void
.end method

# Draw one wave/tick segment (fractions of the wave box),
# clipped to fraction t of the segment. Range invoke for
# drawLine (6 registers).
.method private drawSeg(Landroid/graphics/Canvas;FFFFF)V
    .registers 14
    const/4 v0, 0x0
    int-to-float v0, v0
    cmpl-float v1, p6, v0
    if-lez v1, :done
    if-eqz p1, :done
    iget-object v6, p0, Lcom/rrs/dravion/ui/DravionWavePill;->wavePaint:Landroid/graphics/Paint;
    if-eqz v6, :done
    # end fractions: v0 = x0 + t*(x1-x0), v1 = y0 + t*(y1-y0)
    sub-float v0, p4, p2
    mul-float/2addr v0, p6
    add-float/2addr v0, p2
    sub-float v1, p5, p3
    mul-float/2addr v1, p6
    add-float/2addr v1, p3
    # px: start (v2,v3), end (v4,v5), paint v6, canvas v1-shifted
    iget v2, p0, Lcom/rrs/dravion/ui/DravionWavePill;->drawW:F
    mul-float v2, p2, v2
    iget v3, p0, Lcom/rrs/dravion/ui/DravionWavePill;->drawX:F
    add-float/2addr v2, v3
    iget v3, p0, Lcom/rrs/dravion/ui/DravionWavePill;->drawAmp:F
    mul-float v3, p3, v3
    iget v4, p0, Lcom/rrs/dravion/ui/DravionWavePill;->drawCY:F
    add-float/2addr v3, v4
    iget v4, p0, Lcom/rrs/dravion/ui/DravionWavePill;->drawW:F
    mul-float/2addr v4, v0
    iget v5, p0, Lcom/rrs/dravion/ui/DravionWavePill;->drawX:F
    add-float/2addr v4, v5
    iget v5, p0, Lcom/rrs/dravion/ui/DravionWavePill;->drawAmp:F
    mul-float/2addr v5, v1
    iget v1, p0, Lcom/rrs/dravion/ui/DravionWavePill;->drawCY:F
    add-float/2addr v5, v1
    move-object v1, p1
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    :done
    return-void
.end method
