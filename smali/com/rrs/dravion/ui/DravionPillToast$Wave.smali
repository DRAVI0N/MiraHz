.class public Lcom/rrs/dravion/ui/DravionPillToast$Wave;
.super Landroid/view/View;
.source "DravionPillToast.java"
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;

# Fix218: M waveform chhota, pill ke andar poora fit.
# Peak -0.85f sahi bits (Fix217 me galat bits = -5.2f, M
# pill ke upar overflow hota tha). Animation slow ek baar
# (1600ms, pehle 80% draw phir hold), repeat loop nahi.
# Inset 2dp + amp height*0.30, stroke kata nahi.
# animator_duration_scale 0 ho to full wave static.

.field private paint:Landroid/graphics/Paint;
.field private density:F
.field private animator:Landroid/animation/ValueAnimator;
.field private progress:F
.field private drawX:F
.field private drawW:F
.field private drawCY:F
.field private drawAmp:F

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    :try_start
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->density:F
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    iget v1, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->density:F
    const v0, 0x400ccccd
    mul-float/2addr v0, v1
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->paint:Landroid/graphics/Paint;
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private cancelAnimator217()V
    .locals 1
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->animator:Landroid/animation/ValueAnimator;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->animator:Landroid/animation/ValueAnimator;
    :done
    return-void
.end method

.method private clamp01(F)F
    .locals 2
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

.method protected onAttachedToWindow()V
    .locals 4
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V
    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->cancelAnimator217()V
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "animator_duration_scale"
    const/high16 v2, 0x3f800000
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F
    move-result v0
    const/4 v1, 0x0
    int-to-float v1, v1
    cmpl-float v2, v0, v1
    if-gtz v2, :animate
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->progress:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    goto :done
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
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->animator:Landroid/animation/ValueAnimator;
    const-wide/16 v1, 0x640
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    # Fix218: ek baar slow draw, phir hold, repeat loop nahi
    new-instance v1, Landroid/view/animation/LinearInterpolator;
    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->progress:F
    :done
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->cancelAnimator217()V
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2
    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F
    move-result v0
    const v1, 0x3fa00000
    mul-float/2addr v0, v1
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->clamp01(F)F
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->progress:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :done
    return-void
.end method

.method private drawSeg217(Landroid/graphics/Canvas;FFFFF)V
    .registers 14
    const/4 v0, 0x0
    int-to-float v0, v0
    cmpl-float v1, p6, v0
    if-lez v1, :done
    if-eqz p1, :done
    iget-object v6, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->paint:Landroid/graphics/Paint;
    if-eqz v6, :done
    sub-float v0, p4, p2
    mul-float/2addr v0, p6
    add-float/2addr v0, p2
    sub-float v1, p5, p3
    mul-float/2addr v1, p6
    add-float/2addr v1, p3
    iget v2, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawW:F
    mul-float v2, p2, v2
    iget v3, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawX:F
    add-float/2addr v2, v3
    iget v3, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawAmp:F
    mul-float v3, p3, v3
    iget v4, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawCY:F
    add-float/2addr v3, v4
    iget v4, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawW:F
    mul-float/2addr v4, v0
    iget v5, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawX:F
    add-float/2addr v4, v5
    iget v5, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawAmp:F
    mul-float/2addr v5, v1
    iget v1, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawCY:F
    add-float/2addr v5, v1
    move-object v1, p1
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    :done
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
    if-eqz p1, :done
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->paint:Landroid/graphics/Paint;
    if-eqz v0, :done
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v1
    if-lez v1, :done
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I
    move-result v2
    if-lez v2, :done
    int-to-float v1, v1
    int-to-float v2, v2
    iget v3, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->density:F
    const/high16 v4, 0x40000000
    mul-float v3, v4, v3
    iput v3, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawX:F
    mul-float v4, v3, v4
    sub-float v4, v1, v4
    iput v4, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawW:F
    const/high16 v3, 0x40000000
    div-float v3, v2, v3
    iput v3, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawCY:F
    const v3, 0x3e99999a
    mul-float v3, v2, v3
    iput v3, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawAmp:F
    iget v7, p0, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->progress:F
    move-object v0, p0
    move-object v1, p1
    const/4 v2, 0x0
    int-to-float v2, v2
    const v3, 0x3dcccccd
    const v4, 0x3e23d70a
    const v5, -0x40a66666    # -0.85f
    move v6, v7
    const v8, 0x3e23d70a
    div-float/2addr v6, v8
    invoke-direct {p0, v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->clamp01(F)F
    move-result v6
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawSeg217(Landroid/graphics/Canvas;FFFFF)V
    move-object v1, p1
    const v2, 0x3e23d70a
    const v3, -0x40a66666    # -0.85f
    const v4, 0x3eae147b
    const/high16 v5, 0x3f400000
    move v6, v7
    const v8, 0x3e23d70a
    sub-float/2addr v6, v8
    const v8, 0x3e3851ec
    div-float/2addr v6, v8
    invoke-direct {p0, v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->clamp01(F)F
    move-result v6
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawSeg217(Landroid/graphics/Canvas;FFFFF)V
    move-object v1, p1
    const v2, 0x3eae147b
    const/high16 v3, 0x3f400000
    const v4, 0x3f051eb8
    const v5, -0x40a66666    # -0.85f
    move v6, v7
    const v8, 0x3eae147b
    sub-float/2addr v6, v8
    const v8, 0x3e3851ec
    div-float/2addr v6, v8
    invoke-direct {p0, v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->clamp01(F)F
    move-result v6
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawSeg217(Landroid/graphics/Canvas;FFFFF)V
    move-object v1, p1
    const v2, 0x3f051eb8
    const v3, -0x40a66666    # -0.85f
    const v4, 0x3f333333
    const v5, 0x3eb33333
    move v6, v7
    const v8, 0x3f051eb8
    sub-float/2addr v6, v8
    const v8, 0x3e3851ec
    div-float/2addr v6, v8
    invoke-direct {p0, v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->clamp01(F)F
    move-result v6
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawSeg217(Landroid/graphics/Canvas;FFFFF)V
    move-object v1, p1
    const v2, 0x3f333333
    const v3, 0x3eb33333
    const v4, 0x3f5c28f6
    const v5, 0x3dcccccd
    move v6, v7
    const v8, 0x3f333333
    sub-float/2addr v6, v8
    const v8, 0x3e23d70a
    div-float/2addr v6, v8
    invoke-direct {p0, v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->clamp01(F)F
    move-result v6
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawSeg217(Landroid/graphics/Canvas;FFFFF)V
    move-object v1, p1
    const v2, 0x3f5c28f6
    const v3, 0x3dcccccd
    const/high16 v4, 0x3f800000
    const v5, 0x3dcccccd
    move v6, v7
    const v8, 0x3f5c28f6
    sub-float/2addr v6, v8
    const v8, 0x3e0f5c29
    div-float/2addr v6, v8
    invoke-direct {p0, v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->clamp01(F)F
    move-result v6
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;->drawSeg217(Landroid/graphics/Canvas;FFFFF)V
    :done
    return-void
.end method
