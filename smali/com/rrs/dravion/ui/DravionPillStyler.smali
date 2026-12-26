.class public Lcom/rrs/dravion/ui/DravionPillStyler;
.super Ljava/lang/Object;
.source "DravionPillStyler.java"

# Fix26: pill/button colors are accent-resolved via DravionAccent
# (preset overlay, Dynamic Colors, or custom picked color) instead of
# hardcoded lime/pale hexes. Rate tiers keep their intensity order:
# Auto = accent container, <=60 = pale, <120 = mid blend, >=120 = primary.

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static bgColorForRate(Landroid/content/Context;I)I
    .locals 4
    if-gtz p1, :check_60
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->container(Landroid/content/Context;)I
    move-result v0
    return v0
    :check_60
    const/16 v0, 0x3c
    if-gt p1, v0, :check_120
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->pale(Landroid/content/Context;)I
    move-result v0
    return v0
    :check_120
    const/16 v0, 0x78
    if-ge p1, v0, :high_rate
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->container(Landroid/content/Context;)I
    move-result v1
    const v2, 0x3f000000
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :high_rate
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    return v0
.end method

.method private static fgColorForRate(Landroid/content/Context;I)I
    .locals 3
    if-gtz p1, :check_60
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :auto_light
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    return v0
    :auto_light
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->variant(Landroid/content/Context;)I
    move-result v0
    return v0
    :check_60
    const/16 v0, 0x3c
    if-gt p1, v0, :check_120
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :pale_light
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I
    move-result v0
    return v0
    :pale_light
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->variant(Landroid/content/Context;)I
    move-result v0
    return v0
    :check_120
    const/16 v0, 0x78
    if-ge p1, v0, :high_rate
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionPillStyler;->bgColorForRate(Landroid/content/Context;I)I
    move-result v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->onColor(I)I
    move-result v0
    return v0
    :high_rate
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I
    move-result v0
    return v0
.end method

.method public static stylePermissionButton(Landroid/view/View;Z)V
    .locals 4
    if-nez p0, :start
    return-void
    :start
    :try_start_0
    instance-of v0, p0, Lcom/google/android/material/button/MaterialButton;
    if-eqz v0, :fallback_alpha
    check-cast p0, Lcom/google/android/material/button/MaterialButton;
    # Fix43: remember original label so revoke restores it
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :tag_ready
    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButton;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    if-eqz v0, :tag_ready
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    :tag_ready
    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButton;->getContext()Landroid/content/Context;
    move-result-object v1
    # Fix45: pressed ripple follows accent (was olive theme ripple)
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setRippleColor(Landroid/content/res/ColorStateList;)V
    if-eqz p1, :not_granted
    # Granted: accent container bg, accent-dark/pastel text.
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->container(Landroid/content/Context;)I
    move-result v0
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :granted_light
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    goto :granted_text
    :granted_light
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->variant(Landroid/content/Context;)I
    move-result v0
    :granted_text
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setTextColor(I)V
    const-string v0, "\u2713 Granted"
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V
    const v0, 0x3f733333
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setAlpha(F)V
    goto :done
    :not_granted
    # Not granted: accent primary bg, paired onPrimary text.
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I
    move-result v0
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setTextColor(I)V
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    instance-of v2, v0, Ljava/lang/String;
    if-eqz v2, :label_done
    check-cast v0, Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V
    :label_done
    const/high16 v0, 0x3f800000
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setAlpha(F)V
    goto :done
    :fallback_alpha
    if-eqz p1, :alpha_full
    const/high16 v0, 0x3f000000
    goto :set_alpha
    :alpha_full
    const/high16 v0, 0x3f800000
    :set_alpha
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    :done
    return-void
.end method

.method public static styleRateChip(Lcom/google/android/material/chip/Chip;I)V
    .locals 3
    if-nez p0, :start
    return-void
    :start
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/material/chip/Chip;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static {v1, p1}, Lcom/rrs/dravion/ui/DravionPillStyler;->bgColorForRate(Landroid/content/Context;I)I
    move-result v0
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/google/android/material/chip/Chip;->setChipBackgroundColor(Landroid/content/res/ColorStateList;)V
    invoke-static {v1, p1}, Lcom/rrs/dravion/ui/DravionPillStyler;->fgColorForRate(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual {p0, v0}, Lcom/google/android/material/chip/Chip;->setTextColor(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method public static styleRateTextView(Landroid/widget/TextView;I)V
    .locals 4
    if-nez p0, :start
    return-void
    :start
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v2
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    const v1, 0x4479c000
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-static {v2, p1}, Lcom/rrs/dravion/ui/DravionPillStyler;->bgColorForRate(Landroid/content/Context;I)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-static {v2, p1}, Lcom/rrs/dravion/ui/DravionPillStyler;->fgColorForRate(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

# Fix160: App List badge/pill colours. AUTO (rate<=0) neutral and
# readable in every theme; custom rates get distinct hues matching
# the overlay Hz colours (60 amber, 90 teal, 120 green) with
# light/dark pairs picked for contrast on the badge background.
.method public static styleAppBadge(Landroid/widget/TextView;I)V
    .locals 5
    if-nez p0, :start
    return-void
    :start
    :try_start
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    if-gtz p1, :rate
    # AUTO neutral
    if-eqz v1, :auto_light
    const v2, -0xd5d1d8
    const v3, -0x27222e
    goto :apply
    :auto_light
    const v2, -0x16141c
    const v3, -0xc0b9c8
    goto :apply
    :rate
    const/16 v4, 0x3c
    if-gt p1, v4, :check_teal
    # 60 amber
    if-eqz v1, :amber_light
    const v2, -0xb5cdfb
    const v3, -0x2d76
    goto :apply
    :amber_light
    const v2, -0x21638
    const v3, -0x85b600
    goto :apply
    :check_teal
    const/16 v4, 0x78
    if-ge p1, v4, :green
    # 90 teal
    if-eqz v1, :teal_light
    const v2, -0xfbc2c8
    const v3, -0x801c2c
    goto :apply
    :teal_light
    const v2, -0x321116
    const v3, -0xffa6b1
    goto :apply
    :green
    if-eqz v1, :green_light
    const v2, -0xe8c2e9
    const v3, -0x641d65
    goto :apply
    :green_light
    const v2, -0x290f2e
    const v3, -0xe1a4e2
    :apply
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v1, 0x0
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    const v1, 0x4479c000
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method
