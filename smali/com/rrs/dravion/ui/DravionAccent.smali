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
    const v2, -0x5400e7    # Fix192 default colour #ABFF19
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
    # Fix125: preset palette from table, not old activity theme.
    # Live retint after a pick runs in the OLD activity whose theme
    # still resolves lime, so attr-resolved palette was lime->lime
    # and the pick looked dead until/if recreate overlays landed.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->presetPalette(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :store_key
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


# Fix125: preset palette table mirroring Accent/AccentDark overlays.
# Returns false for custom/dynamic so caller falls back to theme.
.method private static presetPalette(Landroid/content/Context;)Z
    .locals 8
    if-eqz p0, :no
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :no
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v2

    const-string v0, "lime"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_lime
    if-nez v2, :lime_dark
    const v3, -11574224
    const v4, -12693467
    const v5, -2234162
    const v6, -3741541
    const v7, -1
    goto :store
    :lime_dark
    const v3, -4598125
    const v4, -5979267
    const v5, -13417185
    const v6, -4598125
    const v7, -14997483
    goto :store
    :not_lime
    const-string v0, "blue"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_blue
    if-nez v2, :blue_dark
    const v3, -15374912
    const v4, -15906911
    const v5, -2693899
    const v6, -4464901
    const v7, -1
    goto :store
    :blue_dark
    const v3, -7288071
    const v4, -10177034
    const v5, -14861738
    const v6, -7288071
    const v7, -16047816
    goto :store
    :not_blue
    const-string v0, "teal"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_teal
    if-nez v2, :teal_dark
    const v3, -16746133
    const v4, -16750244
    const v5, -3348254
    const v6, -5054501
    const v7, -1
    goto :store
    :teal_dark
    const v3, -8336444
    const v4, -11684180
    const v5, -15253446
    const v6, -8336444
    const v7, -16375009
    goto :store
    :not_teal
    const-string v0, "purple"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_purple
    if-nez v2, :purple_dark
    const v3, -10011977
    const v4, -11457112
    const v5, -1844746
    const v6, -3029783
    const v7, -1
    goto :store
    :purple_dark
    const v3, -5005861
    const v4, -6982195
    const v5, -13161902
    const v6, -5005861
    const v7, -14413753
    goto :store
    :not_purple
    const-string v0, "pink"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_pink
    if-nez v2, :pink_dark
    const v3, -4056997
    const v4, -5434281
    const v5, -469021
    const v6, -476208
    const v7, -1
    goto :store
    :pink_dark
    const v3, -749647
    const v4, -1023342
    const v5, -11393990
    const v6, -749647
    const v7, -12776930
    goto :store
    :not_pink
    const-string v0, "orange"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_orange
    if-nez v2, :orange_dark
    const v3, -1683200
    const v4, -4246004
    const v5, -269357
    const v6, -13124
    const v7, -1
    goto :store
    :orange_dark
    const v3, -18611
    const v4, -22746
    const v5, -11258854
    const v6, -18611
    const v7, -12967936
    goto :store
    :not_orange
    :no
    const/4 v0, 0x0
    return v0
    :store
    sput v3, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    sput v4, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    sput v5, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    sput v6, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    sput v7, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    const/4 v0, 0x1
    return v0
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
    # Fix130: surface colours follow accent. Card/dock/window/inner/
    # outline base + every preset surface map to a blend of the
    # current primary (same ratios as accent overlays), bg mode only.
    if-nez p2, :fx130_surface_done
    const v1, -16316410
    if-ne p1, v1, :fx130_s0_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -16777216
    const v2, 0x3d4ccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s0_next
    const v1, -15460336
    if-ne p1, v1, :fx130_s1_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -16777216
    const v2, 0x3dcccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s1_next
    const v1, -14932191
    if-ne p1, v1, :fx130_s2_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3de147ae
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s2_next
    const v1, -14801639
    if-ne p1, v1, :fx130_s3_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3de147ae
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s3_next
    const v1, -14801113
    if-ne p1, v1, :fx130_s4_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3de147ae
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s4_next
    const v1, -14540252
    if-ne p1, v1, :fx130_s5_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3de147ae
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s5_next
    const v1, -14536662
    if-ne p1, v1, :fx130_s6_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e23d70a
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s6_next
    const v1, -14472675
    if-ne p1, v1, :fx130_s7_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e23d70a
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s7_next
    const v1, -14405581
    if-ne p1, v1, :fx130_s8_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e23d70a
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s8_next
    const v1, -14081761
    if-ne p1, v1, :fx130_s9_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3de147ae
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s9_next
    const v1, -14015212
    if-ne p1, v1, :fx130_s10_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3de147ae
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s10_next
    const v1, -14014162
    if-ne p1, v1, :fx130_s11_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e23d70a
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s11_next
    const v1, -13942983
    if-ne p1, v1, :fx130_s12_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s12_next
    const v1, -13748186
    if-ne p1, v1, :fx130_s13_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s13_next
    const v1, -13680826
    if-ne p1, v1, :fx130_s14_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s14_next
    const v1, -13359321
    if-ne p1, v1, :fx130_s15_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e23d70a
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s15_next
    const v1, -13226729
    if-ne p1, v1, :fx130_s16_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e23d70a
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s16_next
    const v1, -13159362
    if-ne p1, v1, :fx130_s17_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s17_next
    const v1, -12425633
    if-ne p1, v1, :fx130_s18_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3ee66666
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s18_next
    const v1, -12111564
    if-ne p1, v1, :fx130_s19_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s19_next
    const v1, -11978212
    if-ne p1, v1, :fx130_s20_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3e75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s20_next
    const v1, -11901577
    if-ne p1, v1, :fx130_s21_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3ee66666
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s21_next
    const v1, -10923670
    if-ne p1, v1, :fx130_s22_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3ee66666
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s22_next
    const v1, -9733540
    if-ne p1, v1, :fx130_s23_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3ee66666
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s23_next
    const v1, -8959145
    if-ne p1, v1, :fx130_s24_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3ee66666
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s24_next
    const v1, -8626902
    if-ne p1, v1, :fx130_s25_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -15723763
    const v2, 0x3ee66666
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s25_next
    const v1, -5844789
    if-ne p1, v1, :fx130_s26_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3eb33333
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s26_next
    const v1, -5387799
    if-ne p1, v1, :fx130_s27_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3eb33333
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s27_next
    const v1, -3879754
    if-ne p1, v1, :fx130_s28_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3eb33333
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s28_next
    const v1, -3491098
    if-ne p1, v1, :fx130_s29_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3eb33333
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s29_next
    const v1, -2167060
    if-ne p1, v1, :fx130_s30_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3e051eb8
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s30_next
    const v1, -1971209
    if-ne p1, v1, :fx130_s31_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3e051eb8
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s31_next
    const v1, -1641744
    if-ne p1, v1, :fx130_s32_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3dcccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s32_next
    const v1, -1577509
    if-ne p1, v1, :fx130_s33_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3e051eb8
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s33_next
    const v1, -1511175
    if-ne p1, v1, :fx130_s34_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3dcccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s34_next
    const v1, -1446944
    if-ne p1, v1, :fx130_s35_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3dcccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s35_next
    const v1, -1397050
    if-ne p1, v1, :fx130_s36_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3eb33333
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s36_next
    const v1, -1317386
    if-ne p1, v1, :fx130_s37_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3e051eb8
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s37_next
    const v1, -988168
    if-ne p1, v1, :fx130_s38_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3dcccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s38_next
    const v1, -985098
    if-ne p1, v1, :fx130_s39_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3d75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s39_next
    const v1, -919813
    if-ne p1, v1, :fx130_s40_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3d75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s40_next
    const v1, -789012
    if-ne p1, v1, :fx130_s41_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3d75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s41_next
    const v1, -605530
    if-ne p1, v1, :fx130_s42_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3eb33333
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s42_next
    const v1, -592901
    if-ne p1, v1, :fx130_s43_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3d75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s43_next
    const v1, -531990
    if-ne p1, v1, :fx130_s44_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3e051eb8
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s44_next
    const v1, -525317
    if-ne p1, v1, :fx130_s45_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3cf5c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s45_next
    const v1, -460035
    if-ne p1, v1, :fx130_s46_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3cf5c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s46_next
    const v1, -399121
    if-ne p1, v1, :fx130_s47_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3dcccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s47_next
    const v1, -329219
    if-ne p1, v1, :fx130_s48_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3cf5c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s48_next
    const v1, -265739
    if-ne p1, v1, :fx130_s49_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3d75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s49_next
    const v1, -202530
    if-ne p1, v1, :fx130_s50_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3e051eb8
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s50_next
    const v1, -200986
    if-ne p1, v1, :fx130_s51_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3dcccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s51_next
    const v1, -197126
    if-ne p1, v1, :fx130_s52_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3cf5c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s52_next
    const v1, -132870
    if-ne p1, v1, :fx130_s53_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3cf5c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s53_next
    const v1, -68112
    if-ne p1, v1, :fx130_s54_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3d75c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s54_next
    const v1, -66825
    if-ne p1, v1, :fx130_s55_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    const v1, -1
    const v2, 0x3cf5c28f
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :fx130_s55_next
    :fx130_surface_done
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
    # Fix127: map EVERY preset palette onto the current one.
    # Before, only the lime base mapped, so picking Blue then
    # Pink left blue surfaces if recreate/overlay lagged and
    # the picker looked dead. Mode: 0 bg, 1 text, 2 tint.
    const v1, -14997483
    if-ne p1, v1, :fx127_lime_dark_o_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_lime_dark_o_next
    const v1, -15374912
    if-ne p1, v1, :fx127_blue_light_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_blue_light_p_next
    const v1, -15906911
    if-ne p1, v1, :fx127_blue_light_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_blue_light_v_next
    const v1, -2693899
    if-ne p1, v1, :fx127_blue_light_c_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_blue_light_c_next
    const v1, -4464901
    if-ne p1, v1, :fx127_blue_light_pa_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    return v0
    :fx127_blue_light_pa_next
    const v1, -7288071
    if-ne p1, v1, :fx127_blue_dark_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_blue_dark_p_next
    const v1, -10177034
    if-ne p1, v1, :fx127_blue_dark_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_blue_dark_v_next
    const v1, -14861738
    if-ne p1, v1, :fx127_blue_dark_c_next
    if-eqz p2, :fx127_blue_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_blue_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_blue_dark_c_next
    const v1, -16047816
    if-ne p1, v1, :fx127_blue_dark_o_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_blue_dark_o_next
    const v1, -16746133
    if-ne p1, v1, :fx127_teal_light_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_teal_light_p_next
    const v1, -16750244
    if-ne p1, v1, :fx127_teal_light_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_teal_light_v_next
    const v1, -3348254
    if-ne p1, v1, :fx127_teal_light_c_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_teal_light_c_next
    const v1, -5054501
    if-ne p1, v1, :fx127_teal_light_pa_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    return v0
    :fx127_teal_light_pa_next
    const v1, -8336444
    if-ne p1, v1, :fx127_teal_dark_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_teal_dark_p_next
    const v1, -11684180
    if-ne p1, v1, :fx127_teal_dark_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_teal_dark_v_next
    const v1, -15253446
    if-ne p1, v1, :fx127_teal_dark_c_next
    if-eqz p2, :fx127_teal_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_teal_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_teal_dark_c_next
    const v1, -16375009
    if-ne p1, v1, :fx127_teal_dark_o_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_teal_dark_o_next
    const v1, -10011977
    if-ne p1, v1, :fx127_purple_light_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_purple_light_p_next
    const v1, -11457112
    if-ne p1, v1, :fx127_purple_light_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_purple_light_v_next
    const v1, -1844746
    if-ne p1, v1, :fx127_purple_light_c_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_purple_light_c_next
    const v1, -3029783
    if-ne p1, v1, :fx127_purple_light_pa_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    return v0
    :fx127_purple_light_pa_next
    const v1, -5005861
    if-ne p1, v1, :fx127_purple_dark_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_purple_dark_p_next
    const v1, -6982195
    if-ne p1, v1, :fx127_purple_dark_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_purple_dark_v_next
    const v1, -13161902
    if-ne p1, v1, :fx127_purple_dark_c_next
    if-eqz p2, :fx127_purple_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_purple_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_purple_dark_c_next
    const v1, -14413753
    if-ne p1, v1, :fx127_purple_dark_o_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_purple_dark_o_next
    const v1, -4056997
    if-ne p1, v1, :fx127_pink_light_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_pink_light_p_next
    const v1, -5434281
    if-ne p1, v1, :fx127_pink_light_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_pink_light_v_next
    const v1, -469021
    if-ne p1, v1, :fx127_pink_light_c_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_pink_light_c_next
    const v1, -476208
    if-ne p1, v1, :fx127_pink_light_pa_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    return v0
    :fx127_pink_light_pa_next
    const v1, -749647
    if-ne p1, v1, :fx127_pink_dark_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_pink_dark_p_next
    const v1, -1023342
    if-ne p1, v1, :fx127_pink_dark_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_pink_dark_v_next
    const v1, -11393990
    if-ne p1, v1, :fx127_pink_dark_c_next
    if-eqz p2, :fx127_pink_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_pink_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_pink_dark_c_next
    const v1, -12776930
    if-ne p1, v1, :fx127_pink_dark_o_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_pink_dark_o_next
    const v1, -1683200
    if-ne p1, v1, :fx127_orange_light_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_orange_light_p_next
    const v1, -4246004
    if-ne p1, v1, :fx127_orange_light_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_orange_light_v_next
    const v1, -269357
    if-ne p1, v1, :fx127_orange_light_c_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_orange_light_c_next
    const v1, -13124
    if-ne p1, v1, :fx127_orange_light_pa_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPale:I
    return v0
    :fx127_orange_light_pa_next
    const v1, -18611
    if-ne p1, v1, :fx127_orange_dark_p_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palPrimary:I
    return v0
    :fx127_orange_dark_p_next
    const v1, -22746
    if-ne p1, v1, :fx127_orange_dark_v_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palVariant:I
    return v0
    :fx127_orange_dark_v_next
    const v1, -11258854
    if-ne p1, v1, :fx127_orange_dark_c_next
    if-eqz p2, :fx127_orange_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_orange_dark_c_bg
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palContainer:I
    return v0
    :fx127_orange_dark_c_next
    const v1, -12967936
    if-ne p1, v1, :fx127_orange_dark_o_next
    sget v0, Lcom/rrs/dravion/ui/DravionAccent;->palOnPrimary:I
    return v0
    :fx127_orange_dark_o_next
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
    if-eqz v0, :gradient_part
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v2
    if-eq v1, v2, :gradient_part
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    :gradient_part
    # Fix133: gradient fills (slider progress track) have no solid
    # colour, so they stayed olive under a custom blue accent.
    # Map each gradient stop; fixed hue-slider stops are not in
    # any accent palette, so mapColor leaves them unchanged.
    :try_grad_start
    const-class v0, Landroid/graphics/drawable/GradientDrawable;
    const-string v1, "getColors"
    const/4 v2, 0x0
    new-array v2, v2, [Ljava/lang/Class;
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v1, 0x0
    new-array v1, v1, [Ljava/lang/Object;
    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :stroke_part
    check-cast v0, [I
    array-length v1, v0
    const/4 v2, 0x0
    const/4 v3, 0x0
    :grad_loop
    if-ge v2, v1, :grad_done
    aget v4, v0, v2
    const/4 v5, 0x0
    invoke-static {p0, v4, v5}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v5
    if-eq v4, v5, :grad_next
    aput v5, v0, v2
    const/4 v3, 0x1
    :grad_next
    add-int/lit8 v2, v2, 0x1
    goto :grad_loop
    :grad_done
    if-eqz v3, :stroke_part
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V
    :try_grad_end
    .catch Ljava/lang/Exception; {:try_grad_start .. :try_grad_end} :grad_catch
    goto :stroke_part
    :grad_catch
    move-exception v0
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
    # Fix132: plain colour backgrounds bypassed retint too.
    instance-of v0, p1, Landroid/graphics/drawable/ColorDrawable;
    if-eqz v0, :check_inset2
    check-cast p1, Landroid/graphics/drawable/ColorDrawable;
    invoke-virtual {p1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I
    move-result v1
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v2
    if-eq v1, v2, :done
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V
    goto :done
    :check_inset2
    # Fix133: ClipDrawable wraps the slider progress gradient.
    instance-of v0, p1, Landroid/graphics/drawable/ClipDrawable;
    if-eqz v0, :check_inset3
    check-cast p1, Landroid/graphics/drawable/ClipDrawable;
    invoke-virtual {p1}, Landroid/graphics/drawable/ClipDrawable;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    goto :done
    :check_inset3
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
    # Fix124: retint for preset accents too, not only custom. The
    # overlay+recreate path is primary; this maps any lime-base
    # surface that survived inflation onto the selected palette, so
    # a picked preset/custom colour visibly applies everywhere even
    # if an overlay or recreate is delayed. Dynamic ON = system
    # palette wins, no retint.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :done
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
    # Fix133: foreground drawables (XML ripples) retint too.
    invoke-virtual {p1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    # Fix132: CardView surface is NOT a GradientDrawable background
    # (RoundRectDrawable via cardBackgroundColor), so retintDrawable
    # never touched it: Categories cards stayed pale green under a
    # custom blue accent while header/dock (shape drawables) matched.
    # Map the card colour state list like every other surface.
    instance-of v0, p1, Landroidx/cardview/widget/CardView;
    if-eqz v0, :check_button
    move-object v1, p1
    check-cast v1, Landroidx/cardview/widget/CardView;
    invoke-virtual {v1}, Landroidx/cardview/widget/CardView;->getCardBackgroundColor()Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0x0
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAccent;->mapCsl(Landroid/content/Context;Landroid/content/res/ColorStateList;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :check_button
    invoke-virtual {v1, v2}, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(Landroid/content/res/ColorStateList;)V
    :check_button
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
    if-eqz v2, :progress_drawables
    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V
    :progress_drawables
    # Fix133: SeekBar progress/indeterminate/thumb drawables were
    # never visited: overlay-size + vibration sliders stayed olive
    # under custom accent. Hue track stops map to themselves.
    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    instance-of v2, v1, Landroid/widget/SeekBar;
    if-eqz v2, :check_image
    move-object v2, v1
    check-cast v2, Landroid/widget/SeekBar;
    invoke-virtual {v2}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAccent;->retintDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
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
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :done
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


# Fix211: in-app logo vector glyph = exact accent primary (preset,
# custom derived and Dynamic palette alike); circle = accent
# container so the glyph stays readable. Launcher icon unchanged.
.method public static tintLogo211(Landroid/content/Context;Landroid/view/View;Landroid/view/View;)V
    .locals 5
    if-eqz p0, :done
    if-eqz p1, :done
    if-eqz p2, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->container(Landroid/content/Context;)I
    move-result v0
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    instance-of v2, v1, Landroid/graphics/drawable/GradientDrawable;
    if-eqz v2, :new_bg
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    check-cast v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    goto :glyph
    :new_bg
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :glyph
    instance-of v1, p2, Landroid/widget/ImageView;
    if-eqz v1, :try_end
    move-object v1, p2
    check-cast v1, Landroid/widget/ImageView;
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageTintMode(Landroid/graphics/PorterDuff$Mode;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static tintLogoInTree211(Landroid/content/Context;Landroid/view/View;)V
    .locals 4
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    const-string v0, "dr_logo_frame"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :try_end
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    const-string v0, "dr_logo_image"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :try_end
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->tintLogo211(Landroid/content/Context;Landroid/view/View;Landroid/view/View;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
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
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionAccent;->tintLogoInTree211(Landroid/content/Context;Landroid/view/View;)V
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
