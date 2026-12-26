.class public final Lcom/rrs/dravion/views/DiagnosticsActivity;
.super Lh/e;
.source "DiagnosticsActivity.java"

# Fix72 Stage3: Diagnostics page, built in code (no new layout ids)
# with the Thor floating-header + card drawables used by Settings.
# Fix81: phone test Fix80 - Diagnostics crashed, Backup closed the
# app, restore-text failed. Every section/callback is now isolated:
# one failing card shows an error card instead of killing the page,
# Refresh/Clear/cycle/restore rebuild in place (no recreate()),
# SAF pickers fall back + toast, pending restore survives recreate.

.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private pendingJson:Ljava/lang/String;

.field private pendingBackupJson:Ljava/lang/String;

.field private statusView:Landroid/widget/TextView;

.field private pageMode:Ljava/lang/String;

.field private pendingLog:Ljava/lang/String;

.field public static host209:Landroid/app/Activity;
.field public static instance209:Lcom/rrs/dravion/views/DiagnosticsActivity;
.field public content209:Landroid/view/View;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Lh/e;-><init>()V
    return-void
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionUi;->wrapContext(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p1
    invoke-super {p0, p1}, Lh/e;->attachBaseContext(Landroid/content/Context;)V
    return-void
.end method

.method public finish()V
    .locals 1
    sget-object v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;
    if-eqz v0, :diag_finish_normal
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmooth;->closeInAppPage(Landroid/app/Activity;)Z
    return-void
    :diag_finish_normal
    invoke-super {p0}, Lh/e;->finish()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBackTransition(Landroid/app/Activity;)V
    return-void
.end method

.method private ctx212()Landroid/app/Activity;
    .locals 1
    # Fix212: in-app Diagnostics instance is unattached (no theme/
    # window); every view/drawable/colour must be built with the
    # real host Activity or the page renders white/plain. The
    # DiagnosticsActivity itself stays the click/checked listener.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->host211(Landroid/app/Activity;)Landroid/app/Activity;
    move-result-object v0
    return-object v0
.end method

.method private dp(I)I
    .locals 1
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v0
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result p1
    return p1
.end method

.method private col(Ljava/lang/String;I)I
    .locals 2
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v1
    const/4 v0, 0x0
    invoke-static {v1, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result p1
    return p1
.end method

.method private text(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 4
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v3
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    int-to-float p2, p2
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V
    const-string v1, "colorOnBackground"
    const v2, -0x1000000
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->col(Ljava/lang/String;I)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    return-object v0
.end method

.method private bold(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 1
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    return-object p1
.end method

.method private muted(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 2
    const-string v0, "drMuted"
    const v1, -0x777778
    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->col(Ljava/lang/String;I)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V
    return-object p1
.end method

.method private card()Landroid/widget/LinearLayout;
    .locals 5
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v4
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x14
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v1
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const-string v1, "dr_card_full_bg"
    invoke-static {v4, v1}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    # Fix106: id name contains _card so DravionMotion gives the
    # same themed accent shadow as Settings cards (respecting
    # shadow level/motion/theme) and explicitly NO ripple
    # (_card is excluded from ripple). All Diagnostics/Backup/
    # Schedules cards come from this one card() method.
    const v1, 0x7f090227
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setId(I)V
    # Fix102: diagnosis card had no shadow (no elevation).
    const/4 v1, 0x4
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setElevation(F)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v2, 0x14
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v2
    const/4 v3, 0x0
    const/16 v2, 0x14
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v2
    invoke-virtual {v1, v2, v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method private addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    const/16 v0, 0xc
    invoke-direct {p0, p2, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->muted(Landroid/widget/TextView;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const/16 v0, 0x10
    invoke-direct {p0, p3, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v0
    const/16 v1, 0xe
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v1
    const/4 v2, 0x0
    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method private button(Ljava/lang/String;I)Landroid/widget/Button;
    .locals 6
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v5
    new-instance v0, Landroid/widget/Button;
    invoke-direct {v0, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    # Fix213: accent pill (runtime primary + onPrimary), app
    # Apply-button jaisa; preset olive + dark text mismatch band.
    invoke-static {v5}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v1
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v1, 0x64
    invoke-static {v5, v1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-static {v5}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const/16 v1, 0x30
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 0x0
    const/4 v3, -0x2
    const v4, 0x3f800000
    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/4 v2, 0x4
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v2
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method private actualHz()Ljava/lang/String;
    .locals 3
    const-string v0, "-"
    :try_start
    invoke-virtual {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->getDisplay()Landroid/view/Display;
    move-result-object v1
    if-eqz v1, :done
    invoke-virtual {v1}, Landroid/view/Display;->getRefreshRate()F
    move-result v1
    invoke-static {v1}, Ljava/lang/Math;->round(F)I
    move-result v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v1, " Hz (display now)"
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v1
    return-object v0
.end method


.method private mode()Ljava/lang/String;
    .locals 2
    iget-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pageMode:Ljava/lang/String;
    if-nez v0, :have
    :try_start
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    if-eqz v0, :def
    const-string v1, "dr_page_mode"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :def
    iput-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pageMode:Ljava/lang/String;
    return-object v0
    :def
    :try_end
    .catchall {:try_start .. :try_end} :catch
    const-string v0, "diagnostics"
    iput-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pageMode:Ljava/lang/String;
    return-object v0
    :catch
    move-exception v0
    const-string v0, "diagnostics"
    iput-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pageMode:Ljava/lang/String;
    return-object v0
    :have
    return-object v0
.end method

.method private isMode(Ljava/lang/String;)Z
    .locals 2
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->mode()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method private logText()Ljava/lang/String;
    .locals 3
    const-string v0, "log"
    const-string v1, ""
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :have
    const-string v0, ""
    :have
    return-object v0
.end method

.method private header()Landroid/widget/LinearLayout;
    .locals 10
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v9
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    # Fix108: EXACT main header (activity_tab dr_header) metrics:
    # padding 16/14/16/14, bg dr_dock_bg (36dp radius), elevation
    # 2dp + translationZ 10dp (was elevation only, shadow invisible),
    # margins 20/8/20 (bottom 16 gap to card in scroll flow),
    # clipChildren true, clipToPadding false. No id/clickable, so
    # DravionMotion leaves it like dr_header (motion OFF zeroes
    # elevation+translationZ for both), no ripple.
    const/16 v1, 0xc
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v1
    const/16 v2, 0x8
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v2
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    # Fix221: status bar matches slim pill (drDock), no dark shadow
    invoke-virtual {v9}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :status_done221
    const-string v2, "drDock"
    const/4 v3, -0x1
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->col(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V
    :status_done221
    const-string v1, "dr_dock_bg"
    invoke-static {v9, v1}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/4 v1, 0x0
    int-to-float v1, v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setElevation(F)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationZ(F)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v2, 0x14
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v2
    const/16 v3, 0x8
    invoke-direct {p0, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v3
    const/16 v4, 0x10
    invoke-direct {p0, v4}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v4
    invoke-virtual {v1, v2, v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    # Fix107: same round accent logo as main header (activity_tab):
    # dr_logo_circle_bg (colorPrimary) + dr_launcher_foreground
    # tinted colorOnPrimary, so accent recolors it. One shared
    # header() serves Diagnostics + Backup + Schedules.
    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct {v5, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x10
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setGravity(I)V
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    # Fix221: back vector icon button (48dp), tag 3 = finish()
    move-object v8, v5
    move-object v1, v9
    const-string v2, "dr_ic_back"
    const-string v3, "Back"
    const/4 v4, 0x3
    move-object v5, p0
    const/4 v6, 0x0
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionDiag221;->iconBtn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;I)Landroid/widget/ImageButton;
    move-result-object v1
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    move-object v5, v8
    new-instance v6, Landroid/widget/FrameLayout;
    invoke-direct {v6, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    const-string v1, "dr_logo_circle_bg"
    invoke-static {v9, v1}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual {v6, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v1, 0x26
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v6, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v7, Landroid/widget/ImageView;
    invoke-direct {v7, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    const-string v1, "dr_launcher_foreground"
    invoke-static {v9, v1}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual {v7, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    const-string v1, "colorOnPrimary"
    const/4 v2, -0x1
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->col(Ljava/lang/String;I)I
    move-result v1
    invoke-virtual {v7, v1}, Landroid/widget/ImageView;->setColorFilter(I)V
    const/16 v1, 0x24
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v1
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v3, 0x11
    invoke-direct {v2, v1, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual {v7, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->host211(Landroid/app/Activity;)Landroid/app/Activity;
    move-result-object v1
    invoke-static {v1, v6, v7}, Lcom/rrs/dravion/ui/DravionAccent;->tintLogo211(Landroid/content/Context;Landroid/view/View;Landroid/view/View;)V
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v8, Landroid/widget/LinearLayout;
    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 0x0
    const/4 v3, -0x2
    const v4, 0x3f800000
    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/16 v2, 0xa
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v2
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v1, "Diagnostics"
    const-string v3, "backup"
    invoke-direct {p0, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->isMode(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :title_rules
    const-string v1, "Backup and restore"
    goto :title_done
    :title_rules
    const-string v3, "rules"
    invoke-direct {p0, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->isMode(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :title_done
    const-string v1, "Schedules and power saver"
    :title_done
    const/16 v2, 0x16
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->bold(Landroid/widget/TextView;)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v1, "Foreground app, refresh rate, engine and local event log"
    const-string v3, "backup"
    invoke-direct {p0, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->isMode(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :sub_rules
    const-string v1, "Save or restore your MiraHz settings"
    goto :sub_done
    :sub_rules
    const-string v3, "rules"
    invoke-direct {p0, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->isMode(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :sub_done
    const-string v1, "Time schedule and battery power saver rules"
    :sub_done
    const/16 v2, 0xd
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->muted(Landroid/widget/TextView;)Landroid/widget/TextView;
    move-result-object v1
    const-string v3, "diagnostics"
    invoke-direct {p0, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->isMode(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :sub_skip221
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :sub_skip221
    return-object v0
.end method

.method private infoCard()Landroid/widget/LinearLayout;
    .locals 9
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v8
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->card()Landroid/widget/LinearLayout;
    move-result-object v0
    const-string v1, "FOREGROUND APP (LAST SEEN)"
    const-string v2, "fg"
    const-string v3, "No app seen yet - open an app with monitoring on"
    invoke-static {v8, v2, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "REQUESTED"
    const-string v2, "req"
    const/4 v3, 0x0
    invoke-static {v8, v2, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->getInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v2
    const v3, 0x7fffffff
    if-ne v2, v3, :not_category_off
    const-string v2, "Category off / Auto (restored)"
    goto :have_req
    :not_category_off
    const/16 v3, 0x3e8
    if-gt v2, v3, :auto_req
    if-gtz v2, :hz
    :auto_req
    const-string v2, "Auto / system default (restored)"
    goto :have_req
    :hz
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v2, " Hz"
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    :have_req
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ACTUAL"
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->actualHz()Ljava/lang/String;
    move-result-object v2
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ENGINE"
    invoke-static {v8}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v8}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v3, "  (selected: "
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v2, ")  accessibility: "
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-static {v8}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :accessibility_off
    const-string v2, "on"
    goto :accessibility_state
    :accessibility_off
    const-string v2, "off"
    :accessibility_state
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v2, "/"
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityRunning()Z
    move-result v2
    if-eqz v2, :accessibility_stopped
    const-string v2, "running"
    goto :accessibility_run_state
    :accessibility_stopped
    const-string v2, "stopped"
    :accessibility_run_state
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v2, "  writer: modify/shizuku "
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-static {v8}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :writer_off
    const-string v2, "ready"
    goto :writer_state
    :writer_off
    const-string v2, "not ready"
    :writer_state
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    # Fix129: last Accessibility event age (ON-but-dead evidence).
    const-string v1, "ACCESSIBILITY EVENT"
    sget-wide v6, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastEventAtMs:J
    const-wide/16 v4, 0x0
    cmp-long v2, v6, v4
    if-gtz v2, :event_age
    const-string v2, "none this process"
    goto :event_row
    :event_age
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v4
    sub-long/2addr v4, v6
    const-wide/16 v6, 0x3e8
    div-long/2addr v4, v6
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "last event "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "s ago"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    :event_row
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "REFRESH METHOD"
    invoke-static {v8}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->diagnosticsLabel(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "LAST CHANGE"
    const-string v2, "time"
    const-string v3, "-"
    invoke-static {v8, v2, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "reason"
    const-string v4, "-"
    invoke-static {v8, v3, v4}, Lcom/rrs/dravion/ui/DravionEventLog;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v2, "  "
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "SELF-CHECK"
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSelfCheck;->summary()Ljava/lang/String;
    move-result-object v2
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "LAST ERROR"
    const-string v2, "err"
    const-string v3, "None recorded"
    invoke-static {v8, v2, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
.end method

.method private backupCard()Landroid/widget/LinearLayout;
    .locals 6
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v5
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->card()Landroid/widget/LinearLayout;
    move-result-object v0
    # Fix107: duplicate card title removed, header shows it.
    # Fix227: on the Diagnostics page the card needs its own
    # title (the backup sheet already titles it, no duplicate).
    const-string v1, "diagnostics"
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->isMode(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :backup_no_title227
    const-string v1, "Backup and restore"
    const/16 v2, 0xf
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->bold(Landroid/widget/TextView;)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :backup_no_title227
    const-string v1, "Per-app + category rates, appearance and battery settings to a JSON file you choose."
    const/16 v2, 0xd
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->muted(Landroid/widget/TextView;)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0xc
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v2
    const/4 v3, 0x0
    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const-string v2, "Backup"
    const/4 v3, 0x4
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v2, "Restore"
    const/4 v3, 0x5
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-object v0
.end method


.method private switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 7
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v6
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0xe
    invoke-direct {p0, p2, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0x0
    const/4 v4, -0x2
    const v5, 0x3f800000
    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v1, Landroid/widget/Switch;
    invoke-direct {v1, v6}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V
    invoke-static {v6}, Lcom/rrs/dravion/ui/DravionRules;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const/4 v3, 0x0
    invoke-interface {v2, p3, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v1, p0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    # Fix130: same jelly switch as everywhere (was stock Switch)
    const-string v2, "dr_switch_track"
    const-string v3, "drawable"
    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual {v5, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setTrackResource(I)V
    const-string v2, "dr_gooey_thumb"
    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual {v5, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setThumbResource(I)V
    invoke-static {v6, v1}, Lcom/rrs/dravion/ui/DravionMotion;->applyLeaf(Landroid/content/Context;Landroid/view/View;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method private cycleRow(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .locals 5
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v4
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x8
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v1
    const/4 v2, 0x0
    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    invoke-direct {p0, p2, p3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method private ruleInt(Ljava/lang/String;I)I
    .locals 3
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionRules;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method

.method private rulesCard()Landroid/widget/LinearLayout;
    .locals 7
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->card()Landroid/widget/LinearLayout;
    move-result-object v0
    # Fix107: duplicate card title removed, header shows it
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->statusText()Ljava/lang/String;
    move-result-object v1
    const/16 v2, 0xd
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->muted(Landroid/widget/TextView;)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->statusView:Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v1, "Time schedule"
    const-string v2, "sched_on"
    const/16 v3, 0x14
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;I)V
    const-string v1, "sched_start"
    const/16 v2, 0x16
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ruleInt(Ljava/lang/String;I)I
    move-result v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Start "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ":00  (tap +1h)"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/16 v2, 0xa
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->cycleRow(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    const-string v1, "sched_end"
    const/4 v2, 0x7
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ruleInt(Ljava/lang/String;I)I
    move-result v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "End "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ":00  (tap +1h)"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/16 v2, 0xb
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->cycleRow(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    const-string v1, "sched_hz"
    const/16 v2, 0x3c
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ruleInt(Ljava/lang/String;I)I
    move-result v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Schedule rate "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "Hz  (tap to change)"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/16 v2, 0xc
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->cycleRow(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    const-string v1, "Power saver rule"
    const-string v2, "power_on"
    const/16 v3, 0x15
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;I)V
    const-string v1, "power_hz"
    const/16 v2, 0x3c
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ruleInt(Ljava/lang/String;I)I
    move-result v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Power rate "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "Hz  (tap to change)"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/16 v2, 0xd
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->cycleRow(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    const-string v1, "power_thresh"
    const/16 v2, 0x14
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ruleInt(Ljava/lang/String;I)I
    move-result v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Also at battery <= "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "%  (0 = saver only, tap)"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/16 v2, 0xe
    invoke-direct {p0, v0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->cycleRow(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    return-object v0
.end method

.method private logCard()Landroid/widget/LinearLayout;
    .locals 1
    # Fix178: detailed log card (level/tag/search/filters/count/
    # pause-play) lives in DravionDiagLog; Copy/Export keep the
    # existing onClick tags 6/7.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDiagLog;->buildCard(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    :try_before_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBeforeCreate(Landroid/app/Activity;)V
    :try_before_end
    .catchall {:try_before_start .. :try_before_end} :before_catch
    goto :super_create
    :before_catch
    move-exception v0
    const-string v1, "diagnostics applyBeforeCreate"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :super_create
    invoke-super {p0, p1}, Lh/e;->onCreate(Landroid/os/Bundle;)V

    # Fix227: standalone Diagnostics (crash recovery launch).
    # Clear stale in-app host/instance so views, pickers and
    # Backup/Restore use this real Activity, and consume the
    # pending-crash flag so the next launch is normal.
    const/4 v0, 0x0

    sput-object v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;

    sput-object v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->instance209:Lcom/rrs/dravion/views/DiagnosticsActivity;

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionCrash227;->clearPending227(Landroid/content/Context;)V
    :try_after_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyAfterCreate(Landroid/app/Activity;)V
    :try_after_end
    .catchall {:try_after_start .. :try_after_end} :after_catch
    goto :restore_pending
    :after_catch
    move-exception v0
    const-string v1, "diagnostics applyAfterCreate"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :restore_pending
    if-eqz p1, :build
    :try_state_start
    const-string v0, "pendingJson"
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingJson:Ljava/lang/String;
    const-string v0, "pendingBackupJson"
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingBackupJson:Ljava/lang/String;
    const-string v0, "pendingLog"
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingLog:Ljava/lang/String;
    :try_state_end
    .catchall {:try_state_start .. :try_state_end} :state_catch
    goto :build
    :state_catch
    move-exception v0
    :build
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->rebuild()V
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    invoke-super {p0, p1}, Lh/e;->onSaveInstanceState(Landroid/os/Bundle;)V
    if-eqz p1, :done
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingJson:Ljava/lang/String;
    if-eqz v0, :done_try2
    const-string v1, "pendingJson"
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :done_try
    :done_try2
    iget-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingBackupJson:Ljava/lang/String;
    if-eqz v0, :done_backup
    const-string v1, "pendingBackupJson"
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :done_backup
    iget-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingLog:Ljava/lang/String;
    if-eqz v0, :done_log
    const-string v1, "pendingLog"
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :done_log
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

# Fix81: short "ClassName: message" for error cards/toasts so a
# phone failure can be reported exactly instead of "it crashed".
.method private errText(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 3
    if-nez p1, :have
    const-string v0, "unknown error"
    return-object v0
    :have
    :try_start
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v0, ": "
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v0
    const-string v0, "unknown error"
    return-object v0
.end method

# Fix81: build one section in isolation. kind: 0 header, 1 info,
# 2 backup, 3 rules, 4 log, 5 buttons. A failure adds an error
# card and logs the stack; the rest of the page still opens.
.method private addSafe(Landroid/widget/LinearLayout;I)V
    .locals 4
    if-nez p2, :diag_addsafe_go
    sget-object v3, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;
    if-eqz v3, :diag_addsafe_go
    return-void
    :diag_addsafe_go
    :try_start
    const/4 v0, 0x0
    if-ne p2, v0, :k1
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->header()Landroid/widget/LinearLayout;
    move-result-object v1
    goto :add
    :k1
    const/4 v0, 0x1
    if-ne p2, v0, :k2
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->infoCard()Landroid/widget/LinearLayout;
    move-result-object v1
    goto :add
    :k2
    const/4 v0, 0x2
    if-ne p2, v0, :k3
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->backupCard()Landroid/widget/LinearLayout;
    move-result-object v1
    goto :add
    :k3
    const/4 v0, 0x3
    if-ne p2, v0, :k4
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->rulesCard()Landroid/widget/LinearLayout;
    move-result-object v1
    goto :add
    :k4
    const/4 v0, 0x4
    if-ne p2, v0, :k5
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->logCard()Landroid/widget/LinearLayout;
    move-result-object v1
    goto :add
    :k5
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->buttonsRow()Landroid/widget/LinearLayout;
    move-result-object v1
    :add
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v2
    const-string v0, "diagnostics section"
    invoke-static {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_err_start
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->card()Landroid/widget/LinearLayout;
    move-result-object v1
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->errText(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v0
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "This section failed to load: "
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/16 v2, 0xd
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_err_end
    .catchall {:try_err_start .. :try_err_end} :err_catch
    return-void
    :err_catch
    move-exception v0
    return-void
.end method

.method private buttonsRow()Landroid/widget/LinearLayout;
    .locals 5
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v4
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v2, 0x14
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v2
    const/16 v3, 0x10
    invoke-direct {p0, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v3
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    const-string v1, "diagnostics"
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->isMode(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :buttons_done220
    # Fix221: one row 48dp vector icon toolbar Refresh/Copy/Export/Delete(red)
    invoke-static {v4, p0}, Lcom/rrs/dravion/ui/DravionDiag221;->toolbar(Landroid/app/Activity;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    # Fix220: Back button hata (Backup/Rules bada BACK, Diagnostics
    # redundant) - system Back / dock se wapas, Refresh/Clear rahe.
    :buttons_done220
    return-object v0
.end method

# Fix81: last-resort page if building the full page fails, so the
# user sees the error and can go Back instead of the app closing.
.method private fallbackContent(Ljava/lang/Throwable;)V
    .locals 5
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v4
    :try_start
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x18
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v1
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const-string v1, "Page failed to load"
    const/16 v2, 0x14
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->bold(Landroid/widget/TextView;)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-direct {p0, p1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->errText(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v1
    const/16 v2, 0xd
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    # Fix227: even the fallback page keeps Backup/Restore.
    const-string v1, "Backup"
    const/4 v2, 0x4
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v1, "Restore"
    const/4 v2, 0x5
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v1, "Back"
    const/4 v2, 0x3
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    sget-object v2, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;
    if-eqz v2, :diag_fallback_set
    iput-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->content209:Landroid/view/View;
    goto :diag_fallback_done
    :diag_fallback_set
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->setContentView(Landroid/view/View;)V
    :diag_fallback_done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method

# Fix81: rebuild in place instead of recreate() (Refresh, Clear,
# cycle, restore). Recreate re-ran the whole theme/activity path
# and could close the page; this only rebuilds the view tree.
.method private rebuild()V
    .locals 2
    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->buildContent()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "diagnostics build"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->fallbackContent(Ljava/lang/Throwable;)V
    return-void
.end method

.method private buildContent()V
    .locals 5
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v4
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct {v0, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    const-string v1, "drWindow"
    const v2, -0x1
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->col(Ljava/lang/String;I)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setClipChildren(Z)V
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setClipToPadding(Z)V
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    # Fix106: let card shadows draw outside card bounds.
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V
    const/16 v2, 0x60
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->dp(I)I
    move-result v2
    const/4 v3, 0x0
    invoke-virtual {v1, v3, v3, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const/4 v2, 0x0
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addSafe(Landroid/widget/LinearLayout;I)V
    const-string v2, "backup"
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->isMode(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_backup_page
    const/4 v2, 0x2
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addSafe(Landroid/widget/LinearLayout;I)V
    goto :page_done
    :not_backup_page
    const-string v2, "rules"
    invoke-direct {p0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->isMode(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :diag_page
    const/4 v2, 0x3
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addSafe(Landroid/widget/LinearLayout;I)V
    goto :page_done
    :diag_page
    const/4 v2, 0x1
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addSafe(Landroid/widget/LinearLayout;I)V
    # Fix227: Backup/Restore options on the Diagnostics page
    # itself (crash recovery must reach backup without Settings).
    const/4 v2, 0x2
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addSafe(Landroid/widget/LinearLayout;I)V
    const/4 v2, 0x5
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addSafe(Landroid/widget/LinearLayout;I)V
    const/4 v2, 0x4
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->addSafe(Landroid/widget/LinearLayout;I)V
    goto :page_done
    :page_done
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    sget-object v1, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;
    if-eqz v1, :diag_set_content
    iput-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->content209:Landroid/view/View;
    return-void
    :diag_set_content
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->setContentView(Landroid/view/View;)V
    :try_content_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->onContent(Landroid/app/Activity;)V
    :try_content_end
    .catchall {:try_content_start .. :try_content_end} :content_catch
    return-void
    :content_catch
    move-exception v0
    const-string v1, "diagnostics onContent"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    :try_start
    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Ljava/lang/Integer;
    if-eqz v1, :done
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/4 v1, 0x1
    if-ne v0, v1, :not_refresh
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->rebuild()V
    return-void
    :not_refresh
    const/16 v1, 0x15
    if-ne v0, v1, :not_delete221
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v2
    invoke-static {v2, p0}, Lcom/rrs/dravion/ui/DravionDiag221;->confirmDelete(Landroid/app/Activity;Landroid/view/View$OnClickListener;)V
    return-void
    :not_delete221
    const/16 v1, 0x16
    if-eq v0, v1, :clear221
    const/4 v1, 0x2
    if-ne v0, v1, :not_clear
    :clear221
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->clear(Landroid/content/Context;)V
    const-string v0, "Event log cleared"
    const/4 v1, 0x0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->host211(Landroid/app/Activity;)Landroid/app/Activity;
    move-result-object v2
    invoke-static {v2, v0, v1}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->rebuild()V
    return-void
    :not_clear
    const/4 v1, 0x4
    if-ne v0, v1, :not_backup
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->startBackup()V
    return-void
    :not_backup
    const/4 v1, 0x5
    if-ne v0, v1, :not_restore
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->startRestore()V
    return-void
    :not_restore
    const/4 v1, 0x6
    if-ne v0, v1, :not_copy
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->copyLog()V
    return-void
    :not_copy
    const/4 v1, 0x7
    if-ne v0, v1, :not_export
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->startExportLog()V
    return-void
    :not_export
    const/16 v1, 0xa
    if-lt v0, v1, :not_cycle
    const/16 v1, 0xe
    if-gt v0, v1, :not_cycle
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->cycleRule(I)V
    return-void
    :not_cycle
    const/4 v1, 0x3
    if-ne v0, v1, :done
    invoke-virtual {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->finish()V
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v3
    const-string v0, "diagnostics click"
    invoke-static {p0, v0, v3}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-direct {p0, v3}, Lcom/rrs/dravion/views/DiagnosticsActivity;->errText(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
.end method


.method private copyLog()V
    .locals 4
    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->logText()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionDiagLog;->currentText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :have
    const-string v0, "Log is empty - nothing to copy"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
    :have
    const-string v1, "clipboard"
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/content/ClipboardManager;
    if-eqz v1, :no_clip
    const-string v2, "MiraHz log"
    invoke-static {v2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->filterActive()Z
    move-result v0
    if-eqz v0, :copy_full
    const-string v0, "Filtered log copied"
    goto :copy_toast
    :copy_full
    const-string v0, "Log copied"
    :copy_toast
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
    :no_clip
    const-string v0, "Clipboard not available"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "copy log"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    const-string v0, "Copy failed"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
.end method

.method private startExportLog()V
    .locals 5
    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->logText()Ljava/lang/String;
    move-result-object v3
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionDiagLog;->currentText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    if-nez v4, :have
    const-string v0, "Log is empty - nothing to export"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
    :have
    iput-object v3, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingLog:Ljava/lang/String;
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.CREATE_DOCUMENT"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "text/plain"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "android.intent.extra.TITLE"
    const-string v2, "mirahz-log.txt"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/16 v1, 0x43
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    const/16 v1, 0x1007
    invoke-virtual {p0, v0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "open export log picker"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    const-string v0, "Could not open file picker for log export"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
.end method

.method private writeLogTo(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    if-eqz p1, :fail
    if-eqz p2, :fail
    invoke-virtual {p2}, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :have
    goto :fail
    :have
    :try_start
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "wt"
    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;
    move-result-object v0
    if-nez v0, :opened
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v0
    if-eqz v0, :fail_try
    :opened
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionEventLog;->capLog(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    const-string v1, "UTF-8"
    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    array-length v1, v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->filterActive()Z
    move-result v3
    if-eqz v3, :export_full
    const-string v3, "Filtered log exported ("
    goto :export_label
    :export_full
    const-string v3, "Log exported ("
    :export_label
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v1, " bytes)"
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v0
    const-string v1, "write log export"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :fail
    const-string v0, "Log export failed"
    return-object v0
    :fail_try
    const-string v0, "Log export failed"
    return-object v0
.end method

.method private startBackup()V
    .locals 5
    :try_start
    # Fix83: capture+validate the JSON BEFORE launching the
    # picker, so an export failure never creates an empty file.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBackup;->exportJson(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :export_empty
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    const/4 v1, 0x2
    if-gt v4, v1, :export_ok
    :export_empty
    const-string v0, "Backup failed: nothing captured, no file created"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
    :export_ok
    iput-object v3, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingBackupJson:Ljava/lang/String;
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.CREATE_DOCUMENT"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "application/json"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "android.intent.extra.TITLE"
    const-string v2, "mirahz-backup.json"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/16 v1, 0x43
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    const/16 v1, 0x1005
    invoke-virtual {p0, v0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "open backup picker"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    # Fix81: some file managers reject application/json for
    # CREATE_DOCUMENT; retry with */* before giving up.
    :try_fallback_start
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.CREATE_DOCUMENT"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "*/*"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "android.intent.extra.TITLE"
    const-string v2, "mirahz-backup.json"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/16 v1, 0x43
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    const/16 v1, 0x1005
    invoke-virtual {p0, v0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_fallback_end
    .catchall {:try_fallback_start .. :try_fallback_end} :fallback_catch
    return-void
    :fallback_catch
    move-exception v0
    const-string v1, "open backup picker fallback"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    const-string v0, "Could not open file picker for backup"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
.end method

.method private startRestore()V
    .locals 4
    :try_start
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "*/*"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const/16 v1, 0x41
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    const/16 v1, 0x1006
    invoke-virtual {p0, v0, v1}, Lcom/rrs/dravion/views/DiagnosticsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "open restore picker"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    const-string v0, "Could not open file picker for restore"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2
    :try_start
    const/4 v0, 0x0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->host211(Landroid/app/Activity;)Landroid/app/Activity;
    move-result-object v1
    invoke-static {v1, p1, v0}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 7
    :try_start
    invoke-super {p0, p1, p2, p3}, Lh/e;->onActivityResult(IILandroid/content/Intent;)V
    const/4 v0, -0x1
    if-ne p2, v0, :done
    if-eqz p3, :done
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :done
    # Fix81: keep the SAF grant if the provider offers it, so a
    # slow write/read cannot lose permission mid-operation.
    invoke-direct {p0, p3, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->takeGrant(Landroid/content/Intent;Landroid/net/Uri;)V
    const/16 v1, 0x1005
    if-ne p1, v1, :not_backup
    iget-object v2, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingBackupJson:Ljava/lang/String;
    const/4 v3, 0x0
    iput-object v3, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingBackupJson:Ljava/lang/String;
    if-nez v2, :have_backup_json
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBackup;->exportJson(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    :have_backup_json
    invoke-static {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionBackup;->writeTo(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :save_msg
    const-string v0, "Backup failed - see Diagnostics log"
    :save_msg
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    goto :done
    :not_backup
    const/16 v1, 0x1007
    if-ne p1, v1, :not_export_result
    iget-object v2, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingLog:Ljava/lang/String;
    const/4 v3, 0x0
    iput-object v3, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingLog:Ljava/lang/String;
    if-nez v2, :have_log_text
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->logText()Ljava/lang/String;
    move-result-object v2
    :have_log_text
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->writeLogTo(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    goto :done
    :not_export_result
    const/16 v1, 0x1006
    if-ne p1, v1, :done
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionBackup;->readFrom(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :invalid
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionBackup;->summary(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :invalid
    iput-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingJson:Ljava/lang/String;
    # Fix106: THE one shared sheet XML via showConfirm.
    const-string v0, "Restore backup?"
    const-string v2, "Restore"
    invoke-static {p0, v0, v1, v2, p0}, Lcom/rrs/dravion/ui/DravionRateSheet;->showConfirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    goto :done
    :invalid
    const-string v0, "Not a valid MiraHz backup file"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    const-string v0, "invalid backup file rejected"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v6
    const-string v0, "diagnostics activity result"
    invoke-static {p0, v0, v6}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-direct {p0, v6}, Lcom/rrs/dravion/views/DiagnosticsActivity;->errText(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Backup/restore failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingJson:Ljava/lang/String;
    if-eqz v0, :done
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionBackup;->restore(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x0
    iput-object v1, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pendingJson:Ljava/lang/String;
    if-eqz v0, :failed
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->rebuild()V
    return-void
    :failed
    const-string v0, "Restore failed - invalid backup file"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v3
    const-string v0, "diagnostics restore confirm"
    invoke-static {p0, v0, v3}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    const-string v0, "Restore failed - see Diagnostics log"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->toast(Ljava/lang/String;)V
    return-void
.end method

.method private cycleRule(I)V
    .locals 6
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const/16 v1, 0xa
    if-ne p1, v1, :not_start
    const-string v1, "sched_start"
    const/16 v2, 0x16
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    add-int/lit8 v2, v2, 0x1
    const/16 v3, 0x18
    rem-int/2addr v2, v3
    goto :save
    :not_start
    const/16 v1, 0xb
    if-ne p1, v1, :not_end
    const-string v1, "sched_end"
    const/4 v2, 0x7
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    add-int/lit8 v2, v2, 0x1
    const/16 v3, 0x18
    rem-int/2addr v2, v3
    goto :save
    :not_end
    const/16 v1, 0xc
    if-ne p1, v1, :not_sched_hz
    const-string v1, "sched_hz"
    goto :cycle_hz
    :not_sched_hz
    const/16 v1, 0xd
    if-ne p1, v1, :not_power_hz
    const-string v1, "power_hz"
    goto :cycle_hz
    :not_power_hz
    const-string v1, "power_thresh"
    const/16 v2, 0x14
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    if-nez v2, :thresh_next
    const/16 v2, 0xa
    goto :save
    :thresh_next
    const/16 v3, 0xa
    if-ne v2, v3, :thresh_15
    const/16 v2, 0xf
    goto :save
    :thresh_15
    const/16 v3, 0xf
    if-ne v2, v3, :thresh_20
    const/16 v2, 0x14
    goto :save
    :thresh_20
    const/16 v3, 0x14
    if-ne v2, v3, :thresh_30
    const/16 v2, 0x1e
    goto :save
    :thresh_30
    const/16 v3, 0x1e
    if-ne v2, v3, :thresh_0
    const/16 v2, 0x32
    goto :save
    :thresh_0
    const/4 v2, 0x0
    goto :save
    :cycle_hz
    const/16 v2, 0x3c
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    const/16 v3, 0x3c
    if-ne v2, v3, :hz_90
    const/16 v2, 0x5a
    goto :save
    :hz_90
    const/16 v3, 0x5a
    if-ne v2, v3, :hz_60
    const/16 v2, 0x78
    goto :save
    :hz_60
    const/16 v2, 0x3c
    :save
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v0
    const/16 v3, 0xc
    if-eq p1, v3, :rate219
    const/16 v3, 0xd
    if-eq p1, v3, :rate219
    const-string v3, "Schedule/power setting applied"
    invoke-static {v0, v3}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    goto :pill_done219
    :rate219
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionPillToast;->showRate(Landroid/content/Context;I)V
    :pill_done219
    const-string v0, "Schedule/power setting changed"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->rebuild()V
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 5
    :try_start
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Ljava/lang/Integer;
    if-eqz v1, :done
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v1, 0x14
    if-ne v0, v1, :not_sched
    const-string v0, "sched_on"
    goto :save
    :not_sched
    const/16 v1, 0x15
    if-ne v0, v1, :done
    const-string v0, "power_on"
    :save
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    const-string v1, "sched_on"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :power219
    const-string v3, "Schedule"
    goto :label219
    :power219
    const-string v3, "Power saver"
    :label219
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v1
    invoke-static {v1, v3, p2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    const-string v0, "Schedule/power switch changed"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->refreshStatus()V
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v4
    const-string v0, "diagnostics switch"
    invoke-static {p0, v0, v4}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    return-void
.end method

# Fix75: schedule/power status text, refreshed in place when a
# switch changes and on resume (was stale until recreate).
.method private statusText()Ljava/lang/String;
    .locals 6
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->ctx212()Landroid/app/Activity;
    move-result-object v5
    invoke-static {v5}, Lcom/rrs/dravion/ui/DravionRules;->overrideHz(Landroid/content/Context;)I
    move-result v1
    if-gtz v1, :active
    const-string v1, "No override now. Power > schedule > per-app. Tap a value to change it."
    return-object v1
    :active
    invoke-static {v5}, Lcom/rrs/dravion/ui/DravionRules;->overrideReason(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Override active: "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "Hz ("
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ")"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
.end method

.method private refreshStatus()V
    .locals 2
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->statusView:Landroid/widget/TextView;
    if-eqz v0, :done
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->statusText()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method

.method protected onResume()V
    .locals 0
    invoke-super {p0}, Lh/e;->onResume()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V
    invoke-direct {p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->refreshStatus()V
    return-void
.end method

# Fix81: separate method (nested catch-all inside
# onActivityResult's outer catch-all breaks smali assembly).
.method private takeGrant(Landroid/content/Intent;Landroid/net/Uri;)V
    .locals 3
    if-eqz p1, :done
    if-eqz p2, :done
    :try_start
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I
    move-result v0
    and-int/lit8 v0, v0, 0x3
    if-eqz v0, :done_try
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual {v1, p2, v0}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method


# Fix223: Backup bottom card (page hata). Same instance machinery:
# host209/instance209 set, backupCard buttons (tags 4/5) onClick,
# picker host se, result handleResult209 se. Restore confirm same.
.method public static showBackupSheet223(Landroid/app/Activity;)V
    .locals 4
    if-eqz p0, :done223
    :try_start223
    new-instance v0, Lcom/rrs/dravion/views/DiagnosticsActivity;
    invoke-direct {v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;-><init>()V
    sput-object p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;
    sput-object v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->instance209:Lcom/rrs/dravion/views/DiagnosticsActivity;
    invoke-virtual {v0, p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->attachBaseContext(Landroid/content/Context;)V
    const-string v1, "backup"
    iput-object v1, v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pageMode:Ljava/lang/String;
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "Backup and restore"
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-direct {v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->backupCard()Landroid/widget/LinearLayout;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    const-string v2, "Close"
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    :try_end223
    .catchall {:try_start223 .. :try_end223} :catch223
    return-void
    :catch223
    move-exception v0
    const-string v1, "open backup sheet"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    const-string v1, "Backup failed to open"
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    :done223
    return-void
.end method

.method public static buildInApp209(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 3
    new-instance v0, Lcom/rrs/dravion/views/DiagnosticsActivity;
    invoke-direct {v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;-><init>()V
    sput-object p0, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;
    sput-object v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->instance209:Lcom/rrs/dravion/views/DiagnosticsActivity;
    invoke-virtual {v0, p0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->attachBaseContext(Landroid/content/Context;)V
    iput-object p1, v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->pageMode:Ljava/lang/String;
    invoke-direct {v0}, Lcom/rrs/dravion/views/DiagnosticsActivity;->rebuild()V
    iget-object v1, v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->content209:Landroid/view/View;
    return-object v1
.end method

.method public static handleResult209(IILandroid/content/Intent;)Z
    .locals 2
    sget-object v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->instance209:Lcom/rrs/dravion/views/DiagnosticsActivity;
    if-eqz v0, :diag_result_none
    invoke-virtual {v0, p0, p1, p2}, Lcom/rrs/dravion/views/DiagnosticsActivity;->onActivityResult(IILandroid/content/Intent;)V
    const/4 v1, 0x1
    return v1
    :diag_result_none
    const/4 v1, 0x0
    return v1
.end method

.method public startActivityForResult(Landroid/content/Intent;I)V
    .locals 1
    sget-object v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;
    if-eqz v0, :diag_sar_super
    invoke-virtual {v0, p1, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
    :diag_sar_super
    invoke-super {p0, p1, p2}, Lh/e;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method



.method public startActivity(Landroid/content/Intent;)V
    .locals 1
    sget-object v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;
    if-eqz v0, :diag_sa_super
    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
    :diag_sa_super
    invoke-super {p0, p1}, Lh/e;->startActivity(Landroid/content/Intent;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyForwardTransition(Landroid/app/Activity;)V
    return-void
.end method
