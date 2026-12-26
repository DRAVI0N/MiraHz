.class public final Lcom/rrs/dravion/ui/DravionGooeyThumb;
.super Landroid/graphics/drawable/Drawable;
.source "DravionGooeyThumb.java"

# Fix130: original lightweight metaball/gooey switch thumb.
# Fix135: DRAMATIC jelly (user: effect was invisible). Thumb
# elongates +55% mid-travel, squeezes -22% height, big trailing
# blob + bridge merge behind, OvershootInterpolator(2.2) frac
# overshoots past 1 and draw() allows it so landing squash
# (rx shrink / ry grow) + bounce actually shows (was clamped).
# Fill/rim colour morphs off<->on with frac. Duration gooey-
# specific 320/450/550ms by Animation Intensity (Motion OFF=0
# instant, same look). Pure Canvas, original code, no library.
# Thumb intrinsic 38->34dp (radius .46*34=15.6dp, ~11% smaller,
# clear margin inside 40dp track); stretch keeps effect visible.
.field private final paint:Landroid/graphics/Paint;
.field private primary:I
.field private onPrimary:I
.field private offColor:I
.field private outline:I
.field private final sizePx:I
.field private durMs:J
.field private checked:Z
.field private enabledState:Z
.field private alphaValue:I
.field private frac:F
.field private animator:Landroid/animation/ValueAnimator;
.field private final rect:Landroid/graphics/RectF;

.method public constructor <init>(Landroid/content/Context;IIII)V
    .locals 3
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->paint:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->rect:Landroid/graphics/RectF;
    iput p2, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->primary:I
    iput p3, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->onPrimary:I
    iput p4, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->offColor:I
    iput p5, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->outline:I
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->gooeyDuration(Landroid/content/Context;)J
    move-result-wide v0
    iput-wide v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->durMs:J
    const/16 v0, 0x1e
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->sizePx:I
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->frac:F
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->enabledState:Z
    const/16 v0, 0xff
    iput v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->alphaValue:I
    return-void
.end method

.method public refreshColors(IIII)V
    .locals 0
    # Fix133: accent/theme change without recreate updates thumb.
    iput p1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->primary:I
    iput p2, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->onPrimary:I
    iput p3, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->offColor:I
    iput p4, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->outline:I
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public getIntrinsicWidth()I
    .locals 1
    iget v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->sizePx:I
    return v0
.end method

.method public getIntrinsicHeight()I
    .locals 1
    iget v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->sizePx:I
    return v0
.end method

.method public isStateful()Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method

.method setFrac(F)V
    .locals 0
    iput p1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->frac:F
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public setInitial(Z)V
    .locals 1
    # Fix131: seed checked state before install so first state
    # change on page open does not animate spuriously.
    iput-boolean p1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->checked:Z
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->frac:F
    return-void
.end method

.method public refreshDuration(Landroid/content/Context;)V
    .locals 4
    # Fix131: Motion OFF/ON or intensity change without recreate
    # updates duration; 0 = instant, same look/width.
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->gooeyDuration(Landroid/content/Context;)J
    move-result-wide v0
    iput-wide v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->durMs:J
    const-wide/16 v2, 0x0
    cmp-long v3, v0, v2
    if-gtz v3, :done
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->animator:Landroid/animation/ValueAnimator;
    if-eqz v3, :snap
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->cancel()V
    :snap
    const/high16 v3, 0x3f800000
    iput v3, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->frac:F
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    :done
    return-void
.end method

.method protected onStateChange([I)Z
    .locals 7
    const/4 v0, 0x0
    const/4 v6, 0x0
    if-eqz p1, :done
    array-length v1, p1
    const/4 v2, 0x0
    :loop
    if-ge v2, v1, :scanned
    aget v3, p1, v2
    const v4, 0x10100a0
    if-ne v3, v4, :check_enabled
    const/4 v0, 0x1
    goto :next
    :check_enabled
    const v4, 0x101009e
    if-ne v3, v4, :next
    const/4 v6, 0x1
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :scanned
    iget-boolean v1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->enabledState:Z
    if-eq v6, v1, :enabled_same
    iput-boolean v6, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->enabledState:Z
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    :enabled_same
    iget-boolean v1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->checked:Z
    if-eq v0, v1, :done
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->checked:Z
    iget-wide v1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->durMs:J
    const-wide/16 v3, 0x0
    cmp-long v5, v1, v3
    if-gtz v5, :animate
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->frac:F
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    const/4 v0, 0x1
    return v0
    :animate
    :try_anim_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->animator:Landroid/animation/ValueAnimator;
    if-eqz v0, :make
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :make
    const/4 v0, 0x2
    new-array v0, v0, [F
    const/4 v1, 0x0
    # Fix133: rapid re-tap animates from current frac, no jump
    # back to a tiny starting blob.
    iget v2, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->frac:F
    const/high16 v3, 0x3f800000
    cmpg-float v4, v2, v3
    if-lez v4, :frac_from_ok
    move v2, v3
    :frac_from_ok
    aput v2, v0, v1
    const/4 v1, 0x1
    const/high16 v2, 0x3f800000
    aput v2, v0, v1
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->animator:Landroid/animation/ValueAnimator;
    iget-wide v1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->durMs:J
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    new-instance v1, Landroid/view/animation/OvershootInterpolator;
    const v2, 0x400ccccd
    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V
    # Fix133 CRASH: Animator.setInterpolator returns void (was
    # invoked as returning ValueAnimator: NoSuchMethodError on
    # every switch tap, phone log Fix131).
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    new-instance v1, Lcom/rrs/dravion/ui/DravionGooeyThumb$Anim;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionGooeyThumb$Anim;-><init>(Lcom/rrs/dravion/ui/DravionGooeyThumb;)V
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_anim_end
    .catchall {:try_anim_start .. :try_anim_end} :anim_catch
    const/4 v0, 0x1
    return v0
    :anim_catch
    move-exception v0
    # Animation setup failed: snap thumb, never crash the tap.
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->frac:F
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    const/4 v0, 0x1
    return v0
    :done
    const/4 v0, 0x0
    return v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 12
    if-eqz p1, :done
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F
    move-result v1
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F
    move-result v2
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I
    move-result v3
    int-to-float v3, v3
    # Fix133: radius 0.46 of thumb width (was 0.35: small dot).
    const v4, 0x3eeb851f
    mul-float/2addr v3, v4
    iget v4, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->frac:F
    # Fix135: allow overshoot frac>1 (landing squash) / <0.
    const v5, 0x3f933333
    cmpg-float v6, v4, v5
    if-lez v6, :frac_ok
    move v4, v5
    :frac_ok
    const v5, -0x3e19999a
    cmpl-float v6, v4, v5
    if-gez v6, :frac_ok2
    move v4, v5
    :frac_ok2
    # stretch = sin(frac * pi)
    const v5, 0x40490fdb
    mul-float v5, v4, v5
    float-to-double v5, v5
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D
    move-result-wide v5
    double-to-float v5, v5
    iget-boolean v6, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->checked:Z
    const/high16 v7, 0x3f800000
    if-nez v6, :dir_ok
    const v7, -0x40800000
    :dir_ok
    iget-object v8, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->paint:Landroid/graphics/Paint;
    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    # Fix135: fill morphs with travel (t = frac clamped 0..1)
    move v10, v4
    const/high16 v11, 0x3f800000
    cmpg-float v9, v10, v11
    if-lez v9, :fill_t_hi_ok
    move v10, v11
    :fill_t_hi_ok
    const/4 v11, 0x0
    int-to-float v11, v11
    cmpl-float v9, v10, v11
    if-gez v9, :fill_t_ok
    move v10, v11
    :fill_t_ok
    if-eqz v6, :off_fill
    iget v11, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->offColor:I
    iget v9, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->onPrimary:I
    goto :fill_lerp
    :off_fill
    iget v11, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->onPrimary:I
    iget v9, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->offColor:I
    :fill_lerp
    invoke-static {v11, v9, v10}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->lerpColor(IIF)I
    move-result v9
    :fill_ready
    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V
    # Fix133: setColor resets paint alpha; re-apply stored alpha
    # and disabled dimming so thumb is solid unless truly disabled.
    iget v9, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->alphaValue:I
    iget-boolean v10, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->enabledState:Z
    if-nez v10, :alpha_ready
    const/16 v10, 0x96
    if-le v9, v10, :alpha_ready
    move v9, v10
    :alpha_ready
    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAlpha(I)V
    # Fix136: OFF thumb merged into left track edge (ON looked
    # fine). Shift drawing centre inward 3dp (0.1*sizePx) at both
    # ends, interpolating with travel t (v10 was fill t, recompute
    # clamped frac in v9): OFF +3dp, ON -3dp, symmetric gap.
    move v9, v4
    const/high16 v10, 0x3f800000
    cmpg-float v11, v9, v10
    if-lez v11, :inset_hi_ok
    move v9, v10
    :inset_hi_ok
    const/4 v10, 0x0
    int-to-float v10, v10
    cmpl-float v11, v9, v10
    if-gez v11, :inset_lo_ok
    move v9, v10
    :inset_lo_ok
    const/high16 v10, 0x40000000
    mul-float/2addr v9, v10
    if-eqz v6, :inset_off
    const/high16 v10, 0x3f800000
    sub-float v9, v10, v9
    goto :inset_factor
    :inset_off
    const/high16 v10, 0xbf800000
    add-float/2addr v9, v10
    :inset_factor
    iget v10, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->sizePx:I
    int-to-float v10, v10
    const v11, 0x3dcccccd
    mul-float/2addr v10, v11
    mul-float/2addr v9, v10
    add-float/2addr v1, v9
    # trailing blob: behind, shrinks as frac -> 1
    const/high16 v9, 0x3f800000
    sub-float v9, v9, v4
    mul-float v10, v3, v9
    const v11, 0x3ff33333
    mul-float/2addr v10, v11
    mul-float v11, v7, v10
    sub-float v11, v1, v11
    mul-float v10, v3, v9
    const v9, 0x3f59999a
    mul-float/2addr v10, v9
    const/4 v9, 0x0
    int-to-float v9, v9
    cmpl-float v9, v10, v9
    if-lez v9, :main
    invoke-virtual {p1, v11, v2, v10, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    # bridge ellipse between trailing and main
    mul-float v9, v3, v5
    const v10, 0x3f0ccccd
    mul-float/2addr v9, v10
    sub-float v0, v2, v9
    add-float v9, v2, v9
    mul-float v10, v3, v5
    const v7, 0x3fc00000
    mul-float/2addr v10, v7
    sub-float v10, v1, v10
    mul-float v11, v3, v5
    const v7, 0x3fc00000
    mul-float/2addr v11, v7
    add-float v11, v1, v11
    iget-object v7, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->rect:Landroid/graphics/RectF;
    invoke-virtual {v7, v10, v0, v11, v9}, Landroid/graphics/RectF;->set(FFFF)V
    invoke-virtual {p1, v7, v8}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :main
    # main blob ellipse: rx stretched, ry squeezed mid-toggle
    const v9, 0x3f0ccccd
    mul-float v9, v5, v9
    const/high16 v10, 0x3f800000
    add-float/2addr v9, v10
    mul-float v9, v3, v9
    const v10, 0x3e6147ae
    mul-float v10, v5, v10
    const/high16 v11, 0x3f800000
    sub-float v11, v11, v10
    mul-float v11, v3, v11
    sub-float v10, v1, v9
    sub-float v4, v2, v11
    add-float v9, v1, v9
    add-float v11, v2, v11
    iget-object v5, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->rect:Landroid/graphics/RectF;
    invoke-virtual {v5, v10, v4, v9, v11}, Landroid/graphics/RectF;->set(FFFF)V
    invoke-virtual {p1, v5, v8}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    # rim (v10 left, v4 top, v9 right, v11 bottom preserved)
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    iget v1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->frac:F
    const/high16 v2, 0x3f800000
    cmpg-float v3, v1, v2
    if-lez v3, :rim_t_hi_ok
    move v1, v2
    :rim_t_hi_ok
    const/4 v2, 0x0
    int-to-float v2, v2
    cmpl-float v3, v1, v2
    if-gez v3, :rim_t_ok
    move v1, v2
    :rim_t_ok
    if-eqz v6, :off_rim
    iget v2, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->outline:I
    iget v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->primary:I
    goto :rim_lerp
    :off_rim
    iget v2, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->primary:I
    iget v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->outline:I
    :rim_lerp
    invoke-static {v2, v0, v1}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->lerpColor(IIF)I
    move-result v0
    :rim_ready
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V
    iget v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->alphaValue:I
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setAlpha(I)V
    const v0, 0x40400000
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->rect:Landroid/graphics/RectF;
    invoke-virtual {p1, v0, v8}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :done
    return-void
.end method


.method private static gooeyDuration(Landroid/content/Context;)J
    .locals 4
    # Fix135: jelly needs time to read: Low 160->320ms,
    # Medium 270->450ms, High 380->550ms, Motion OFF stays 0.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->duration(Landroid/content/Context;)J
    move-result-wide v0
    const-wide/16 v2, 0x0
    cmp-long v3, v0, v2
    if-gtz v3, :check_low
    return-wide v0
    :check_low
    const-wide/16 v2, 0xc8
    cmp-long v3, v0, v2
    if-gtz v3, :check_med
    const-wide/16 v0, 0x140
    return-wide v0
    :check_med
    const-wide/16 v2, 0x140
    cmp-long v3, v0, v2
    if-gtz v3, :high
    const-wide/16 v0, 0x1c2
    return-wide v0
    :high
    const-wide/16 v0, 0x226
    return-wide v0
.end method

.method private static lerpColor(IIF)I
    .locals 9
    # Fix135: per-channel colour morph from p0 to p1 by t=p2.
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I
    move-result v0
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I
    move-result v1
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->lerpChan(IIF)I
    move-result v0
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I
    move-result v1
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I
    move-result v2
    invoke-static {v1, v2, p2}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->lerpChan(IIF)I
    move-result v1
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I
    move-result v2
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I
    move-result v3
    invoke-static {v2, v3, p2}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->lerpChan(IIF)I
    move-result v2
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I
    move-result v3
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I
    move-result v4
    invoke-static {v3, v4, p2}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->lerpChan(IIF)I
    move-result v3
    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I
    move-result v0
    return v0
.end method

.method private static lerpChan(IIF)I
    .locals 3
    int-to-float v0, p0
    sub-int v1, p1, p0
    int-to-float v1, v1
    mul-float/2addr v1, p2
    add-float/2addr v0, v1
    invoke-static {v0}, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public setAlpha(I)V
    .locals 0
    iput p1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->alphaValue:I
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb;->paint:Landroid/graphics/Paint;
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)V
    return-void
.end method

.method public getOpacity()I
    .locals 1
    const/4 v0, -0x3
    return v0
.end method
