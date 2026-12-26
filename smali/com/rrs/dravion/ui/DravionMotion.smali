.class public final Lcom/rrs/dravion/ui/DravionMotion;
.super Ljava/lang/Object;
.source "DravionMotion.java"

# Fix49: colored shadows + accent ripples + rich animations,
# controlled by Appearance switch dr_motion_fx (default ON).
# OFF = Fix48 calm solid UI. All entry points are isolated
# (try/catchall) so motion can never break a screen, and page
# animations are incoming-only (outgoing already gone) so no
# ghosting/overlap can return.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static enabled(Landroid/content/Context;)Z
    .locals 3
    if-eqz p0, :off
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_motion_fx"
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :catch
    move-exception v0
    :off
    const/4 v0, 0x0
    return v0
.end method


.method public static shadowLevel(Landroid/content/Context;)I
    .locals 3
    const/4 v0, 0x3
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_shadow_level"
    const-string v0, "glow"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "off"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :check_subtle
    const/4 v0, 0x0
    goto :done_try
    :check_subtle
    const-string v2, "subtle"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :check_strong
    const/4 v0, 0x1
    goto :done_try
    :check_strong
    const-string v2, "strong"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :glow
    const/4 v0, 0x2
    goto :done_try
    :glow
    const/4 v0, 0x3
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/4 v0, 0x3
    :done
    return v0
.end method

.method public static shadowColor(Landroid/content/Context;II)I
    .locals 6
    # Fix67: theme-aware outline shadow color. Light keeps the full
    # accent glow. Dark accent primaries are pale (readable on dark
    # surfaces), so using them raw as shadow color painted a pale
    # green halo around every tile/card/dock in dark mode. Dark now
    # uses a heavily darkened accent tint (Glow still tinted, never
    # pale); AMOLED is near-black, separation from surface contrast.
    if-eqz p0, :light
    const/4 v5, 0x0
    const/16 v0, 0x64
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :try_end
    const/4 v5, 0x1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :dark_scale
    const/16 v0, 0xc
    const/4 v1, 0x3
    if-lt p2, v1, :try_end
    const/16 v0, 0x12
    goto :try_end
    :dark_scale
    const/16 v0, 0x16
    const/4 v1, 0x1
    if-le p2, v1, :try_end
    const/16 v0, 0x20
    const/4 v1, 0x2
    if-le p2, v1, :try_end
    const/16 v0, 0x2d
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :decide
    :catch
    move-exception v1
    const/4 v5, 0x0
    :decide
    if-eqz v5, :light
    # r = ((accent >> 16) & 0xff) * scale / 100, same for g, b
    shr-int/lit8 v1, p1, 0x10
    and-int/lit16 v1, v1, 0xff
    mul-int/2addr v1, v0
    const/16 v2, 0x64
    div-int/2addr v1, v2
    shl-int/lit8 v1, v1, 0x10
    shr-int/lit8 v3, p1, 0x8
    and-int/lit16 v3, v3, 0xff
    mul-int/2addr v3, v0
    div-int/2addr v3, v2
    shl-int/lit8 v3, v3, 0x8
    and-int/lit16 v4, p1, 0xff
    mul-int/2addr v4, v0
    div-int/2addr v4, v2
    or-int/2addr v1, v3
    or-int/2addr v1, v4
    const v2, -0x1000000
    or-int/2addr v1, v2
    return v1
    :light
    return p1
.end method

.method public static themedElevationDp(Landroid/content/Context;II)I
    .locals 3
    # Fix67: dark shadows sit lower (a high elevation spreads the
    # shadow wide, which read as halo in dark mode); AMOLED lowest.
    # Level Off is handled by callers (elevation 0); dp<=0 unchanged.
    if-eqz p0, :done
    if-lez p1, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done_try
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :dark_dp
    const/4 v0, 0x3
    div-int/2addr p1, v0
    goto :clamp
    :dark_dp
    mul-int/lit8 p1, p1, 0x3
    const/4 v0, 0x5
    div-int/2addr p1, v0
    :clamp
    if-gtz p1, :done_try
    const/4 p1, 0x1
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return p1
.end method

.method public static rippleEnabled(Landroid/content/Context;)Z
    .locals 3
    const/4 v0, 0x1
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_ripple_fx"
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/4 v0, 0x1
    :done
    return v0
.end method

.method public static hapticsEnabled(Landroid/content/Context;)Z
    .locals 3
    # Fix101: vibrations default OFF on first install; saved choice preserved.
    const/4 v0, 0x0
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_haptic_fx"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/4 v0, 0x0
    :done
    return v0
.end method

.method public static hapticStrength(Landroid/content/Context;)I
    .locals 4
    # Fix130: slider strength 0..100. Absent = migrate old level
    # light 25 / medium 55 / strong 90 (old backups restore level,
    # strength removed on restore so this derives it).
    const/16 v0, 0x19
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_haptic_strength"
    const/4 v3, -0x1
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    if-ltz v0, :migrate
    const/16 v1, 0x64
    if-le v0, v1, :done_try
    move v0, v1
    goto :done_try
    :migrate
    const-string v2, "dr_haptic_level"
    const-string v3, "light"
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "medium"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :check_strong
    const/16 v0, 0x37
    goto :done_try
    :check_strong
    const-string v2, "strong"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :light
    const/16 v0, 0x5a
    goto :done_try
    :light
    const/16 v0, 0x19
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/16 v0, 0x19
    :done
    return v0
.end method

.method public static previewHaptic(Landroid/content/Context;I)V
    .locals 5
    if-eqz p0, :done
    :try_start
    const-string v0, "vibrator"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    if-eqz v0, :done_try
    # amplitude 30..255 from strength 0..100, 45ms one shot
    mul-int/lit8 v1, p1, 0x2
    add-int/lit8 v1, v1, 0x1e
    const/16 v2, 0xff
    if-le v1, v2, :amp_ok
    move v1, v2
    :amp_ok
    const-wide/16 v2, 0x2d
    invoke-static {v2, v3, v1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static hapticLevel(Landroid/content/Context;)I
    .locals 2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->hapticStrength(Landroid/content/Context;)I
    move-result v0
    const/16 v1, 0x22
    if-ge v0, v1, :check_med
    const/4 v0, 0x0
    return v0
    :check_med
    const/16 v1, 0x48
    if-ge v0, v1, :strong
    const/4 v0, 0x1
    return v0
    :strong
    const/4 v0, 0x2
    return v0
.end method

.method public static installTouch(Landroid/view/View;)V
    .locals 4
    if-eqz p0, :done
    :try_start
    # Fix54: keyed tag, never the plain tag. Category card roots
    # (b3/b) and detail rows (b3/a) store their ViewHolder in the
    # plain tag and read it back on recycle; the old guard refused
    # any non-null plain tag, so those leaves got ripple foreground
    # but no Touch listener (no pressed state/scale/vibration), and
    # overwriting the plain tag would break recycling. The keyed
    # tag (dr_motion_touch_tag id, same pattern as
    # dr_retint_listener) is independent of the holder tag.
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :done_try
    const-string v1, "dr_motion_touch_tag"
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :done_try
    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v2
    if-nez v2, :done_try
    new-instance v2, Lcom/rrs/dravion/ui/DravionMotion$Touch;
    invoke-direct {v2}, Lcom/rrs/dravion/ui/DravionMotion$Touch;-><init>()V
    invoke-virtual {p0, v1, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v3
    :done
    return-void
.end method

.method public static duration(Landroid/content/Context;)J
    .locals 4
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :zero
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->animation(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "low"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_high
    const-wide/16 v0, 0xfa
    return-wide v0
    :check_high
    const-string v1, "high"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :medium
    const-wide/16 v0, 0xfa
    return-wide v0
    :medium
    const-wide/16 v0, 0xfa
    return-wide v0
    :zero
    const-wide/16 v0, 0x0
    return-wide v0
.end method

.method public static applyActivity(Landroid/app/Activity;)V
    .locals 2
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :done_try
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionMotion;->applyTree(Landroid/content/Context;Landroid/view/View;)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static applyDialog(Landroid/app/Dialog;)V
    .locals 3
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :done_try
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionMotion;->applyTree(Landroid/content/Context;Landroid/view/View;)V
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionMotion;->sheetIn(Landroid/content/Context;Landroid/app/Dialog;)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static applyTree(Landroid/content/Context;Landroid/view/View;)V
    .locals 1
    if-eqz p0, :done
    if-eqz p1, :done
    const/4 v0, 0x0
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionMotion;->applyDepth(Landroid/content/Context;Landroid/view/View;I)V
    :done
    return-void
.end method


.method public static applyLeaf(Landroid/content/Context;Landroid/view/View;)V
    .locals 1
    if-eqz p0, :done
    if-eqz p1, :done
    const/16 v0, 0x3e7
    :try_start
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionMotion;->applyOne(Landroid/content/Context;Landroid/view/View;I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static applyDepth(Landroid/content/Context;Landroid/view/View;I)V
    .locals 5
    if-eqz p1, :done
    const/16 v0, 0xc
    if-gt p2, v0, :done
    :try_start
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionMotion;->applyOne(Landroid/content/Context;Landroid/view/View;I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :children
    :catch
    move-exception v0
    :children
    instance-of v0, p1, Landroid/view/ViewGroup;
    if-eqz v0, :done
    check-cast p1, Landroid/view/ViewGroup;
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    const/4 v2, 0x0
    :loop
    if-ge v2, v1, :done
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    add-int/lit8 v4, p2, 0x1
    invoke-static {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionMotion;->applyDepth(Landroid/content/Context;Landroid/view/View;I)V
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    return-void
.end method

.method private static nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    if-eqz p0, :no
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method

.method private static clearRipple(Landroid/view/View;)V
    .locals 2
    # Fix65 bug hunt: Ripple/Motion OFF must also remove XML
    # selectableItemBackground foreground ripple and MaterialButton
    # built-in ripple, not just skip adding the accent ripple.
    if-eqz p0, :done
    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v0, v0, Landroid/graphics/drawable/RippleDrawable;
    if-eqz v0, :check_button
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V
    :check_button
    instance-of v0, p0, Lcom/google/android/material/button/MaterialButton;
    if-eqz v0, :done
    check-cast p0, Lcom/google/android/material/button/MaterialButton;
    const/4 v0, 0x0
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButton;->setRippleColor(Landroid/content/res/ColorStateList;)V
    :done
    return-void
.end method

.method private static installGooey(Landroid/content/Context;Landroid/view/View;)V
    .locals 10
    instance-of v0, p1, Landroid/widget/Switch;
    if-eqz v0, :done
    const-string v0, "dr_gooey_tag"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :done
    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :install
    instance-of v2, v1, Lcom/rrs/dravion/ui/DravionGooeyThumb;
    if-eqz v2, :install
    check-cast v1, Lcom/rrs/dravion/ui/DravionGooeyThumb;
    # Fix133: refresh colours too (accent change without recreate
    # left the thumb on the old accent), not only duration.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I
    move-result v3
    const-string v4, "drMuted"
    const/4 v5, 0x0
    const v6, -0x6b6b6c
    invoke-static {p0, v4, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v4
    const-string v5, "drMono"
    const/4 v6, 0x0
    const v7, -0x6b6b6c
    invoke-static {p0, v5, v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v5
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->refreshColors(IIII)V
    invoke-virtual {v1, p0}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->refreshDuration(Landroid/content/Context;)V
    goto :done
    :install
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I
    move-result v3
    # Fix133: OFF thumb = solid drMuted on drCardInner track with
    # drMono rim (was drCardInner on drCardInner: pale invisible).
    const-string v4, "drMuted"
    const/4 v5, 0x0
    const v6, -0x6b6b6c
    invoke-static {p0, v4, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v4
    const-string v5, "drMono"
    const/4 v6, 0x0
    const v7, -0x6b6b6c
    invoke-static {p0, v5, v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v5
    # ctor range v4..v9 = thumb,ctx,primary,onPrimary,off,outline
    move v9, v5
    move v8, v4
    move v7, v3
    move v6, v2
    move-object v5, p0
    new-instance v4, Lcom/rrs/dravion/ui/DravionGooeyThumb;
    invoke-direct/range {v4 .. v9}, Lcom/rrs/dravion/ui/DravionGooeyThumb;-><init>(Landroid/content/Context;IIII)V
    check-cast p1, Landroid/widget/Switch;
    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z
    move-result v1
    invoke-virtual {v4, v1}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->setInitial(Z)V
    invoke-virtual {p1, v4}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p1, v0, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    :done
    return-void
.end method

.method private static applyOne(Landroid/content/Context;Landroid/view/View;I)V
    .locals 10
    const/4 v9, 0x0
    const/16 v8, 0x3e7
    if-ne p2, v8, :not_forced
    const/4 v9, 0x1
    :not_forced
    # depth 0 = decor root: never shadow/ripple it
    if-eqz p2, :done
    # Fix131: gooey thumb for EVERY Switch before Motion-OFF and
    # clickable gates (Service/Touch clickable=false were static).
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionMotion;->installGooey(Landroid/content/Context;Landroid/view/View;)V
    # Fix141: scroll guard on every scroller (also Motion OFF:
    # a frozen press transform must still clear on scroll).
    instance-of v2, p1, Landroid/widget/ScrollView;
    if-nez v2, :scroll_guard
    instance-of v2, p1, Landroid/widget/HorizontalScrollView;
    if-nez v2, :scroll_guard
    instance-of v2, p1, Landroidx/core/widget/NestedScrollView;
    if-eqz v2, :scroll_guard_done
    :scroll_guard
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMotion;->installScrollGuard(Landroid/view/View;)V
    :scroll_guard_done
    # Fix52: system widget haptics follow the toggle too, not just Touch
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :haptic_sync
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->hapticsEnabled(Landroid/content/Context;)Z
    move-result v2
    :haptic_sync
    invoke-virtual {p1, v2}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :motion_on
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMotion;->clearRipple(Landroid/view/View;)V
    # Fix133: Motion OFF also cancels/resets any frozen transform.
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMotion;->resetView(Landroid/view/View;)V
    # Fix67 bug hunt: Motion OFF must also drop any elevation shadow
    # already on the view (toggle without recreate kept the glow).
    # Fix159: Service row = Settings card style, Motion OFF
    # elevation 0 like Show refresh rate row (no exception).
    :motion_off_zero
    const/4 v2, 0x0
    int-to-float v2, v2
    invoke-virtual {p1, v2}, Landroid/view/View;->setElevation(F)V
    invoke-virtual {p1, v2}, Landroid/view/View;->setTranslationZ(F)V
    goto :done
    :motion_on
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    # id entry name (may throw for generated ids)
    const-string v1, ""
    :try_name_start
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v2
    if-lez v2, :name_done
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    move-result-object v1
    :name_done
    :try_name_end
    .catchall {:try_name_start .. :try_name_end} :name_catch
    goto :name_ready
    :name_catch
    move-exception v2
    const-string v1, ""
    :name_ready
    # Fix142: header/dock glow strips removed (user reversal).
    invoke-virtual {p1}, Landroid/view/View;->isClickable()Z
    move-result v2
    # Fix50: containers/scrollers/pager never ripple, scale or shadow.
    # GridView/ListView/ViewPager/ScrollView are clickable, which made
    # the whole page ripple and press-scale (duplication on scroll).
    instance-of v2, p1, Landroid/widget/AdapterView;
    if-nez v2, :clear_done
    instance-of v2, p1, Landroid/widget/ScrollView;
    if-nez v2, :clear_done
    instance-of v2, p1, Landroid/widget/HorizontalScrollView;
    if-nez v2, :clear_done
    # Fix130: NestedScrollView was missing (Appearance root) and
    # SeekBar got a foreground ripple over the whole slider.
    instance-of v2, p1, Landroidx/core/widget/NestedScrollView;
    if-nez v2, :clear_done
    instance-of v2, p1, Landroid/widget/SeekBar;
    if-nez v2, :clear_done
    instance-of v2, p1, Landroidx/viewpager/widget/ViewPager;
    if-nez v2, :clear_done
    instance-of v2, p1, Landroidx/recyclerview/widget/RecyclerView;
    if-nez v2, :clear_done
    invoke-virtual {p1}, Landroid/view/View;->isClickable()Z
    move-result v2
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    # ---- colored shadow ----
    if-eqz v3, :shadow_done
    # Fix65: segmented pills/chips cast the accent shadow only when
    # selected; unselected are transparent on the theme track and
    # must not cast a pill-shaped shadow. Ripple/haptic below still
    # apply to every segment.
    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z
    move-result v4
    if-nez v4, :segment_shadow_ok
    const-string v5, "dr_theme_"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_done
    const-string v5, "dr_grid_"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_done
    const-string v5, "dr_anim_"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_done
    const-string v5, "dr_shadow_"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_done
    const-string v5, "dr_haptic_light"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_done
    const-string v5, "dr_haptic_medium"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_done
    const-string v5, "dr_haptic_strong"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_done
    const-string v5, "dr_seg_"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_done
    const-string v5, "dr_chip_"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_done
    :segment_shadow_ok
    instance-of v4, p1, Landroid/widget/EditText;
    if-nez v4, :shadow_done
    instance-of v4, p1, Landroid/widget/CompoundButton;
    if-nez v4, :shadow_done
    # Fix55: small pill buttons (Granted/Grant) get no elevation
    # shadow -- it rendered as a square clipped box behind the
    # pill. Ripple/press/haptic below still apply.
    instance-of v4, p1, Landroid/widget/Button;
    if-nez v4, :shadow_done
    instance-of v4, p1, Landroid/widget/ImageButton;
    if-nez v4, :shadow_done
    # Fix139: sheet title/Cancel/container flat, no shadow band.
    # Cancel is clickable (shadow wanted) and design_bottom_sheet
    # name contains "sheet"; both drew divider/duplicate layers.
    # Fix228: Diagnostics log card flat -- tall last card, its
    # glow shadow blobbed grey at the log end above the dock.
    # Retint/motion walk must not re-add elevation here.
    const-string v5, "dr_diag_card"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :flat_no_shadow
    const-string v5, "cancel_button"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :flat_no_shadow
    const-string v5, "dr_rate_title"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :flat_no_shadow
    const-string v5, "design_bottom_sheet"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :flat_done
    :flat_no_shadow
    const/4 v4, 0x0
    int-to-float v4, v4
    invoke-virtual {p1, v4}, Landroid/view/View;->setElevation(F)V
    invoke-virtual {p1, v4}, Landroid/view/View;->setTranslationZ(F)V
    goto :shadow_done
    :flat_done
    const/4 v4, 0x0
    if-nez v9, :shadow_wanted
    if-nez v2, :shadow_wanted
    const-string v5, "dock"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_wanted
    const-string v5, "card"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_wanted
    const-string v5, "search"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_wanted
    const-string v5, "tile"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :shadow_wanted
    const-string v5, "sheet"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :shadow_done
    :shadow_wanted
    # Fix51 glow: diffuse accent shadow, level Off/Subtle/Strong/Glow
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->shadowLevel(Landroid/content/Context;)I
    move-result v4
    if-nez v4, :level_on
    const/4 v4, 0x0
    int-to-float v4, v4
    invoke-virtual {p1, v4}, Landroid/view/View;->setElevation(F)V
    invoke-virtual {p1, v4}, Landroid/view/View;->setTranslationZ(F)V
    goto :shadow_done
    :level_on
    # Fix55: softer glow (was Subtle 4 / Strong 10 / Glow 14) so
    # the shadow fades inside the wider 24dp side padding instead
    # of clipping hard at the screen edges.
    const/4 v5, 0x4
    const/4 v6, 0x1
    if-eq v4, v6, :elev_dp
    const/16 v5, 0x8
    const/4 v6, 0x2
    if-eq v4, v6, :elev_dp
    const/16 v5, 0xa
    :elev_dp
    const-string v6, "dock"
    invoke-static {v1, v6}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :elev_ready
    # Fix229: Samsung nav-bar photo -- dock Glow elevation was
    # 10+4=14dp (+7dp translationZ), One UI cast it as a huge
    # dark SQUARE slab behind/around the pill above the 3-button
    # nav bar. Dock shadow now capped like large cards:
    # Subtle 2 / Strong 3 / Glow 4dp. Accent glow inside the
    # dock drawable + top pill unchanged.
    const/4 v5, 0x2
    const/4 v6, 0x1
    if-eq v4, v6, :elev_ready
    const/4 v5, 0x3
    const/4 v6, 0x2
    if-eq v4, v6, :elev_ready
    const/4 v5, 0x4
    :elev_ready
    # Fix56: large cards (_card) get soft low elevation so shadow
    # fades inside 28dp side padding instead of clipping hard at
    # screen edges. Tiles/rows/search/dock keep glow levels.
    const-string v6, "_card"
    invoke-static {v1, v6}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :elev_final
    const/4 v5, 0x2
    const/4 v6, 0x1
    if-eq v4, v6, :elev_final
    const/4 v5, 0x3
    const/4 v6, 0x2
    if-eq v4, v6, :elev_final
    const/4 v5, 0x4
    :elev_final
    # Fix68: grid tiles (forced leaf v9, only TileAdapter applyLeaf).
    # Dark/AMOLED: NO elevation at all -- overlapping dark shadows
    # formed diamond/blob patterns between icons; tiles separate by
    # drCard surface vs window. Light: cap 2/3/4dp (was 4/8/10) so
    # shadows stay inside the 12dp grid spacing, no overlap.
    if-eqz v9, :elev_theme
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v6
    if-eqz v6, :tile_light_cap
    const/4 v6, 0x0
    int-to-float v6, v6
    invoke-virtual {p1, v6}, Landroid/view/View;->setElevation(F)V
    invoke-virtual {p1, v6}, Landroid/view/View;->setTranslationZ(F)V
    goto :shadow_done
    :tile_light_cap
    const/4 v5, 0x2
    const/4 v6, 0x1
    if-eq v4, v6, :elev_theme
    const/4 v5, 0x3
    const/4 v6, 0x2
    if-eq v4, v6, :elev_theme
    const/4 v5, 0x4
    :elev_theme
    # Fix67: theme-aware elevation + shadow color (v4=level, v5=dp,
    # v0=accent). Dark/AMOLED: lower, dark-tinted, no pale halo.
    move v6, v4
    invoke-static {p0, v5, v4}, Lcom/rrs/dravion/ui/DravionMotion;->themedElevationDp(Landroid/content/Context;II)I
    move-result v5
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    int-to-float v4, v4
    invoke-virtual {p1, v4}, Landroid/view/View;->setElevation(F)V
    const/high16 v5, 0x3f000000
    mul-float/2addr v5, v4
    invoke-virtual {p1, v5}, Landroid/view/View;->setTranslationZ(F)V
    invoke-static {p0, v0, v6}, Lcom/rrs/dravion/ui/DravionMotion;->shadowColor(Landroid/content/Context;II)I
    move-result v6
    invoke-virtual {p1, v6}, Landroid/view/View;->setOutlineAmbientShadowColor(I)V
    invoke-virtual {p1, v6}, Landroid/view/View;->setOutlineSpotShadowColor(I)V
    # Fix137: dock glow/pill spill OUTSIDE dock bounds; clipToOutline
    # clipped spill + top pill half. Dock clip false, shadow still
    # cast from elevation + DockBg roundRect outline. Others clip.
    const-string v5, "dock"
    invoke-static {v1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    :clip_off
    xor-int/lit8 v4, v4, 0x1
    invoke-virtual {p1, v4}, Landroid/view/View;->setClipToOutline(Z)V
    # Fix52: parent clipping stays ON so ripple/shadow stay bounded
    :shadow_done
    # ---- accent ripple + press scale + haptics ----
    # Fix51 root cause: adapter tiles/rows are not clickable
    # (AdapterView handles item click) so ripple was skipped.
    # Forced leaves (applyLeaf) get ripple/touch; touch returns
    # false so parent item click still fires.
    if-nez v9, :click_ok
    if-eqz v2, :done
    :click_ok
    instance-of v4, p1, Landroid/widget/CompoundButton;
    if-eqz v4, :not_compound
    # Fix131: gooey installed at applyOne top (see installGooey)
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMotion;->installTouch(Landroid/view/View;)V
    # Fix57: only RadioButton falls through to bounded ripple.
    # Other CompoundButtons (Switch/CheckBox/Toggle) keep old
    # behavior: Touch/haptic only, no ripple foreground/clip.
    # (CompoundButton extends Button, so fall-through reached
    # :ripple_ok via the Button check for every switch.)
    instance-of v4, p1, Landroid/widget/RadioButton;
    if-nez v4, :not_compound
    goto :done
    :not_compound
    instance-of v4, p1, Landroid/widget/EditText;
    if-nez v4, :done
    # Fix53: forced leaves (applyLeaf: app tiles, category cards,
    # detail rows) are non-clickable ViewGroups (AdapterView owns
    # the click), so the container exclusions and the ViewGroup
    # isClickable gate below sent them to :done with shadow only --
    # no ripple, no Touch, no press scale, no tap haptic. Forced
    # leaves go straight to ripple_ok; Touch returns false so the
    # AdapterView item click still fires.
    if-nez v9, :ripple_ok
    # Fix50 ripple allowlist: leaf controls only, never containers.
    const-string v4, "_card"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :clear_done
    const-string v4, "_root"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :clear_done
    const-string v4, "_page"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :clear_done
    const-string v4, "_scroll"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :clear_done
    const-string v4, "dr_dock"
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :clear_done
    const-string v4, "dr_chips"
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :clear_done
    const-string v4, "dr_header"
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :clear_done
    const-string v4, "dr_search_row"
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :clear_done
    const-string v4, "dr_view_segment"
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :clear_done
    instance-of v4, p1, Landroid/widget/Button;
    if-nez v4, :ripple_ok
    instance-of v4, p1, Landroid/widget/ImageButton;
    if-nez v4, :ripple_ok
    instance-of v4, p1, Landroid/view/ViewGroup;
    if-eqz v4, :ripple_ok
    # ViewGroup leaf controls (tiles/rows/cards/chips) by id keyword,
    # or unnamed adapter items (tile/category/detail rows via applyLeaf)
    if-eqz v2, :done
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v4
    # Fix130: unnamed clickable ViewGroup = container, never ripple
    # (was ripple_ok: whole-background ripple on button tap).
    if-eqz v4, :clear_done
    const-string v4, "row"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "chip"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "nav_"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "seg_"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "theme_"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "grid_"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "anim_"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "accent_"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "pill"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "filter"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "header_action"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "back"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "fab"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "tile"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "swatch"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "button"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "tab_"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "language"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "motion"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "amoled"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "battery_level"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "refresh_mode"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    const-string v4, "engine_pill"
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->nameHas(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :ripple_ok
    goto :done
    :ripple_ok
    # Fix61: clip ONLY when background exists. Background-less
    # RadioButtons have empty outline; clipToOutline clipped the
    # whole rate-picker row invisible (blank sheet on device).
    if-eqz v3, :clip_done
    const/4 v4, 0x1
    invoke-virtual {p1, v4}, Landroid/view/View;->setClipToOutline(Z)V
    :clip_done
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMotion;->installTouch(Landroid/view/View;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->rippleEnabled(Landroid/content/Context;)Z
    move-result v4
    if-nez v4, :ripple_on
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMotion;->clearRipple(Landroid/view/View;)V
    goto :press
    :ripple_on
    # Fix133: ripple = accent at 18% alpha. 45% filled the whole
    # pressed row solid accent and ghosted its text (video).
    const v4, 0xffffff
    and-int/2addr v4, v0
    const v5, 0x2e000000
    or-int/2addr v4, v5
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v4
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v6, 0x0
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    const/16 v6, 0x18
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v6
    int-to-float v6, v6
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const v6, -0x1
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;
    const/4 v7, 0x0
    invoke-direct {v6, v4, v7, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p1, v6}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V
    # Fix133: MaterialButton internal ripple matches the subtle
    # 18% foreground ripple (was full-strength theme ripple).
    instance-of v4, p1, Lcom/google/android/material/button/MaterialButton;
    if-eqz v4, :press
    const v4, 0xffffff
    and-int/2addr v4, v0
    const v5, 0x2e000000
    or-int/2addr v4, v5
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v4
    move-object v5, p1
    check-cast v5, Lcom/google/android/material/button/MaterialButton;
    invoke-virtual {v5, v4}, Lcom/google/android/material/button/MaterialButton;->setRippleColor(Landroid/content/res/ColorStateList;)V
    :press
    instance-of v4, p1, Landroid/widget/Button;
    if-nez v4, :press_ok
    instance-of v4, p1, Landroid/widget/ImageButton;
    if-eqz v4, :done
    :press_ok
    :try_anim_start
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    const-string v5, "dr_press_animator"
    const-string v6, "animator"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :done
    invoke-static {p0, v4}, Landroid/animation/AnimatorInflater;->loadStateListAnimator(Landroid/content/Context;I)Landroid/animation/StateListAnimator;
    move-result-object v4
    invoke-virtual {p1, v4}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V
    :try_anim_end
    .catchall {:try_anim_start .. :try_anim_end} :anim_catch
    goto :done
    :anim_catch
    move-exception v4
    :done
    return-void
    :clear_done
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMotion;->clearRipple(Landroid/view/View;)V
    return-void
.end method

.method public static resetTree(Landroid/view/View;I)V
    .locals 5
    # Fix141: cancel+reset every transformed/pressed descendant.
    # Only views actually mid-animation or pressed are touched, so
    # a scroll frame does no layout/invalidate work on clean rows.
    if-eqz p0, :done
    const/16 v0, 0xc
    if-gt p1, v0, :done
    :try_start
    invoke-virtual {p0}, Landroid/view/View;->isPressed()Z
    move-result v0
    if-nez v0, :reset
    # Alpha alone is NOT a trigger: dimmed rows set it on purpose.
    # Entrance pairs alpha with translation, press with scale.
    const/high16 v1, 0x3f800000
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F
    move-result v0
    cmpl-float v0, v0, v1
    if-nez v0, :reset
    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F
    move-result v0
    cmpl-float v0, v0, v1
    if-nez v0, :reset
    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F
    move-result v0
    const/4 v1, 0x0
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-nez v0, :reset
    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F
    move-result v0
    cmpl-float v0, v0, v1
    if-eqz v0, :children
    :reset
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->resetView(Landroid/view/View;)V
    :children
    instance-of v0, p0, Landroid/view/ViewGroup;
    if-eqz v0, :done_try
    check-cast p0, Landroid/view/ViewGroup;
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :done_try
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    add-int/lit8 v4, p1, 0x1
    invoke-static {v0, v4}, Lcom/rrs/dravion/ui/DravionMotion;->resetTree(Landroid/view/View;I)V
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static installScrollGuard(Landroid/view/View;)V
    .locals 4
    # Fix141: first scroll movement cancels entrance/press
    # animations in the scrolled content (ghost duplicate text).
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :done_try
    const-string v1, "dr_scroll_guard_tag"
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :done_try
    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v2
    if-nez v2, :done_try
    new-instance v2, Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;
    invoke-direct {v2}, Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;-><init>()V
    invoke-virtual {p0, v1, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v3
    :done
    return-void
.end method

.method public static resetView(Landroid/view/View;)V
    .locals 2
    # Fix133: cancel any in-flight entrance/stagger/pop/press
    # animator and restore identity transform. A cancelled
    # ViewPropertyAnimator otherwise freezes alpha/translation/
    # scale mid-flight, which read as duplicated ghost text
    # during tab transitions and Settings scrolling.
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V
    # Fix141: pressed/ripple state must clear too, or a cancelled
    # press (scroll intercept, non-clickable row) leaves the ripple
    # stuck on screen looking like a hang.
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Landroid/view/View;->setPressed(Z)V
    invoke-virtual {p0}, Landroid/view/View;->jumpDrawablesToCurrentState()V
    const/high16 v0, 0x3f800000
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V
    const/4 v0, 0x0
    int-to-float v0, v0
    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V
    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static pop(Landroid/content/Context;Landroid/view/View;)V
    .locals 6
    if-eqz p1, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    :try_start
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V
    # Fix130 jelly pop: squash X, stretch Y, overshoot back.
    const v0, 0x3f51eb85    # 0.82f
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V
    const v0, 0x3f8f5c29    # 1.12f
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000    # 1.0f
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->duration(Landroid/content/Context;)J
    move-result-wide v1
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/OvershootInterpolator;
    const v2, 0x40000000    # 2.0f
    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/rrs/dravion/ui/DravionMotion$Reset;
    invoke-direct {v1, p1}, Lcom/rrs/dravion/ui/DravionMotion$Reset;-><init>(Landroid/view/View;)V
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static enter(Landroid/content/Context;Landroid/view/View;I)V
    .locals 5
    # Fix130: page/tab entrance slide+fade (28dp, alpha .75)
    # so no ghost duplication (outgoing already GONE). Duration by
    # Animation Intensity; effects off = instant reset.
    if-eqz p1, :done
    :try_start
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :animate
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMotion;->resetView(Landroid/view/View;)V
    goto :done_try
    :animate
    const/4 v0, 0x0
    int-to-float v0, v0
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V
    const/16 v0, 0x30
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    int-to-float v0, v0
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0x0
    int-to-float v1, v1
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->duration(Landroid/content/Context;)J
    move-result-wide v1
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/rrs/dravion/ui/DravionMotion$Reset;
    invoke-direct {v1, p1}, Lcom/rrs/dravion/ui/DravionMotion$Reset;-><init>(Landroid/view/View;)V
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static stagger(Landroid/content/Context;Landroid/view/View;)V
    .locals 8
    # Fix130: card/row stagger inside sheets: alpha .7->1,
    # 16dp rise, 16ms step capped at 8 children. Effects off = reset.
    if-eqz p1, :done
    instance-of v0, p1, Landroid/view/ViewGroup;
    if-eqz v0, :done
    check-cast p1, Landroid/view/ViewGroup;
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v1, 0x0
    :loop
    if-ge v1, v0, :done_try
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :next
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V
    if-eqz v4, :reset
    const/16 v3, 0x8
    if-ge v1, v3, :reset
    const v3, 0x3f333333
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V
    const/16 v3, 0x10
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    const/high16 v5, 0x3f800000
    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    const/4 v5, 0x0
    int-to-float v5, v5
    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->duration(Landroid/content/Context;)J
    move-result-wide v5
    invoke-virtual {v3, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    mul-int/lit8 v5, v1, 0x10
    int-to-long v5, v5
    invoke-virtual {v3, v5, v6}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    new-instance v7, Lcom/rrs/dravion/ui/DravionMotion$Reset;
    invoke-direct {v7, v2}, Lcom/rrs/dravion/ui/DravionMotion$Reset;-><init>(Landroid/view/View;)V
    invoke-virtual {v3, v7}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v3
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V
    goto :next
    :reset
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionMotion;->resetView(Landroid/view/View;)V
    :next
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static sheetIn(Landroid/content/Context;Landroid/app/Dialog;)V
    .locals 4
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionSmooth;->sheetDialog(Landroid/app/Dialog;)V
    if-eqz p1, :done
    :try_start
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :done_try
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    const v1, 0x1020002
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :done_try
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-eqz v1, :done_try
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionMotion;->stagger(Landroid/content/Context;Landroid/view/View;)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method
