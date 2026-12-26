.class public final Lcom/rrs/dravion/ui/DravionColorSlider;
.super Landroid/view/View;
.source "DravionColorSlider.java"

# Fix154: thumb radius 18dp = track width/2, tangent both sides, no gradient split beside thumb; rim stroke radius 17dp width 2dp stays inside. Fix153: track rect full height (0..height, radius 18dp) so thumb stays inside at both ends; centre travel/touch topPad 18dp unchanged (Chowkidar FAIL Fix152: track rect was topPad..height-topPad, half thumb outside at ends). Fix152: Option 4 Inside Circle vertical slider (36dp pill, white 28dp circle inside). Fix142: original vertical rounded slider for the wheel picker.
# mode 0 = brightness (top full, bottom black), mode 1 =
# saturation fine control (top full hue, bottom grey). No alpha:
# accent transparency is not useful. Ring thumb, touch-locked.

.field private picker:Lcom/rrs/dravion/ui/DravionColorPicker;
.field private mode:I
.field private value:F
.field private hue:F
.field private sat:F
.field private val:F
.field private density:F
.field private paint:Landroid/graphics/Paint;

.method public constructor <init>(Landroid/content/Context;Lcom/rrs/dravion/ui/DravionColorPicker;I)V
    .locals 2
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->picker:Lcom/rrs/dravion/ui/DravionColorPicker;
    iput p3, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->mode:I
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->paint:Landroid/graphics/Paint;
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->density:F
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->value:F
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->val:F
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V
    return-void
.end method

.method public setState(FFFF)V
    .locals 0
    iput p1, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->value:F
    iput p2, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->hue:F
    iput p3, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->sat:F
    iput p4, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->val:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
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

.method private topPad()F
    .locals 2
    iget v0, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->density:F
    const v1, 0x41900000
    mul-float/2addr v0, v1
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const v1, 0x40000000
    div-float/2addr v0, v1
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorSlider;->topPad()F
    move-result v2
    sub-float v3, v1, v2
    iget v4, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->density:F
    const v5, 0x41900000
    mul-float/2addr v4, v5
    sub-float v5, v0, v4
    add-float v6, v0, v4
    # Gradient colours by mode
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->mode:I
    if-nez v7, :sat_colors
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->hue:F
    iget v8, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->sat:F
    const/high16 v9, 0x3f800000
    invoke-direct {p0, v7, v8, v9}, Lcom/rrs/dravion/ui/DravionColorSlider;->hsvColor(FFF)I
    move-result v7
    const v8, -0x1000000
    goto :draw_track
    :sat_colors
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->hue:F
    const/high16 v8, 0x3f800000
    iget v9, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->val:F
    invoke-direct {p0, v7, v8, v9}, Lcom/rrs/dravion/ui/DravionColorSlider;->hsvColor(FFF)I
    move-result v7
    iget v8, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->hue:F
    const/4 v9, 0x0
    iget v10, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->val:F
    invoke-direct {p0, v8, v9, v10}, Lcom/rrs/dravion/ui/DravionColorSlider;->hsvColor(FFF)I
    move-result v8
    :draw_track
    iget-object v9, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->paint:Landroid/graphics/Paint;
    move v11, v7
    move v1, v3
    new-instance v3, Landroid/graphics/LinearGradient;
    move v4, v0
    const/4 v5, 0x0
    move v6, v0
    add-float v7, v1, v2
    move v9, v8
    move v8, v11
    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V
    iget-object v9, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->paint:Landroid/graphics/Paint;
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    move v3, v1
    iget v4, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->density:F
    const v5, 0x41900000
    mul-float/2addr v4, v5
    sub-float v5, v0, v4
    add-float v6, v0, v4
    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v9, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    add-float v10, v3, v2
    const/4 v11, 0x0
    new-instance v7, Landroid/graphics/RectF;
    invoke-direct {v7, v5, v11, v6, v10}, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual {p1, v7, v4, v4, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    const/4 v5, 0x0
    invoke-virtual {v9, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    # Thumb ring at value
    iget v5, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->value:F
    const/high16 v6, 0x3f800000
    sub-float/2addr v6, v5
    sub-float v7, v3, v2
    mul-float/2addr v6, v7
    add-float/2addr v6, v2
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->mode:I
    if-nez v7, :sat_thumb
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->hue:F
    iget v8, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->sat:F
    invoke-direct {p0, v7, v8, v5}, Lcom/rrs/dravion/ui/DravionColorSlider;->hsvColor(FFF)I
    move-result v7
    goto :thumb
    :sat_thumb
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->hue:F
    iget v8, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->val:F
    invoke-direct {p0, v7, v5, v8}, Lcom/rrs/dravion/ui/DravionColorSlider;->hsvColor(FFF)I
    move-result v7
    :thumb
    const/4 v7, -0x1
    invoke-virtual {v9, v7}, Landroid/graphics/Paint;->setColor(I)V
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->density:F
    const v8, 0x41900000
    mul-float/2addr v7, v8
    invoke-virtual {p1, v0, v6, v7, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const v8, 0x66000000
    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setColor(I)V
    iget v8, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->density:F
    const v10, 0x40000000
    mul-float/2addr v8, v10
    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    iget v10, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->density:F
    const v8, 0x41880000
    mul-float/2addr v10, v8
    invoke-virtual {p1, v0, v6, v10, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    const/4 v8, 0x0
    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setColor(I)V
    iget v8, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->density:F
    const v10, 0x40400000
    mul-float/2addr v8, v10
    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    invoke-virtual {p1, v0, v6, v7, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6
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
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v0
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorSlider;->topPad()F
    move-result v1
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I
    move-result v2
    int-to-float v2, v2
    sub-float v3, v2, v1
    sub-float v3, v3, v1
    const/4 v4, 0x0
    cmpl-float v4, v3, v4
    if-lez v4, :handled
    sub-float v0, v0, v1
    div-float/2addr v0, v3
    const/high16 v1, 0x3f800000
    sub-float v0, v1, v0
    const/4 v1, 0x0
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F
    move-result v0
    const/high16 v1, 0x3f800000
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->value:F
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->picker:Lcom/rrs/dravion/ui/DravionColorPicker;
    if-eqz v1, :handled
    iget v2, p0, Lcom/rrs/dravion/ui/DravionColorSlider;->mode:I
    invoke-virtual {v1, v2, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->onSliderChanged(IF)V
    :handled
    const/4 v0, 0x1
    return v0
.end method
