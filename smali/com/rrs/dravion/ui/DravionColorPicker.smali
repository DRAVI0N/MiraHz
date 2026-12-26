.class public final Lcom/rrs/dravion/ui/DravionColorPicker;
.super Ljava/lang/Object;
.source "DravionColorPicker.java"

# Fix142: colour wheel picker (reference photo inspiration only,
# original code, no library). Wheel angle=hue, centre distance=
# saturation, side vertical sliders brightness + saturation fine.
# HEX/RGB/HSB tabs, copy, recent colours. Everything rounded /
# pill corners (user correction: no square boxes). Drag locks
# ancestor intercept; release keeps sheet open; Apply is the only
# save path; Cancel/back/outside keeps the old colour.

.implements Landroid/view/View$OnClickListener;
.implements Landroid/text/TextWatcher;

.field private activity:Landroid/app/Activity;
.field private dialog:Landroid/app/Dialog;
.field private hue:F
.field private sat:F
.field private val:F
.field private updating:Z
.field private applied:Z
.field private tab:I
.field private wheel:Lcom/rrs/dravion/ui/DravionColorWheel;
.field private brightSlider:Lcom/rrs/dravion/ui/DravionColorSlider;
.field private satSlider:Lcom/rrs/dravion/ui/DravionColorSlider;
.field private previewBar:Landroid/widget/TextView;
.field private applyButton:Landroid/widget/TextView;
.field private valueField:Landroid/widget/EditText;
.field private tab0:Landroid/widget/TextView;
.field private tab1:Landroid/widget/TextView;
.field private tab2:Landroid/widget/TextView;

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 1
    if-eqz p0, :done
    new-instance v0, Lcom/rrs/dravion/ui/DravionColorPicker;
    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionColorPicker;-><init>(Landroid/app/Activity;)V
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->open()V
    :done
    return-void
.end method

.method private dp(I)I
    .locals 1
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    return v0
.end method

.method private attrColor(Ljava/lang/String;I)I
    .locals 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const/4 v1, 0x0
    invoke-static {v0, p1, v1, p2}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v0
    return v0
.end method

.method private textColor()I
    .locals 2
    const-string v0, "colorOnBackground"
    const v1, -0xe4e0ea
    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->attrColor(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method

.method private makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    .locals 3
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v1, 0x2
    invoke-virtual {v0, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->textColor()I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V
    if-eqz p3, :done
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :done
    return-object v0
.end method

.method private roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-direct {p0, p2}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result p1
    int-to-float p1, p1
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    return-object v0
.end method

.method private matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -0x1
    const/4 v2, -0x2
    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method private topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    .locals 1
    invoke-direct {p0, p2}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v0
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    return-void
.end method

.method private currentColor()I
    .locals 3
    const/4 v0, 0x3
    new-array v0, v0, [F
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    const/4 v2, 0x0
    aput v1, v0, v2
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const/4 v2, 0x1
    aput v1, v0, v2
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    const/4 v2, 0x2
    aput v1, v0, v2
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v0
    return v0
.end method

.method private hexString()Ljava/lang/String;
    .locals 4
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->currentColor()I
    move-result v0
    const-string v1, "#%06X"
    const/4 v2, 0x1
    new-array v2, v2, [Ljava/lang/Object;
    const v3, 0xffffff
    and-int/2addr v0, v3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    const/4 v3, 0x0
    aput-object v0, v2, v3
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private pillButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4
    const v0, 0x41700000
    const/4 v1, 0x1
    invoke-direct {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const/16 v1, 0x30
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinHeight(I)V
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    const/16 v1, 0x10
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v1
    const/16 v2, 0xc
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v2
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V
    return-object v0
.end method

.method private weightParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, 0x0
    const/4 v2, -0x2
    const/high16 v3, 0x3f800000
    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    return-object v0
.end method

.method private sliderColumn(ILjava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V
    new-instance v1, Lcom/rrs/dravion/ui/DravionColorSlider;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2, p0, p1}, Lcom/rrs/dravion/ui/DravionColorSlider;-><init>(Landroid/content/Context;Lcom/rrs/dravion/ui/DravionColorPicker;I)V
    if-nez p1, :sat_field
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->brightSlider:Lcom/rrs/dravion/ui/DravionColorSlider;
    goto :field_done
    :sat_field
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->satSlider:Lcom/rrs/dravion/ui/DravionColorSlider;
    :field_done
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v3, 0x30
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v3
    const/4 v4, 0x0
    const/high16 v5, 0x3f800000
    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const v1, 0x41300000
    const/4 v2, 0x0
    invoke-direct {p0, p2, v1, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v1
    const-string v2, "drMuted"
    const v3, -0x757576
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->attrColor(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method private addRecentRow(Landroid/widget/LinearLayout;)V
    .locals 8
    const-string v0, "Recent"
    const v1, 0x41600000
    const/4 v2, 0x1
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v0
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    const/16 v2, 0xe
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V
    :try_start
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_recent_colors"
    const-string v3, ""
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :recent_done
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v2
    if-eqz v2, :recent_done
    const-string v2, ","
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    :recent_loop
    array-length v3, v1
    if-ge v2, v3, :recent_done
    const/16 v3, 0x8
    if-ge v2, v3, :recent_done
    aget-object v3, v1, v2
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v3
    new-instance v4, Landroid/view/View;
    iget-object v5, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const/16 v5, 0xe
    invoke-direct {p0, v3, v5}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v5
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "recent:"
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v4, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v4, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v6, 0x2c
    invoke-direct {p0, v6}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v6
    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v6, 0x8
    invoke-direct {p0, v6}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v6
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    add-int/lit8 v2, v2, 0x1
    goto :recent_loop
    :recent_done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :add_row
    :catch
    move-exception v1
    :add_row
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    const/16 v2, 0x8
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private buildRoot()Landroid/widget/LinearLayout;
    .locals 8
    # Root, rounded sheet surface (shared surfaceColor path)
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x14
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v1
    const/16 v2, 0x10
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v2
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->surfaceColor(Landroid/content/Context;)I
    move-result v1
    const/16 v2, 0x1c
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    # Title
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v2, "dr_custom_color"
    const-string v3, "Custom color"
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const v2, 0x41a00000
    const/4 v3, 0x1
    invoke-direct {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v1
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Preview bar (rounded pill, tap copies hex)
    const-string v1, ""
    const-string v2, "copy"
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->pillButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->previewBar:Landroid/widget/TextView;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    const/16 v3, 0xe
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Wheel + vertical sliders row
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V
    new-instance v2, Lcom/rrs/dravion/ui/DravionColorWheel;
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v2, v3, p0}, Lcom/rrs/dravion/ui/DravionColorWheel;-><init>(Landroid/content/Context;Lcom/rrs/dravion/ui/DravionColorPicker;)V
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->wheel:Lcom/rrs/dravion/ui/DravionColorWheel;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x0
    const/4 v5, -0x1
    const/high16 v6, 0x3f800000
    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v2, 0x0
    const-string v3, "Bright"
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->sliderColumn(ILjava/lang/String;)Landroid/widget/LinearLayout;
    move-result-object v2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v4, 0x34
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    const/4 v5, -0x1
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v4, 0x4
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v2, 0x1
    const-string v3, "Sat"
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->sliderColumn(ILjava/lang/String;)Landroid/widget/LinearLayout;
    move-result-object v2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v4, 0x34
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    const/4 v5, -0x1
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v4, 0x4
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -0x1
    const/16 v4, 0xfc
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v3, 0xc
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Tabs HEX / RGB / HSB (rounded pills)
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const-string v2, "HEX"
    const-string v3, "tab0"
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->pillButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab0:Landroid/widget/TextView;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->weightParams()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v2, "RGB"
    const-string v3, "tab1"
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->pillButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab1:Landroid/widget/TextView;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->weightParams()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    const/16 v4, 0x8
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v2, "HSB"
    const-string v3, "tab2"
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->pillButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab2:Landroid/widget/TextView;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->weightParams()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    const/16 v4, 0x8
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    const/16 v3, 0xe
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Value field + Copy
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x10
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V
    new-instance v2, Landroid/widget/EditText;
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v2, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->valueField:Landroid/widget/EditText;
    invoke-virtual {v2, p0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
    const v3, 0x8001
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V
    const/4 v3, 0x6
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setImeOptions(I)V
    const-string v3, "#RRGGBB"
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->textColor()I
    move-result v3
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionRateSheet;->innerColor(Landroid/content/Context;)I
    move-result v3
    const/16 v4, 0x18
    invoke-direct {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v3, 0x10
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v3
    const/16 v4, 0xc
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/EditText;->setPadding(IIII)V
    const/16 v3, 0x30
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v3
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setMinHeight(I)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->weightParams()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v2, "Copy"
    const-string v3, "copy"
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->pillButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionRateSheet;->innerColor(Landroid/content/Context;)I
    move-result v3
    const/16 v4, 0x64
    invoke-direct {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x2
    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v4, 0xc
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    const/16 v3, 0xa
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Recent colours
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->addRecentRow(Landroid/widget/LinearLayout;)V
    # Buttons Cancel / Apply (rounded pills)
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v3, "dr_cancel"
    const-string v4, "Cancel"
    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "cancel"
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->pillButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionRateSheet;->innerColor(Landroid/content/Context;)I
    move-result v3
    const/16 v4, 0x64
    invoke-direct {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
    const-string v4, "drOutline"
    const v5, -0x5a5548
    invoke-direct {p0, v4, v5}, Lcom/rrs/dravion/ui/DravionColorPicker;->attrColor(Ljava/lang/String;I)I
    move-result v4
    const/4 v5, 0x1
    invoke-direct {p0, v5}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v5
    invoke-virtual {v3, v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->weightParams()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v3, "dr_apply"
    const-string v4, "Apply"
    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "apply"
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->pillButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->applyButton:Landroid/widget/TextView;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->weightParams()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    const/16 v4, 0xc
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    const/16 v3, 0x12
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method private open()V
    .locals 8
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->rawCustom(Landroid/content/Context;)I
    move-result v0
    const/4 v1, 0x3
    new-array v1, v1, [F
    invoke-static {v0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V
    const/4 v2, 0x0
    aget v3, v1, v2
    iput v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    const/4 v2, 0x1
    aget v3, v1, v2
    iput v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const/4 v2, 0x2
    aget v3, v1, v2
    iput v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->buildRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    # Dialog in ScrollView: small screen / landscape / keyboard safe
    new-instance v3, Landroid/widget/ScrollView;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v3, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setClipChildren(Z)V
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setClipToPadding(Z)V
    invoke-virtual {v3, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    move-object v0, v3
    new-instance v1, Landroid/app/AlertDialog$Builder;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->dialog:Landroid/app/Dialog;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->guardSheet(Landroid/app/Dialog;)V
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v2
    if-eqz v2, :window_done
    const/16 v3, 0x10
    invoke-virtual {v2, v3}, Landroid/view/Window;->setSoftInputMode(I)V
    :window_done
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->safeUpdatePreview()V
    # Fix143: verify the dialog really is showing; a silently
    # dismissed/invisible dialog reads as "tap does nothing".
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->dialog:Landroid/app/Dialog;
    if-eqz v1, :not_showing
    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z
    move-result v2
    if-nez v2, :showing_ok
    :not_showing
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v3, "Color picker dialog not showing after show, retrying"
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    if-eqz v1, :showing_ok
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V
    :showing_ok
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v3, "Accent tap: custom (color picker opened)"
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "Color picker open failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->openFallback(Ljava/lang/Throwable;)V
    return-void
.end method

.method private safeUpdatePreview()V
    .locals 2
    :try_start
    const/4 v0, 0x1
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method

.method private openFallback(Ljava/lang/Throwable;)V
    .locals 4
    # Fix143: never fail silently. Diagnostics log with the real
    # exception + a toast, then one plain-dialog fallback attempt
    # (no ScrollView wrapper, no guardSheet) so the picker opens.
    :try_diag
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Color picker open failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v2, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_diag_end
    .catchall {:try_diag .. :try_diag_end} :diag_catch
    goto :fallback
    :diag_catch
    move-exception v1
    :fallback
    :try_fb
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->buildRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    new-instance v1, Landroid/app/AlertDialog$Builder;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->dialog:Landroid/app/Dialog;
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V
    const/4 v2, 0x1
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v3, "Color picker opened via fallback dialog"
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_fb_end
    .catchall {:try_fb .. :try_fb_end} :fb_catch
    return-void
    :fb_catch
    move-exception v0
    :try_toast
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v2, "Color picker failed to open"
    const/4 v3, 0x1
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Color picker fallback failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v2, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_toast_end
    .catchall {:try_toast .. :try_toast_end} :toast_catch
    return-void
    :toast_catch
    move-exception v0
    return-void
.end method

.method private styleTab(Landroid/widget/TextView;ZI)V
    .locals 3
    if-eqz p1, :done
    if-eqz p2, :unselected
    const/16 v0, 0x64
    invoke-direct {p0, p3, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionAccent;->onColor(I)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V
    return-void
    :unselected
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRateSheet;->innerColor(Landroid/content/Context;)I
    move-result v0
    const/16 v1, 0x64
    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->textColor()I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V
    :done
    return-void
.end method

.method private valueText()Ljava/lang/String;
    .locals 6
    iget v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab:I
    if-eqz v0, :hex
    const/4 v1, 0x1
    if-eq v0, v1, :rgb
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    float-to-int v1, v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const v2, 0x42c80000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "%, "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    const v2, 0x42c80000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "%"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :rgb
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->currentColor()I
    move-result v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I
    move-result v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static {v0}, Landroid/graphics/Color;->green(I)I
    move-result v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I
    move-result v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
    :hex
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->hexString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private updatePreview(Z)V
    .locals 8
    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->currentColor()I
    move-result v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v1, v0}, Lcom/rrs/dravion/ui/DravionAccent;->derive(Landroid/content/Context;I)I
    move-result v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->onColor(I)I
    move-result v2
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->wheel:Lcom/rrs/dravion/ui/DravionColorWheel;
    if-eqz v3, :wheel_done
    iget v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    iget v5, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    iget v6, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    invoke-virtual {v3, v4, v5, v6}, Lcom/rrs/dravion/ui/DravionColorWheel;->setHsv(FFF)V
    :wheel_done
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->brightSlider:Lcom/rrs/dravion/ui/DravionColorSlider;
    if-eqz v3, :bright_done
    iget v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    iget v5, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    iget v6, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/rrs/dravion/ui/DravionColorSlider;->setState(FFFF)V
    :bright_done
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->satSlider:Lcom/rrs/dravion/ui/DravionColorSlider;
    if-eqz v3, :sat_done
    iget v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    iget v5, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    iget v6, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    iget v7, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/rrs/dravion/ui/DravionColorSlider;->setState(FFFF)V
    :sat_done
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->previewBar:Landroid/widget/TextView;
    if-eqz v3, :preview_done
    const/16 v4, 0x64
    invoke-direct {p0, v0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->onColor(I)I
    move-result v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->hexString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :preview_done
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->applyButton:Landroid/widget/TextView;
    if-eqz v3, :apply_done
    const/16 v4, 0x64
    invoke-direct {p0, v1, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V
    :apply_done
    iget v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab:I
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab0:Landroid/widget/TextView;
    if-nez v3, :tab0_off
    const/4 v5, 0x1
    goto :tab0_style
    :tab0_off
    const/4 v5, 0x0
    :tab0_style
    invoke-direct {p0, v4, v5, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->styleTab(Landroid/widget/TextView;ZI)V
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab1:Landroid/widget/TextView;
    const/4 v5, 0x1
    if-eq v3, v5, :tab1_on
    const/4 v5, 0x0
    goto :tab1_style
    :tab1_on
    const/4 v5, 0x1
    :tab1_style
    invoke-direct {p0, v4, v5, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->styleTab(Landroid/widget/TextView;ZI)V
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab2:Landroid/widget/TextView;
    const/4 v5, 0x2
    if-eq v3, v5, :tab2_on
    const/4 v5, 0x0
    goto :tab2_style
    :tab2_on
    const/4 v5, 0x1
    :tab2_style
    invoke-direct {p0, v4, v5, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->styleTab(Landroid/widget/TextView;ZI)V
    if-eqz p1, :try_end
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->valueField:Landroid/widget/EditText;
    if-eqz v3, :try_end
    const/4 v4, 0x1
    iput-boolean v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->updating:Z
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->valueText()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v4
    invoke-virtual {v4}, Landroid/text/Editable;->length()I
    move-result v4
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setSelection(I)V
    const/4 v4, 0x0
    iput-boolean v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->updating:Z
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const/4 v1, 0x0
    iput-boolean v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->updating:Z
    return-void
.end method

.method public onWheelChanged(FF)V
    .locals 1
    iput p1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    iput p2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const/4 v0, 0x1
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    return-void
.end method

.method public onSliderChanged(IF)V
    .locals 1
    if-nez p1, :sat
    iput p2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    goto :update
    :sat
    iput p2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    :update
    const/4 v0, 0x1
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    return-void
.end method

.method private setFromColor(I)V
    .locals 4
    const/4 v0, 0x3
    new-array v0, v0, [F
    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V
    const/4 v1, 0x0
    aget v2, v0, v1
    iput v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    const/4 v1, 0x1
    aget v2, v0, v1
    iput v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const/4 v1, 0x2
    aget v2, v0, v1
    iput v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    const/4 v1, 0x0
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 8
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->updating:Z
    if-nez v0, :done
    if-eqz p1, :done
    :try_start
    invoke-virtual {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab:I
    if-nez v1, :not_hex
    const-string v1, "#"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :hex_len
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    :hex_len
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    const/16 v2, 0x8
    if-ne v1, v2, :hex_check6
    const/4 v1, 0x2
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    :hex_check6
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    const/4 v2, 0x6
    if-ne v1, v2, :done_try
    const/16 v1, 0x10
    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v0
    const v1, -0x1000000
    or-int/2addr v0, v1
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->setFromColor(I)V
    goto :done_try
    :not_hex
    const-string v2, "%"
    const-string v3, ""
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v2, ","
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    array-length v2, v0
    const/4 v3, 0x3
    if-lt v2, v3, :done_try
    const/4 v2, 0x0
    aget-object v2, v0, v2
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v2
    const/4 v3, 0x1
    aget-object v3, v0, v3
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v3
    const/4 v4, 0x2
    aget-object v4, v0, v4
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v4
    const/4 v5, 0x1
    if-ne v1, v5, :hsb
    float-to-int v2, v2
    float-to-int v3, v3
    float-to-int v4, v4
    const/4 v5, 0x0
    const/16 v6, 0xff
    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I
    move-result v2
    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I
    move-result v3
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I
    move-result v4
    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I
    move-result v4
    invoke-static {v2, v3, v4}, Landroid/graphics/Color;->rgb(III)I
    move-result v2
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->setFromColor(I)V
    goto :done_try
    :hsb
    const v5, 0x43b40000
    rem-float/2addr v2, v5
    const/4 v5, 0x0
    cmpl-float v5, v2, v5
    if-gez v5, :hue_ok
    const v5, 0x43b40000
    add-float/2addr v2, v5
    :hue_ok
    iput v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    const v5, 0x42c80000
    div-float/2addr v3, v5
    const/4 v5, 0x0
    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F
    move-result v3
    const/high16 v5, 0x3f800000
    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F
    move-result v3
    iput v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const v5, 0x42c80000
    div-float/2addr v4, v5
    const/4 v5, 0x0
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F
    move-result v4
    const/high16 v5, 0x3f800000
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F
    move-result v4
    iput v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    const/4 v5, 0x0
    invoke-direct {p0, v5}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private copyHex()V
    .locals 4
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v1, "clipboard"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/ClipboardManager;
    if-eqz v0, :done_try
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->hexString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "color"
    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;
    move-result-object v2
    invoke-virtual {v0, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Copied "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const/4 v3, 0x0
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Ljava/lang/String;
    if-eqz v1, :done
    check-cast v0, Ljava/lang/String;
    const-string v1, "apply"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_copy
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->applyCustom()V
    return-void
    :check_copy
    const-string v1, "copy"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_tab
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->copyHex()V
    return-void
    :check_tab
    const-string v1, "tab"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :check_recent
    const/4 v1, 0x3
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    :try_tab
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->tab:I
    const/4 v0, 0x1
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    :try_tab_end
    .catchall {:try_tab .. :try_tab_end} :tab_catch
    return-void
    :tab_catch
    move-exception v0
    return-void
    :check_recent
    const-string v1, "recent:"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cancel
    const/4 v1, 0x7
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    :try_recent
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->setFromColor(I)V
    const/4 v0, 0x1
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    :try_recent_end
    .catchall {:try_recent .. :try_recent_end} :recent_catch
    return-void
    :recent_catch
    move-exception v0
    return-void
    :cancel
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->dialog:Landroid/app/Dialog;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :done
    return-void
.end method

.method private saveRecent(Landroid/content/SharedPreferences$Editor;I)V
    .locals 8
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_recent_colors"
    const-string v2, ""
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const/4 v2, 0x1
    if-eqz v0, :save
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v3
    if-eqz v3, :save
    const-string v3, ","
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
    const/4 v3, 0x0
    :loop
    array-length v4, v0
    if-ge v3, v4, :save
    const/16 v4, 0x8
    if-ge v2, v4, :save
    aget-object v4, v0, v3
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
    if-eq v5, p2, :next
    const-string v5, ","
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    add-int/lit8 v2, v2, 0x1
    :next
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :save
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "dr_recent_colors"
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method

.method private applyCustom()V
    .locals 6
    # Apply is the ONLY save path. Guarded once.
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->applied:Z
    if-nez v0, :done
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->applied:Z
    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->currentColor()I
    move-result v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_accent"
    const-string v3, "custom"
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_accent_custom"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_dynamic"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-direct {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->saveRecent(Landroid/content/SharedPreferences$Editor;I)V
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v1
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAccent;->invalidatePalette()V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    if-eqz v1, :custom_log_done
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Accent applied: custom (dynamic off) color=#"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->retintActivity(Landroid/app/Activity;)V
    :custom_log_done
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v2, "Accent applied"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->dialog:Landroid/app/Dialog;
    if-eqz v0, :recreate
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :recreate
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "Color picker apply failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :done
    return-void
.end method
