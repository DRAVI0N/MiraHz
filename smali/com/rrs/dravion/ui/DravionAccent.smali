.class public final Lcom/rrs/dravion/ui/DravionAccent;
.super Ljava/lang/Object;
.source "DravionAccent.java"

# Fix27: cached accent palette (computed once per accent/dynamic/dark/
# amoled/custom combination) so pill binds and retint walks do not
# re-resolve theme attrs (getIdentifier) or re-derive HSV per view.
.field private static paletteKey:Ljava/lang/String;
.field private static palPrimary:I
.field private static palOnPrimary:I
.field private static palContainer:I
.field private static palPale:I
.field private static palVariant:I
.field private static palDark:Z
.field private static accentCircleIds:[I

# Fix26: central accent color resolution.
# Preset accents and Dynamic Colors are theme overlays, so primary()
# etc. simply resolve the theme attrs. A custom (user-picked) color
# cannot be a static overlay, so when dr_accent=custom (and Dynamic
# is off) the Custom overlay supplies the lime palette as a base and
# this class derives the real colors from dr_accent_custom and
# retints already-inflated views whose colors match that lime base.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static customActive(Landroid/content/Context;)Z
    .locals 3
    if-eqz p0, :no
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :no
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "custom"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method

.method public static rawCustom(Landroid/content/Context;)I
    .locals 3
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_accent_custom"
    const v2, -0x83b201
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method

.method private static clampF(FFF)F
    .locals 1
    cmpl-float v0, p0, p1
    if-gez v0, :check_max
    return p1
    :check_max
    cmpl-float v0, p0, p2
    if-lez v0, :ok
    return p2
    :ok
    return p0
.end method

.method public static derivedPrimary(Landroid/content/Context;)I
    .locals 2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->rawCustom(Landroid/content/Context;)I
    move-result v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionAccent;->derive(Landroid/content/Context;I)I
    move-result v0
    return v0
.end method

.method public static derive(Landroid/content/Context;I)I
    .locals 7
    move v0, p1
    const/4 v1, 0x3
    new-array v1, v1, [F
    invoke-static {v0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v0
    const/4 v2, 0x1
    aget v3, v1, v2
    const/4 v4, 0x2
    aget v5, v1, v4
    if-eqz v0, :light
    # Dark/AMOLED: pastel primary like the preset dark overlays.
    const v0, 0x3da3d70a
    cmpl-float v6, v3, v0
    if-lez v6, :dark_value
    const v0, 0x3e99999a
    const v4, 0x3f266666
    invoke-static {v3, v0, v4}, Lcom/rrs/dravion/ui/DravionAccent;->clampF(FFF)F
    move-result v3
    const/4 v4, 0x2
    :dark_value
    const v0, 0x3f47ae14
    const v4, 0x3f733333
    invoke-static {v5, v0, v4}, Lcom/rrs/dravion/ui/DravionAccent;->clampF(FFF)F
    move-result v5
    const/4 v4, 0x2
    goto :apply
    :light
    # Light: saturated primary, value capped so white/dark text works.
    const v0, 0x3da3d70a
    cmpl-float v6, v3, v0
    if-lez v6, :light_value
    const v0, 0x3f000000
    cmpl-float v6, v3, v0
    if-gez v6, :light_value
    move v3, v0
    :light_value
    const v0, 0x3ec28f5c
    const v4, 0x3f3851ec
    invoke-static {v5, v0, v4}, Lcom/rrs/dravion/ui/DravionAccent;->clampF(FFF)F
    move-result v5
    const/4 v4, 0x2
    :apply
    aput v3, v1, v2
    aput v5, v1, v4
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v0
    return v0
.end method

# Fix34: drop the cached palette. Called from applyBeforeCreate after
# overlays are applied to the new activity, so a palette computed in
# the previous activity (old theme/accent overlay, new prefs already
# written) can never poison binds in the recreated activity.
.method public static invalidatePalette()V
    .locals 1
    const/4 v0, 0x0
    sput-object v0, Lcom/rrs/dravion/ui/DravionAccent;->paletteKey:Ljava/lang/String;
    return-void
.end method

.method private static ensurePalette(Landroid/content/Context;)V
    .locals 9
    if-eqz p0, :done
    # Build cache key: accent|dynamic|dark|amoled|rawCustom|cfgNight
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionAccent;->palDark:Z
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->rawCustom(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    # Fix34: key also carries the resolving context's actual night
    # configuration. A bind in the old activity after the theme pref
    # was written (effectiveDark already new, theme still night) must
    # not cache night colors under the new light key, and vice versa.
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I
    and-int/lit8 v1, v1, 0x30
    const/16 v2, 0x20
    if-ne v1, v2, :cfg_not_night
    const/4 v1, 0x1
    goto :cfg_done
    :cfg_not_night
    const/4 v1, 0x0
    :cfg_done
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/rrs/dravion/ui/DravionAccent;->paletteKey:Ljava/lang/String;
    if-eqz v1, :compute
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done
    :compute
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->customActive(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :theme
    # Custom: derive palette once.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->derivedPrimary(Landroid/content/Context;)I
    move-result v2
    sput v2, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAccent;->onColor(I)I
    move-result v3
    sput v3, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    sget-boolean v3, Lcom/rrs/dravion/ui/DravionAccent;->palDark:Z
    if-eqz v3, :custom_light
    const v3, -0xebe8e9
    const v4, 0x3f0ccccd
    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v3
    sput v3, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    sput v2, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    goto :custom_variant
    :custom_light
    const/4 v3, -0x1
    const v4, 0x3e23d70a
    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v3
    sput v3, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    const/4 v3, -0x1
    const v4, 0x3ec28f5c
    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v3
    sput v3, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    :custom_variant
    const/4 v3, 0x3
    new-array v3, v3, [F
    invoke-static {v2, v3}, Landroid/graphics/Color;->colorToHSV(I[F)V
    const/4 v4, 0x2
    aget v5, v3, v4
    const v6, 0x3f51eb85
    mul-float/2addr v5, v6
    aput v5, v3, v4
    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v3
    sput v3, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    goto :store_key
    :theme
    const-string v1, "colorPrimary"
    const/4 v2, 0x0
    const v3, -0xb09bd0
    invoke-static {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v1
    sput v1, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const-string v1, "colorOnPrimary"
    const/4 v2, 0x0
    const/4 v3, -0x1
    invoke-static {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v1
    sput v1, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    const-string v1, "drSage"
    const/4 v2, 0x0
    const v3, -0x221732
    invoke-static {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v1
    sput v1, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    const-string v1, "drLime"
    const/4 v2, 0x0
    const v3, -0x391765
    invoke-static {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v1
    sput v1, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    const-string v1, "colorPrimaryVariant"
    const/4 v2, 0x0
    const v3, -0xc1afdb
    invoke-static {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v1
    sput v1, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    :store_key
    sput-object v0, Lcom/rrs/dravion/ui/DravionAccent;->paletteKey:Ljava/lang/String;
    :done
    return-void
.end method

.method public static primary(Landroid/content/Context;)I
    .locals 1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->ensurePalette(Landroid/content/Context;)V
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
.end method

.method public static onColor(I)I
    .locals 3
    invoke-static {p0}, Landroid/graphics/Color;->luminance(I)F
    move-result v0
    const v1, 0x3e3851ec
    cmpl-float v2, v0, v1
    if-lez v2, :white
    const v0, -0xeeeeef
    return v0
    :white
    const/4 v0, -0x1
    return v0
.end method

.method public static onPrimary(Landroid/content/Context;)I
    .locals 1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->ensurePalette(Landroid/content/Context;)V
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
.end method

.method public static blend(IIF)I
    .locals 8
    const/high16 v0, 0x3f800000
    sub-float v0, v0, p2
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v1, p2
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v2, v0
    add-float/2addr v1, v2
    float-to-int v1, v1
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v2, p2
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, v0
    add-float/2addr v2, v3
    float-to-int v2, v2
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, p2
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v4, v0
    add-float/2addr v3, v4
    float-to-int v3, v3
    const/16 v0, 0xff
    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I
    move-result v0
    return v0
.end method

.method public static container(Landroid/content/Context;)I
    .locals 1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->ensurePalette(Landroid/content/Context;)V
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
.end method

.method public static pale(Landroid/content/Context;)I
    .locals 1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->ensurePalette(Landroid/content/Context;)V
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    return v0
.end method

.method public static variant(Landroid/content/Context;)I
    .locals 1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->ensurePalette(Landroid/content/Context;)V
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
.end method

# Fix33: category icons are monochrome evenOdd glyphs. Tinting the
# ImageView SRC_IN with the resolved accent primary recolors every
# path (alpha layers preserved, cutouts are real holes), which the
# retint walk cannot do to vector path fills. Works for presets,
# Dynamic (attr-resolved palette) and custom (derived palette).
# Fix69: container background removed; tint only everywhere. Non-vector
# artwork (gallery/news JPGs) is left untinted and unboxed.
.method public static tintCategoryIcon(Landroid/content/Context;Landroid/widget/ImageView;Z)V
    .locals 4
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v1, v0, Landroid/graphics/drawable/VectorDrawable;
    if-nez v1, :vector
    const/4 v0, 0x0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    if-eqz p2, :done
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V
    goto :done
    :vector
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v1
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageTintMode(Landroid/graphics/PorterDuff$Mode;)V
    if-eqz p2, :done
    # Fix69: pale square/rounded container behind category icons
    # removed (user flagged it); tint only, no background/padding.
    const/4 v1, 0x0
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static isAccentAttr(Ljava/lang/String;)Z
    .locals 2
    if-eqz p0, :no
    const-string v0, "colorPrimary"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "colorSecondary"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "colorAccent"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "colorControlActivated"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "colorOnPrimary"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "colorOnSecondary"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "colorPrimaryVariant"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "colorPrimaryDark"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "drSage"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "drLime"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
    :yes
    const/4 v0, 0x1
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method

.method public static customAttrColor(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2
    const-string v0, "colorOnPrimary"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :on_primary
    const-string v0, "colorOnSecondary"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :check_variant
    :on_primary
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I
    move-result v0
    return v0
    :check_variant
    const-string v0, "colorPrimaryVariant"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :variant
    const-string v0, "colorPrimaryDark"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :check_sage
    :variant
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->variant(Landroid/content/Context;)I
    move-result v0
    return v0
    :check_sage
    const-string v0, "drSage"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :check_lime
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->container(Landroid/content/Context;)I
    move-result v0
    return v0
    :check_lime
    const-string v0, "drLime"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :primary
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->pale(Landroid/content/Context;)I
    move-result v0
    return v0
    :primary
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    return v0
.end method

# mode: 0 background, 1 text, 2 tint. Maps the lime base palette
# (Custom overlay = Lime values) onto the derived custom palette.
.method public static mapColor(Landroid/content/Context;II)I
    .locals 4
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->ensurePalette(Landroid/content/Context;)V
    # Fix47: alpha variants of the base palette (accent rims at 75%)
    # map by RGB, preserving the caller's alpha.
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I
    move-result v0
    if-eqz v0, :alpha_done
    const/16 v1, 0xff
    if-eq v0, v1, :alpha_done
    const v1, -0x1000000
    or-int v1, p1, v1
    invoke-static {p0, v1, p2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v2
    if-eq v2, v1, :alpha_done
    const v3, 0xffffff
    and-int v2, v2, v3
    const v3, -0x1000000
    and-int v0, p1, v3
    or-int v0, v0, v2
    return v0
    :alpha_done
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionAccent;->palDark:Z
    if-eqz v0, :light
    # Dark base: primary B9D693, variant A4C37D, sage 33451F / onPrimary 1B2815
    const v1, -0x46296d
    if-ne p1, v1, :dark_variant
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :dark_variant
    const v1, -0x5b3c83
    if-ne p1, v1, :dark_sage
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :dark_sage
    const v1, -0xccbae1
    if-ne p1, v1, :dark_pale
    if-eqz p2, :dark_container
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :dark_container
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :dark_pale
    const v1, -0x391765
    if-ne p1, v1, :unchanged
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    return v0
    :light
    # Light base: primary 4F6430, variant 3E5025, sage DDE8CE, lime C6E89B
    const v1, -0xb09bd0
    if-ne p1, v1, :light_variant
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :light_variant
    const v1, -0xc1afdb
    if-ne p1, v1, :light_sage
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :light_sage
    const v1, -0x221732
    if-ne p1, v1, :light_lime
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :light_lime
    const v1, -0x391765
    if-ne p1, v1, :light_white
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    return v0
    :light_white
    const/4 v1, -0x1
    if-ne p1, v1, :unchanged
    if-eqz p2, :unchanged
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :unchanged
    return p1
.end method

.method public static mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    .locals 11
    if-nez p1, :start
    const/4 v0, 0x0
    return-object v0
    :start
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v0
    const/4 v1, 0x5
    new-array v2, v1, [[I
    new-array v3, v1, [I
    const/4 v9, 0x0
    # checked
    const/4 v4, 0x1
    new-array v5, v4, [I
    const v6, 0x10100a0
    const/4 v7, 0x0
    aput v6, v5, v7
    aput-object v5, v2, v7
    invoke-virtual {p1, v5, v0}, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v6
    invoke-static {p0, v6, p2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v8
    if-eq v8, v6, :store_checked
    const/4 v9, 0x1
    :store_checked
    aput v8, v3, v7
    # selected
    new-array v5, v4, [I
    const v6, 0x10100a1
    aput v6, v5, v7
    aput-object v5, v2, v4
    invoke-virtual {p1, v5, v0}, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v6
    invoke-static {p0, v6, p2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v8
    if-eq v8, v6, :store_selected
    const/4 v9, 0x1
    :store_selected
    aput v8, v3, v4
    # pressed
    const/4 v4, 0x2
    new-array v5, v4, [I
    const v6, 0x10100a7
    aput v6, v5, v7
    const v6, 0x101009e
    const/4 v10, 0x1
    aput v6, v5, v10
    aput-object v5, v2, v4
    invoke-virtual {p1, v5, v0}, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v6
    invoke-static {p0, v6, p2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v8
    if-eq v8, v6, :store_pressed
    const/4 v9, 0x1
    :store_pressed
    aput v8, v3, v4
    # disabled
    const/4 v4, 0x3
    const/4 v5, 0x1
    new-array v5, v5, [I
    const v6, -0x101009e
    aput v6, v5, v7
    aput-object v5, v2, v4
    invoke-virtual {p1, v5, v0}, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v6
    invoke-static {p0, v6, p2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v8
    if-eq v8, v6, :store_disabled
    const/4 v9, 0x1
    :store_disabled
    aput v8, v3, v4
    # default
    const/4 v4, 0x4
    const/4 v5, 0x0
    new-array v5, v5, [I
    aput-object v5, v2, v4
    invoke-static {p0, v0, p2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v8
    if-eq v8, v0, :store_default
    const/4 v9, 0x1
    :store_default
    aput v8, v3, v4
    # Fix27: unchanged -> null, callers skip the setter entirely, so a
    # retint walk cannot invalidate/re-layout the tree it just walked.
    if-nez v9, :changed
    const/4 v0, 0x0
    return-object v0
    :changed
    new-instance v0, Landroid/content/res/ColorStateList;
    invoke-direct {v0, v2, v3}, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    return-object v0
.end method

.method public static retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    .locals 8
    if-eqz p1, :done
    :try_start
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    instance-of v0, p1, Landroid/graphics/drawable/GradientDrawable;
    if-eqz v0, :check_state
    check-cast p1, Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {p1}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    if-eqz v0, :stroke_part
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v2
    if-eq v1, v2, :stroke_part
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    :stroke_part
    # Fix47: accent rim stroke has no public getter; read the stroke
    # paint reflectively, map its colour, re-apply with same width.
    :try_stroke_start
    const-class v0, Landroid/graphics/drawable/GradientDrawable;
    const-string v1, "mStrokePaint"
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v0
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :stroke_done
    check-cast v0, Landroid/graphics/Paint;
    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I
    move-result v1
    if-eqz v1, :stroke_done
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v2
    if-eq v1, v2, :stroke_done
    const-class v3, Landroid/graphics/drawable/GradientDrawable;
    const-string v4, "mStrokeWidth"
    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v3
    const/4 v4, 0x1
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    move-result v3
    invoke-virtual {p1, v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    :stroke_done
    :try_stroke_end
    .catch Ljava/lang/Exception; {:try_stroke_start .. :try_stroke_end} :stroke_catch
    return-void
    :stroke_catch
    move-exception v0
    return-void
    :check_state
    instance-of v0, p1, Landroid/graphics/drawable/StateListDrawable;
    if-eqz v0, :check_layer
    check-cast p1, Landroid/graphics/drawable/StateListDrawable;
    invoke-virtual {p1}, Landroid/graphics/drawable/StateListDrawable;->getStateCount()I
    move-result v0
    const/4 v1, 0x0
    :state_loop
    if-ge v1, v0, :done
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/StateListDrawable;->getStateDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    add-int/lit8 v1, v1, 0x1
    goto :state_loop
    :check_layer
    instance-of v0, p1, Landroid/graphics/drawable/LayerDrawable;
    if-eqz v0, :check_inset
    check-cast p1, Landroid/graphics/drawable/LayerDrawable;
    invoke-virtual {p1}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I
    move-result v0
    const/4 v1, 0x0
    :layer_loop
    if-ge v1, v0, :done
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    add-int/lit8 v1, v1, 0x1
    goto :layer_loop
    :check_inset
    instance-of v0, p1, Landroid/graphics/drawable/InsetDrawable;
    if-eqz v0, :done
    check-cast p1, Landroid/graphics/drawable/InsetDrawable;
    invoke-virtual {p1}, Landroid/graphics/drawable/InsetDrawable;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static ensureAccentCircleIds(Landroid/content/Context;)V
    .locals 8
    sget-object v0, Lcom/rrs/dravion/ui/DravionAccent;->accentCircleIds:[I
    if-eqz v0, :init
    return-void
    :init
    const/4 v0, 0x7
    new-array v1, v0, [Ljava/lang/String;
    const-string v2, "dr_accent_lime"
    const/4 v3, 0x0
    aput-object v2, v1, v3
    const-string v2, "dr_accent_blue"
    const/4 v3, 0x1
    aput-object v2, v1, v3
    const-string v2, "dr_accent_teal"
    const/4 v3, 0x2
    aput-object v2, v1, v3
    const-string v2, "dr_accent_purple"
    const/4 v3, 0x3
    aput-object v2, v1, v3
    const-string v2, "dr_accent_pink"
    const/4 v3, 0x4
    aput-object v2, v1, v3
    const-string v2, "dr_accent_orange"
    const/4 v3, 0x5
    aput-object v2, v1, v3
    const-string v2, "dr_accent_custom"
    const/4 v3, 0x6
    aput-object v2, v1, v3
    new-array v2, v0, [I
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    const/4 v5, 0x0
    :loop
    if-ge v5, v0, :store
    aget-object v6, v1, v5
    const-string v7, "id"
    invoke-virtual {v3, v6, v7, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    aput v6, v2, v5
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :store
    sput-object v2, Lcom/rrs/dravion/ui/DravionAccent;->accentCircleIds:[I
    return-void
.end method

.method private static isAccentCircle(Landroid/view/View;)Z
    .locals 4
    invoke-virtual {p0}, Landroid/view/View;->getId()I
    move-result v0
    const/4 v1, -0x1
    if-eq v0, v1, :no
    sget-object v1, Lcom/rrs/dravion/ui/DravionAccent;->accentCircleIds:[I
    if-eqz v1, :no
    array-length v2, v1
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :no
    aget v2, v1, v3
    if-ne v0, v2, :next
    const/4 v0, 0x1
    return v0
    :next
    add-int/lit8 v3, v3, 0x1
    array-length v2, v1
    goto :loop
    :no
    const/4 v0, 0x0
    return v0
.end method

.method public static retintTree(Landroid/content/Context;Landroid/view/View;)V
    .locals 2
    if-eqz p1, :done
    if-eqz p0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->customActive(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->ensurePalette(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->ensureAccentCircleIds(Landroid/content/Context;)V
    const/4 v0, 0x0
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionAccent;->retintTreeDepth(Landroid/content/Context;Landroid/view/View;I)V
    :done
    return-void
.end method

.method private static retintTreeDepth(Landroid/content/Context;Landroid/view/View;I)V
    .locals 7
    if-eqz p1, :done
    const/16 v0, 0x40
    if-gt p2, v0, :done
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionAccent;->isAccentCircle(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :done
    :try_start
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    # MaterialButton tint / stroke / icon
    instance-of v0, p1, Lcom/google/android/material/button/MaterialButton;
    if-eqz v0, :check_chip
    move-object v1, p1
    check-cast v1, Lcom/google/android/material/button/MaterialButton;
    invoke-virtual {v1}, Lcom/google/android/material/button/MaterialButton;->getBackgroundTintList()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x0
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :button_icon
    invoke-virtual {v1, v2}, Lcom/google/android/material/button/MaterialButton;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V
    :button_icon
    invoke-virtual {v1}, Lcom/google/android/material/button/MaterialButton;->getIconTint()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x2
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :check_chip
    invoke-virtual {v1, v2}, Lcom/google/android/material/button/MaterialButton;->setIconTint(Landroid/content/res/ColorStateList;)V
    :check_chip
    instance-of v0, p1, Lcom/google/android/material/chip/Chip;
    if-eqz v0, :check_fab
    move-object v1, p1
    check-cast v1, Lcom/google/android/material/chip/Chip;
    invoke-virtual {v1}, Lcom/google/android/material/chip/Chip;->getChipBackgroundColor()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x0
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :check_fab
    invoke-virtual {v1, v2}, Lcom/google/android/material/chip/Chip;->setChipBackgroundColor(Landroid/content/res/ColorStateList;)V
    :check_fab
    instance-of v0, p1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    if-eqz v0, :check_switch
    move-object v1, p1
    check-cast v1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
    invoke-virtual {v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getBackgroundTintList()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x0
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :check_switch
    invoke-virtual {v1, v2}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V
    :check_switch
    instance-of v0, p1, Landroid/widget/Switch;
    if-eqz v0, :check_compound
    move-object v1, p1
    check-cast v1, Landroid/widget/Switch;
    invoke-virtual {v1}, Landroid/widget/Switch;->getThumbDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v1}, Landroid/widget/Switch;->getTrackDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v1}, Landroid/widget/Switch;->getThumbTintList()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x2
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :switch_track
    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V
    :switch_track
    invoke-virtual {v1}, Landroid/widget/Switch;->getTrackTintList()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x0
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :check_compound
    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V
    :check_compound
    instance-of v0, p1, Landroid/widget/CompoundButton;
    if-eqz v0, :check_progress
    move-object v1, p1
    check-cast v1, Landroid/widget/CompoundButton;
    invoke-virtual {v1}, Landroid/widget/CompoundButton;->getButtonTintList()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x2
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :check_progress
    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V
    :check_progress
    instance-of v0, p1, Landroid/widget/ProgressBar;
    if-eqz v0, :check_image
    move-object v1, p1
    check-cast v1, Landroid/widget/ProgressBar;
    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getProgressTintList()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x0
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :check_image
    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V
    :check_image
    instance-of v0, p1, Landroid/widget/ImageView;
    if-eqz v0, :check_text
    move-object v1, p1
    check-cast v1, Landroid/widget/ImageView;
    invoke-virtual {v1}, Landroid/widget/ImageView;->getImageTintList()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x2
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :check_text
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    :check_text
    instance-of v0, p1, Landroid/widget/TextView;
    if-eqz v0, :check_group
    move-object v1, p1
    check-cast v1, Landroid/widget/TextView;
    invoke-virtual {v1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x1
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :check_group
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
    :check_group
    instance-of v0, p1, Landroid/view/ViewGroup;
    if-eqz v0, :try_end
    move-object v1, p1
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
    const/4 v3, 0x0
    :child_loop
    if-ge v3, v2, :try_end
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    add-int/lit8 v6, p2, 0x1
    invoke-static {p0, v4, v6}, Lcom/rrs/dravion/ui/DravionAccent;->retintTreeDepth(Landroid/content/Context;Landroid/view/View;I)V
    add-int/lit8 v3, v3, 0x1
    goto :child_loop
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static installListener(Landroid/content/Context;Landroid/view/View;)V
    .locals 4
    if-eqz p1, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->customActive(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    const-string v0, "dr_retint_listener"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :done
    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v1
    if-nez v1, :done
    new-instance v1, Lcom/rrs/dravion/ui/DravionAccent$RetintListener;
    invoke-direct {v1, p0, p1}, Lcom/rrs/dravion/ui/DravionAccent$RetintListener;-><init>(Landroid/content/Context;Landroid/view/View;)V
    invoke-virtual {p1, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    # Fix27: one-shot post (catches late-inflated pager pages/list
    # items once after attach) instead of a never-removed global
    # layout listener re-walking the tree on every layout pass.
    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static retintActivity(Landroid/app/Activity;)V
    .locals 2
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionAccent;->retintTree(Landroid/content/Context;Landroid/view/View;)V
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionAccent;->installListener(Landroid/content/Context;Landroid/view/View;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static retintDialog(Landroid/app/Dialog;)V
    .locals 3
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :done
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionAccent;->retintTree(Landroid/content/Context;Landroid/view/View;)V
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionAccent;->installListener(Landroid/content/Context;Landroid/view/View;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method
