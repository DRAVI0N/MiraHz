.class public final Lcom/rrs/dravion/ui/DravionDockBg;
.super Landroid/graphics/drawable/Drawable;
.source "DravionDockBg.java"

# Fix136: original dock background (photo inspiration only).
# Rounded dock surface + soft accent GLOW behind selected icon
# (stronger inside, spilling a little OUTSIDE the dock bounds,
# unclipped by root/dock clipChildren=false) + small accent pill
# indicator centred on the dock top edge above the selected tab.
# Pill+glow slide with jelly stretch (OvershootInterpolator);
# duration from DravionMotion (Motion OFF = 0, instant).
.field private final paint:Landroid/graphics/Paint;
.field private final rect:Landroid/graphics/RectF;
.field private dockColor:I
.field private accent:I
.field private final radiusPx:I
.field private final pillWPx:I
.field private final pillHPx:I
.field private final glowRPx:I
.field private final centres:[F
.field private selIndex:I
.field private fracX:F
.field private animator:Landroid/animation/ValueAnimator;
.field private alphaValue:I
.field private dark:Z

.method public constructor <init>(Landroid/content/Context;II)V
    .locals 3
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->paint:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->rect:Landroid/graphics/RectF;
    iput p2, p0, Lcom/rrs/dravion/ui/DravionDockBg;->dockColor:I
    iput p3, p0, Lcom/rrs/dravion/ui/DravionDockBg;->accent:I
    const/16 v0, 0x24
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->radiusPx:I
    const/16 v0, 0x1c
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->pillWPx:I
    const/4 v0, 0x5
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->pillHPx:I
    const/16 v0, 0x34
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->glowRPx:I
    # Fix138: measured icon centres (dock-relative px) from
    # DravionMainUi.updateDock; -1 = not measured yet (fallback).
    const/4 v0, 0x3
    new-array v0, v0, [F
    const/high16 v1, -0x800000
    const/4 v2, 0x0
    aput v1, v0, v2
    const/4 v2, 0x1
    aput v1, v0, v2
    const/4 v2, 0x2
    aput v1, v0, v2
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->centres:[F
    const/16 v0, 0xff
    iput v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->alphaValue:I
    return-void
.end method

.method public setColors(II)V
    .locals 0
    iput p1, p0, Lcom/rrs/dravion/ui/DravionDockBg;->dockColor:I
    iput p2, p0, Lcom/rrs/dravion/ui/DravionDockBg;->accent:I
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public setDark(Z)V
    .locals 0
    iput-boolean p1, p0, Lcom/rrs/dravion/ui/DravionDockBg;->dark:Z
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public setCentres(FFF)V
    .locals 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->centres:[F
    const/4 v1, 0x0
    aput p1, v0, v1
    const/4 v1, 0x1
    aput p2, v0, v1
    const/4 v1, 0x2
    aput p3, v0, v1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method setFracX(F)V
    .locals 0
    iput p1, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public setSelected(IJ)V
    .locals 6
    iget v0, p0, Lcom/rrs/dravion/ui/DravionDockBg;->selIndex:I
    iput p1, p0, Lcom/rrs/dravion/ui/DravionDockBg;->selIndex:I
    const-wide/16 v1, 0x0
    cmp-long v3, p2, v1
    if-gtz v3, :check_same
    # Motion OFF: snap, same look
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionDockBg;->animator:Landroid/animation/ValueAnimator;
    if-eqz v3, :snap
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->cancel()V
    :snap
    int-to-float v3, p1
    iput v3, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
    :check_same
    if-ne v0, p1, :animate
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionDockBg;->animator:Landroid/animation/ValueAnimator;
    if-eqz v3, :snap2
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v3
    if-nez v3, :done
    :snap2
    int-to-float v3, p1
    iput v3, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    :done
    return-void
    :animate
    :try_start
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionDockBg;->animator:Landroid/animation/ValueAnimator;
    if-eqz v3, :make
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->cancel()V
    :make
    const/4 v3, 0x2
    new-array v3, v3, [F
    const/4 v4, 0x0
    iget v5, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    aput v5, v3, v4
    const/4 v4, 0x1
    int-to-float v5, p1
    aput v5, v3, v4
    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v3
    iput-object v3, p0, Lcom/rrs/dravion/ui/DravionDockBg;->animator:Landroid/animation/ValueAnimator;
    invoke-virtual {v3, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    new-instance v4, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct {v4}, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    new-instance v4, Lcom/rrs/dravion/ui/DravionDockBg$Anim;
    invoke-direct {v4, p0}, Lcom/rrs/dravion/ui/DravionDockBg$Anim;-><init>(Lcom/rrs/dravion/ui/DravionDockBg;)V
    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->start()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v3
    int-to-float v3, p1
    iput v3, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 14
    if-eqz p1, :done
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    iget v1, v0, Landroid/graphics/Rect;->left:I
    int-to-float v1, v1
    iget v2, v0, Landroid/graphics/Rect;->top:I
    int-to-float v2, v2
    iget v3, v0, Landroid/graphics/Rect;->right:I
    int-to-float v3, v3
    iget v4, v0, Landroid/graphics/Rect;->bottom:I
    int-to-float v4, v4
    iget-object v5, p0, Lcom/rrs/dravion/ui/DravionDockBg;->paint:Landroid/graphics/Paint;
    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/4 v6, 0x0
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    # dock surface
    iget v6, p0, Lcom/rrs/dravion/ui/DravionDockBg;->dockColor:I
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V
    iget v6, p0, Lcom/rrs/dravion/ui/DravionDockBg;->alphaValue:I
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V
    iget-object v6, p0, Lcom/rrs/dravion/ui/DravionDockBg;->rect:Landroid/graphics/RectF;
    invoke-virtual {v6, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V
    iget v7, p0, Lcom/rrs/dravion/ui/DravionDockBg;->radiusPx:I
    int-to-float v7, v7
    invoke-virtual {p1, v6, v7, v7, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    # Fix138: centre x = piecewise interpolation between MEASURED
    # icon centres by animated fracX (0..2, overshoot extrapolates).
    # Fallback (not measured yet): equal-thirds tab centre.
    iget-object v7, p0, Lcom/rrs/dravion/ui/DravionDockBg;->centres:[F
    const/4 v8, 0x0
    aget v8, v7, v8
    const/4 v9, 0x0
    int-to-float v9, v9
    cmpl-float v10, v8, v9
    if-lez v10, :centre_fallback
    const/4 v9, 0x2
    aget v9, v7, v9
    cmpl-float v10, v9, v8
    if-lez v10, :centre_fallback
    iget v9, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    const/high16 v10, 0x3f800000
    cmpl-float v10, v9, v10
    if-gtz v10, :centre_seg2
    const/4 v10, 0x1
    aget v10, v7, v10
    sub-float/2addr v10, v8
    mul-float/2addr v10, v9
    add-float v7, v8, v10
    goto :centre_done
    :centre_seg2
    const/4 v8, 0x1
    aget v8, v7, v8
    const/4 v10, 0x2
    aget v10, v7, v10
    sub-float/2addr v10, v8
    const/high16 v11, 0x3f800000
    sub-float v9, v9, v11
    mul-float/2addr v10, v9
    add-float v7, v8, v10
    goto :centre_done
    :centre_fallback
    sub-float v7, v3, v1
    const/high16 v8, 0x40400000
    div-float/2addr v7, v8
    iget v8, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    const/high16 v9, 0x3f000000
    add-float/2addr v8, v9
    mul-float/2addr v7, v8
    :centre_done
    add-float/2addr v7, v1
    add-float v8, v2, v4
    const/high16 v9, 0x40000000
    div-float/2addr v8, v9
    # Fix139: TIRCHHA elliptical glow (reference: light spilling
    # diagonally from the top pill, not a round blob). Original
    # canvas transform: translate to tab centre, rotate -16deg,
    # scale 1.45 x 0.78, radial gradient base R 52dp =>
    # rx ~75dp, ry ~41dp; dock 68dp tall so spill ~7dp above/
    # below (rotated ends a little more), unclipped. Centre
    # alpha Light 0x40 (content above not covered), Dark/
    # AMOLED 0x70; mid stop 0.55 at ~40% for soft falloff.
    # Registers: v12/v13 alphas, v9 array index (R loaded later).
    iget-boolean v10, p0, Lcom/rrs/dravion/ui/DravionDockBg;->dark:Z
    if-eqz v10, :glow_light
    const/16 v12, 0x70
    const/16 v13, 0x2d
    goto :glow_alpha_done
    :glow_light
    const/16 v12, 0x40
    const/16 v13, 0x1a
    :glow_alpha_done
    const/4 v11, 0x3
    new-array v11, v11, [I
    iget v10, p0, Lcom/rrs/dravion/ui/DravionDockBg;->accent:I
    const v9, 0xffffff
    and-int/2addr v10, v9
    shl-int/lit8 v12, v12, 0x18
    or-int/2addr v10, v12
    const/4 v9, 0x0
    aput v10, v11, v9
    iget v10, p0, Lcom/rrs/dravion/ui/DravionDockBg;->accent:I
    const v9, 0xffffff
    and-int/2addr v10, v9
    shl-int/lit8 v13, v13, 0x18
    or-int/2addr v10, v13
    const/4 v9, 0x1
    aput v10, v11, v9
    iget v10, p0, Lcom/rrs/dravion/ui/DravionDockBg;->accent:I
    const v9, 0xffffff
    and-int/2addr v10, v9
    const/4 v9, 0x2
    aput v10, v11, v9
    move-object v10, v11
    const/4 v11, 0x3
    new-array v11, v11, [F
    const/4 v12, 0x0
    int-to-float v12, v12
    const/4 v9, 0x0
    aput v12, v11, v9
    const v12, 0x3f0ccccd
    const/4 v9, 0x1
    aput v12, v11, v9
    const/high16 v12, 0x3f800000
    const/4 v9, 0x2
    aput v12, v11, v9
    iget v9, p0, Lcom/rrs/dravion/ui/DravionDockBg;->glowRPx:I
    int-to-float v9, v9
    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    # gradient centre (0,0) in transformed space; args v6..v12.
    # v7/v8 (centre) overwritten here, recomputed below.
    const/4 v6, 0x0
    int-to-float v6, v6
    move v7, v6
    move v8, v6
    new-instance v6, Landroid/graphics/RadialGradient;
    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    # recompute tab centre x (same interpolation as above)
    iget-object v7, p0, Lcom/rrs/dravion/ui/DravionDockBg;->centres:[F
    const/4 v8, 0x0
    aget v8, v7, v8
    const/4 v10, 0x0
    int-to-float v10, v10
    cmpl-float v11, v8, v10
    if-lez v11, :glow_fb
    const/4 v10, 0x2
    aget v10, v7, v10
    cmpl-float v11, v10, v8
    if-lez v11, :glow_fb
    iget v10, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    const/high16 v11, 0x3f800000
    cmpl-float v11, v10, v11
    if-gtz v11, :glow_seg2
    const/4 v11, 0x1
    aget v11, v7, v11
    sub-float/2addr v11, v8
    mul-float/2addr v11, v10
    add-float v7, v8, v11
    goto :glow_cx_done
    :glow_seg2
    const/4 v8, 0x1
    aget v8, v7, v8
    const/4 v11, 0x2
    aget v11, v7, v11
    sub-float/2addr v11, v8
    const/high16 v12, 0x3f800000
    sub-float v10, v10, v12
    mul-float/2addr v11, v10
    add-float v7, v8, v11
    goto :glow_cx_done
    :glow_fb
    sub-float v7, v3, v1
    const/high16 v8, 0x40400000
    div-float/2addr v7, v8
    iget v8, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    const/high16 v10, 0x3f000000
    add-float/2addr v8, v10
    mul-float/2addr v7, v8
    :glow_cx_done
    add-float/2addr v7, v1
    add-float v8, v2, v4
    const/high16 v10, 0x40000000
    div-float/2addr v8, v10
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I
    invoke-virtual {p1, v7, v8}, Landroid/graphics/Canvas;->translate(FF)V
    const v10, -0x3e800000
    invoke-virtual {p1, v10}, Landroid/graphics/Canvas;->rotate(F)V
    const v10, 0x3fb9999a
    const v11, 0x3f47ae14
    invoke-virtual {p1, v10, v11}, Landroid/graphics/Canvas;->scale(FF)V
    const/4 v10, 0x0
    int-to-float v10, v10
    invoke-virtual {p1, v10, v10, v9, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V
    const/4 v9, 0x0
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    # pill indicator on top edge, jelly stretch while travelling
    iget v9, p0, Lcom/rrs/dravion/ui/DravionDockBg;->fracX:F
    invoke-static {v9}, Ljava/lang/Math;->round(F)I
    move-result v10
    int-to-float v10, v10
    sub-float v9, v9, v10
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F
    move-result v9
    const v10, 0x3f99999a
    mul-float/2addr v9, v10
    const/high16 v10, 0x3f800000
    add-float/2addr v9, v10
    iget v10, p0, Lcom/rrs/dravion/ui/DravionDockBg;->pillWPx:I
    int-to-float v10, v10
    mul-float/2addr v10, v9
    const/high16 v9, 0x40000000
    div-float/2addr v10, v9
    iget v9, p0, Lcom/rrs/dravion/ui/DravionDockBg;->pillHPx:I
    int-to-float v9, v9
    const/high16 v11, 0x40000000
    div-float v11, v9, v11
    sub-float v12, v7, v10
    sub-float v13, v2, v11
    add-float v10, v7, v10
    add-float v11, v2, v11
    iget-object v6, p0, Lcom/rrs/dravion/ui/DravionDockBg;->rect:Landroid/graphics/RectF;
    invoke-virtual {v6, v12, v13, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V
    iget v7, p0, Lcom/rrs/dravion/ui/DravionDockBg;->accent:I
    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V
    iget v7, p0, Lcom/rrs/dravion/ui/DravionDockBg;->alphaValue:I
    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setAlpha(I)V
    const/high16 v7, 0x40000000
    div-float v9, v9, v7
    invoke-virtual {p1, v6, v9, v9, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    :done
    return-void
.end method

# Fix137: elevation shadow follows 36dp rounded dock, not rect.
# Fix229: dock is 72dp tall, radius 36dp = exactly half height;
# Samsung One UI falls back to a rectangular outline shadow
# (dark square slab in user photo). Cap outline radius just
# under half the bounds height so shadow stays pill-shaped.
.method public getOutline(Landroid/graphics/Outline;)V
    .locals 4
    if-eqz p1, :done
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionDockBg;->radiusPx:I
    iget v2, v0, Landroid/graphics/Rect;->bottom:I
    iget v3, v0, Landroid/graphics/Rect;->top:I
    sub-int/2addr v2, v3
    shr-int/lit8 v2, v2, 0x1
    add-int/lit8 v2, v2, -0x2
    if-le v1, v2, :radius_ok
    move v1, v2
    :radius_ok
    if-gtz v1, :radius_pos
    const/4 v1, 0x0
    :radius_pos
    int-to-float v1, v1
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V
    const/high16 v0, 0x3f800000
    invoke-virtual {p1, v0}, Landroid/graphics/Outline;->setAlpha(F)V
    :done
    return-void
.end method

.method public setAlpha(I)V
    .locals 0
    iput p1, p0, Lcom/rrs/dravion/ui/DravionDockBg;->alphaValue:I
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0
    return-void
.end method

.method public getOpacity()I
    .locals 1
    const/4 v0, -0x3
    return v0
.end method
