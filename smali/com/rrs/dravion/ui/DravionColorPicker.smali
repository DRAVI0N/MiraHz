.class public final Lcom/rrs/dravion/ui/DravionColorPicker;
.super Ljava/lang/Object;
.source "DravionColorPicker.java"

# Fix26: custom accent color picker (hue spectrum + saturation +
# brightness + hex, live preview). No external libraries.

.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/text/TextWatcher;

.field private activity:Landroid/app/Activity;
.field private dialog:Landroid/app/Dialog;
.field private hue:F
.field private sat:F
.field private val:F
.field private updating:Z
.field private hueBarReady:Z
.field private hueBar:Landroid/widget/SeekBar;
.field private satBar:Landroid/widget/SeekBar;
.field private valBar:Landroid/widget/SeekBar;
.field private hueLabel:Landroid/widget/TextView;
.field private satLabel:Landroid/widget/TextView;
.field private valLabel:Landroid/widget/TextView;
.field private swatch:Landroid/view/View;
.field private pill:Landroid/widget/TextView;
.field private previewButton:Landroid/widget/TextView;
.field private applyButton:Landroid/widget/TextView;
.field private hex:Landroid/widget/EditText;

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

.method private textColor()I
    .locals 3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v1, "colorOnBackground"
    const/4 v2, 0x0
    const v3, -0xe4e0ea
    invoke-static {v0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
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
    if-eqz p3, :done
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :done
    return-object v0
.end method

.method private makeSeek(II)Landroid/widget/SeekBar;
    .locals 5
    new-instance v0, Landroid/widget/SeekBar;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V
    invoke-virtual {v0, p2}, Landroid/widget/SeekBar;->setProgress(I)V
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    # Fix95: padding 40dp -> 28dp so the larger 48dp pill thumb
    # keeps the same total bar height as before.
    const/16 v1, 0x1c
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v1
    const/4 v2, 0x0
    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/SeekBar;->setPadding(IIII)V
    # Fix95: same white halo thumb as the Settings pill sliders.
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v2, "drawable"
    const-string v3, "dr_slider_thumb"
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :done_thumb
    invoke-virtual {v1, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    if-eqz v3, :done_thumb
    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V
    :done_thumb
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
    .locals 5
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

.method private open()V
    .locals 12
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
    # Root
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
    # Preview row
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x10
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V
    new-instance v2, Landroid/view/View;
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->swatch:Landroid/view/View;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v4, 0x36
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v2, "AUTO"
    const v3, 0x41600000
    const/4 v4, 0x1
    invoke-direct {p0, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->pill:Landroid/widget/TextView;
    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V
    const/16 v3, 0xe
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v3
    const/4 v4, 0x6
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x2
    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v4, 0xc
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const-string v2, "Button"
    const v3, 0x41600000
    const/4 v4, 0x1
    invoke-direct {p0, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->previewButton:Landroid/widget/TextView;
    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V
    const/16 v3, 0x12
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v3
    const/16 v4, 0xa
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V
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
    const/16 v3, 0xe
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Hue label + bar
    const-string v1, "Hue"
    const v2, 0x41600000
    const/4 v3, 0x0
    invoke-direct {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hueLabel:Landroid/widget/TextView;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    const/16 v3, 0x12
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    float-to-int v1, v1
    const/16 v2, 0x168
    invoke-direct {p0, v2, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeSeek(II)Landroid/widget/SeekBar;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hueBar:Landroid/widget/SeekBar;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Saturation label + bar
    const-string v1, "Saturation"
    const v2, 0x41600000
    const/4 v3, 0x0
    invoke-direct {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->satLabel:Landroid/widget/TextView;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    const/4 v3, 0x6
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const v2, 0x42c80000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    const/16 v2, 0x64
    invoke-direct {p0, v2, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeSeek(II)Landroid/widget/SeekBar;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->satBar:Landroid/widget/SeekBar;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Brightness label + bar
    const-string v1, "Brightness"
    const v2, 0x41600000
    const/4 v3, 0x0
    invoke-direct {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->valLabel:Landroid/widget/TextView;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    const/4 v3, 0x6
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->topMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iget v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    const v2, 0x42c80000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    const/16 v2, 0x64
    invoke-direct {p0, v2, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeSeek(II)Landroid/widget/SeekBar;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->valBar:Landroid/widget/SeekBar;
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Hex row
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x10
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V
    const-string v2, "Hex"
    const v3, 0x41600000
    const/4 v4, 0x0
    invoke-direct {p0, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x2
    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v2, Landroid/widget/EditText;
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v2, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hex:Landroid/widget/EditText;
    invoke-virtual {v2, p0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
    const v3, 0x8001
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V
    const-string v3, "#RRGGBB"
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->textColor()I
    move-result v3
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x0
    const/4 v5, -0x2
    const/high16 v6, 0x3f800000
    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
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
    # Buttons row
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
    const v3, 0x41700000
    const/4 v4, 0x1
    invoke-direct {p0, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v2
    const-string v3, "cancel"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V
    const/16 v3, 0xc
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v3
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V
    const/4 v3, 0x0
    const/16 v4, 0x64
    invoke-direct {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v3
    const/16 v4, 0x64
    invoke-direct {p0, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v4
    int-to-float v4, v4
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v5, "drOutline"
    const/4 v6, 0x0
    const v7, -0x5a5548
    invoke-static {v4, v5, v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v4
    const/4 v5, 0x1
    invoke-direct {p0, v5}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v5
    invoke-virtual {v3, v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x0
    const/4 v5, -0x2
    const/high16 v6, 0x3f800000
    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    const-string v3, "dr_apply"
    const-string v4, "Apply"
    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const v3, 0x41700000
    const/4 v4, 0x1
    invoke-direct {p0, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->makeText(Ljava/lang/String;FZ)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->applyButton:Landroid/widget/TextView;
    const-string v3, "apply"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V
    const/16 v3, 0xc
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v3
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x0
    const/4 v5, -0x2
    const/high16 v6, 0x3f800000
    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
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
    # Dialog
    new-instance v1, Landroid/app/AlertDialog$Builder;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->dialog:Landroid/app/Dialog;
    const/4 v2, 0x1
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "Color picker open failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method private gradientBar(Landroid/widget/SeekBar;[I)V
    .locals 4
    if-eqz p1, :done
    :try_start
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;
    invoke-direct {v0, v1, p2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
    const/16 v1, 0xe
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionColorPicker;->dp(I)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;
    const/4 v1, 0x0
    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private updatePreview(Z)V
    .locals 10
    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionColorPicker;->currentColor()I
    move-result v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->activity:Landroid/app/Activity;
    invoke-static {v1, v0}, Lcom/rrs/dravion/ui/DravionAccent;->derive(Landroid/content/Context;I)I
    move-result v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->onColor(I)I
    move-result v2
    # Swatch (raw picked color, oval)
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->swatch:Landroid/view/View;
    if-eqz v3, :after_swatch
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-virtual {v4, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :after_swatch
    # Pill + button + apply use derived primary/onPrimary
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->pill:Landroid/widget/TextView;
    if-eqz v3, :after_pill
    const/16 v4, 0x64
    invoke-direct {p0, v1, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V
    :after_pill
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->previewButton:Landroid/widget/TextView;
    if-eqz v3, :after_button
    const/16 v4, 0x64
    invoke-direct {p0, v1, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V
    :after_button
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->applyButton:Landroid/widget/TextView;
    if-eqz v3, :after_apply
    const/16 v4, 0x64
    invoke-direct {p0, v1, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V
    :after_apply
    # Labels
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hueLabel:Landroid/widget/TextView;
    if-eqz v3, :after_hue_label
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Hue  "
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget v5, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    float-to-int v5, v5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "\u00b0"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :after_hue_label
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->satLabel:Landroid/widget/TextView;
    if-eqz v3, :after_sat_label
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Saturation  "
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget v5, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const v6, 0x42c80000
    mul-float/2addr v5, v6
    float-to-int v5, v5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "%"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :after_sat_label
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->valLabel:Landroid/widget/TextView;
    if-eqz v3, :after_val_label
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Brightness  "
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget v5, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    const v6, 0x42c80000
    mul-float/2addr v5, v6
    float-to-int v5, v5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "%"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :after_val_label
    # Hue spectrum bar (constant: build once, not per progress event)
    iget-boolean v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hueBarReady:Z
    if-nez v3, :hue_bar_done
    const/4 v3, 0x1
    iput-boolean v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hueBarReady:Z
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hueBar:Landroid/widget/SeekBar;
    const/4 v4, 0x7
    new-array v4, v4, [I
    const v5, -0xbbcca
    const/4 v6, 0x0
    aput v5, v4, v6
    const v5, -0x6800
    const/4 v6, 0x1
    aput v5, v4, v6
    const v5, -0x14c5
    const/4 v6, 0x2
    aput v5, v4, v6
    const v5, -0xb350b0
    const/4 v6, 0x3
    aput v5, v4, v6
    const v5, -0xff432c
    const/4 v6, 0x4
    aput v5, v4, v6
    const v5, -0xde690d
    const/4 v6, 0x5
    aput v5, v4, v6
    const v5, -0xbbcca
    const/4 v6, 0x6
    aput v5, v4, v6
    invoke-direct {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->gradientBar(Landroid/widget/SeekBar;[I)V
    :hue_bar_done
    # Saturation bar: white -> full hue color
    const/4 v3, 0x3
    new-array v3, v3, [F
    iget v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    const/4 v5, 0x0
    aput v4, v3, v5
    const/high16 v4, 0x3f800000
    const/4 v5, 0x1
    aput v4, v3, v5
    const/4 v5, 0x2
    aput v4, v3, v5
    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v3
    const/4 v4, 0x2
    new-array v4, v4, [I
    const/4 v5, -0x1
    const/4 v6, 0x0
    aput v5, v4, v6
    const/4 v6, 0x1
    aput v3, v4, v6
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->satBar:Landroid/widget/SeekBar;
    invoke-direct {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->gradientBar(Landroid/widget/SeekBar;[I)V
    # Brightness bar: black -> current hue/sat at full value
    const/4 v3, 0x3
    new-array v3, v3, [F
    iget v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    const/4 v5, 0x0
    aput v4, v3, v5
    iget v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const/4 v5, 0x1
    aput v4, v3, v5
    const/high16 v4, 0x3f800000
    const/4 v5, 0x2
    aput v4, v3, v5
    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v3
    const/4 v4, 0x2
    new-array v4, v4, [I
    const v5, -0x1000000
    const/4 v6, 0x0
    aput v5, v4, v6
    const/4 v6, 0x1
    aput v3, v4, v6
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->valBar:Landroid/widget/SeekBar;
    invoke-direct {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionColorPicker;->gradientBar(Landroid/widget/SeekBar;[I)V
    # Hex field
    if-eqz p1, :try_end
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hex:Landroid/widget/EditText;
    if-eqz v3, :try_end
    const/4 v4, 0x1
    iput-boolean v4, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->updating:Z
    const-string v4, "#%06X"
    const/4 v5, 0x1
    new-array v5, v5, [Ljava/lang/Object;
    const v6, 0xffffff
    and-int/2addr v0, v6
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    const/4 v6, 0x0
    aput-object v0, v5, v6
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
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

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 3
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->updating:Z
    if-nez v0, :done
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hueBar:Landroid/widget/SeekBar;
    if-ne p1, v0, :check_sat
    int-to-float v0, p2
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    goto :update
    :check_sat
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->satBar:Landroid/widget/SeekBar;
    if-ne p1, v0, :check_val
    int-to-float v0, p2
    const v1, 0x42c80000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    goto :update
    :check_val
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->valBar:Landroid/widget/SeekBar;
    if-ne p1, v0, :done
    int-to-float v0, p2
    const v1, 0x42c80000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    :update
    const/4 v0, 0x1
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    :done
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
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
    const-string v1, "#"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :check_len
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    :check_len
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    const/4 v2, 0x6
    if-ne v1, v2, :done
    const/16 v1, 0x10
    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v0
    const v1, -0x1000000
    or-int/2addr v0, v1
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
    const/4 v2, 0x1
    iput-boolean v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->updating:Z
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hueBar:Landroid/widget/SeekBar;
    iget v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->hue:F
    float-to-int v3, v3
    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->satBar:Landroid/widget/SeekBar;
    iget v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->sat:F
    const v4, 0x42c80000
    mul-float/2addr v3, v4
    float-to-int v3, v3
    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->valBar:Landroid/widget/SeekBar;
    iget v3, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->val:F
    const v4, 0x42c80000
    mul-float/2addr v3, v4
    float-to-int v3, v3
    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V
    const/4 v2, 0x0
    iput-boolean v2, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->updating:Z
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->updatePreview(Z)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const/4 v1, 0x0
    iput-boolean v1, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->updating:Z
    :done
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6
    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    const-string v1, "apply"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cancel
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
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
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
    :cancel
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionColorPicker;->dialog:Landroid/app/Dialog;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    return-void
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "Color picker apply failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :done
    return-void
.end method
