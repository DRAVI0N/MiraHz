.class public final Lcom/rrs/dravion/ui/DravionColorWheel;
.super Landroid/view/View;
.source "DravionColorWheel.java"

# Fix142: original HSV colour wheel (photo inspiration only, no
# library). Angle = hue, distance from centre = saturation,
# brightness comes from the side slider. Drawn with a sweep
# gradient + radial white overlay: no per-pixel loop, redraw is
# two circles + selector ring, so dragging stays smooth.

.field private picker:Lcom/rrs/dravion/ui/DravionColorPicker;
.field private hue:F
.field private sat:F
.field private val:F
.field private cx:F
.field private cy:F
.field private radius:F
.field private density:F
.field private paint:Landroid/graphics/Paint;

.method public constructor <init>(Landroid/content/Context;Lcom/rrs/dravion/ui/DravionColorPicker;)V
    .locals 2
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->picker:Lcom/rrs/dravion/ui/DravionColorPicker;
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->paint:Landroid/graphics/Paint;
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->density:F
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->val:F
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V
    return-void
.end method

.method public setHsv(FFF)V
    .locals 0
    iput p1, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->hue:F
    iput p2, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->sat:F
    iput p3, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->val:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
    if-eqz v0, :use_h
    if-eqz v1, :use_w
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I
    move-result v0
    goto :set
    :use_h
    move v0, v1
    goto :set
    :use_w
    :set
    invoke-virtual {p0, v0, v0}, Landroid/view/View;->setMeasuredDimension(II)V
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 3
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V
    int-to-float v0, p1
    const v1, 0x40000000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->cx:F
    int-to-float v0, p2
    div-float/2addr v0, v1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->cy:F
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v0, v1
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->density:F
    const v2, 0x41600000
    mul-float/2addr v1, v2
    sub-float/2addr v0, v1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->radius:F
    return-void
.end method

.method private hsvColor(FFF)I
    .locals 3
    const/4 v0, 0x3
    new-array v0, v0, [F
    const/4 v1, 0x0
    aput p1, v0, v1
    const/4 v1, 0x1
    aput p2, v0, v1
    const/4 v1, 0x2
    aput p3, v0, v1
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v0
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
    iget v0, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->radius:F
    const/4 v1, 0x0
    cmpl-float v1, v0, v1
    if-lez v1, :done
    iget v2, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->cx:F
    iget v3, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->cy:F
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->paint:Landroid/graphics/Paint;
    # Sweep gradient: 13 hue stops at current brightness
    const/16 v5, 0xd
    new-array v5, v5, [I
    const/4 v6, 0x0
    :sweep_loop
    const/16 v7, 0xd
    if-ge v6, v7, :sweep_done
    int-to-float v7, v6
    const v8, 0x41f00000
    mul-float/2addr v7, v8
    const/high16 v8, 0x3f800000
    iget v9, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->val:F
    invoke-direct {p0, v7, v8, v9}, Lcom/rrs/dravion/ui/DravionColorWheel;->hsvColor(FFF)I
    move-result v7
    aput v7, v5, v6
    add-int/lit8 v6, v6, 0x1
    goto :sweep_loop
    :sweep_done
    new-instance v6, Landroid/graphics/SweepGradient;
    const/4 v7, 0x0
    invoke-direct {v6, v2, v3, v5, v7}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    invoke-virtual {p1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    # Radial overlay: centre grey (brightness) -> transparent edge
    const/4 v5, 0x0
    iget v6, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->val:F
    invoke-direct {p0, v5, v5, v6}, Lcom/rrs/dravion/ui/DravionColorWheel;->hsvColor(FFF)I
    move-result v5
    const v6, 0xffffff
    and-int v6, v5, v6
    move-object v11, v4
    move v8, v5
    move v9, v6
    new-instance v4, Landroid/graphics/RadialGradient;
    move v5, v2
    move v6, v3
    move v7, v0
    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct/range {v4 .. v10}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V
    move-object v7, v4
    move-object v4, v11
    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    invoke-virtual {p1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    const/4 v5, 0x0
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    # Centre preview disc with white ring
    iget v5, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->hue:F
    iget v6, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->sat:F
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->val:F
    invoke-direct {p0, v5, v6, v7}, Lcom/rrs/dravion/ui/DravionColorWheel;->hsvColor(FFF)I
    move-result v5
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V
    const v5, 0x3e8f5c29
    mul-float v5, v0, v5
    invoke-virtual {p1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    iget v6, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->density:F
    const v7, 0x40400000
    mul-float/2addr v6, v7
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/4 v6, -0x1
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V
    invoke-virtual {p1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    # Selector ring at hue/saturation point
    iget v5, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->hue:F
    float-to-double v5, v5
    const-wide v10, 0x400921fb54442d18L
    mul-double/2addr v5, v10
    const-wide v10, 0x4066800000000000L
    div-double/2addr v5, v10
    move-wide v10, v5
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D
    move-result-wide v6
    double-to-float v6, v6
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->sat:F
    mul-float/2addr v7, v0
    mul-float/2addr v6, v7
    add-float/2addr v6, v2
    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D
    move-result-wide v8
    double-to-float v8, v8
    mul-float/2addr v8, v7
    add-float/2addr v8, v3
    iget v9, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->density:F
    const v10, 0x41300000
    mul-float/2addr v9, v10
    const v10, 0x66000000
    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V
    iget v10, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->density:F
    const v11, 0x40a00000
    mul-float/2addr v10, v11
    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    invoke-virtual {p1, v6, v8, v9, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    const/4 v10, -0x1
    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V
    iget v10, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->density:F
    const v11, 0x40400000
    mul-float/2addr v10, v11
    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    invoke-virtual {p1, v6, v8, v9, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    :done
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-eqz v0, :drag
    const/4 v1, 0x2
    if-eq v0, v1, :drag
    const/4 v1, 0x0
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->lockSeekParents(Landroid/view/View;Z)V
    const/4 v0, 0x1
    return v0
    :drag
    const/4 v1, 0x1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->lockSeekParents(Landroid/view/View;Z)V
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->cx:F
    sub-float/2addr v0, v1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v1
    iget v2, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->cy:F
    sub-float/2addr v1, v2
    iget v2, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->radius:F
    const/4 v3, 0x0
    cmpl-float v3, v2, v3
    if-lez v3, :handled
    float-to-double v3, v0
    float-to-double v5, v1
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v3
    double-to-float v3, v3
    div-float v3, v3, v2
    const/high16 v4, 0x3f800000
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F
    move-result v3
    iput v3, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->sat:F
    float-to-double v3, v1
    float-to-double v5, v0
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v3
    const-wide v5, 0x4066800000000000L
    mul-double/2addr v3, v5
    const-wide v5, 0x400921fb54442d18L
    div-double/2addr v3, v5
    double-to-float v3, v3
    const/4 v4, 0x0
    cmpl-float v4, v3, v4
    if-gez v4, :hue_ok
    const v4, 0x43b40000
    add-float/2addr v3, v4
    :hue_ok
    iput v3, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->hue:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->picker:Lcom/rrs/dravion/ui/DravionColorPicker;
    if-eqz v0, :handled
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorWheel;->sat:F
    invoke-virtual {v0, v3, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->onWheelChanged(FF)V
    :handled
    const/4 v0, 0x1
    return v0
.end method
