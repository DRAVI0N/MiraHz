.class public final Lcom/rrs/dravion/ui/DravionPermissionsSheet;
.super Ljava/lang/Object;
.source "DravionPermissionsSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;

# static fields
.field public static current:Lcom/rrs/dravion/ui/DravionPermissionsSheet;

# instance fields
.field private activity:Landroid/app/Activity;
.field private dialog:Landroid/app/Dialog;
.field private root:Landroid/view/View;

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .registers 2

    if-eqz p0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bindPage(Landroid/app/Activity;)V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionMainUi;->showPermissions()V
    :done
    return-void
.end method

.method public static bindPage(Landroid/app/Activity;)V
    .registers 5

    if-eqz p0, :done
    new-instance v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;
    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;-><init>(Landroid/app/Activity;)V
    sput-object v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->current:Lcom/rrs/dravion/ui/DravionPermissionsSheet;

    const-string v1, "dr_permissions_page"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :missing_page
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :missing_page
    iput-object v1, v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->root:Landroid/view/View;

    const-string v2, "dr_perm_setup_btn"
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v2, "dr_perm_usage_btn"
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v2, "dr_perm_modify_btn"
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v2, "dr_perm_wireless_btn"
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v2, "dr_perm_shizuku_btn"
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v2, "dr_perm_notification_btn"
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v2, "dr_perm_battery_btn"
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v2, "dr_perm_accessibility_btn"
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v2, "dr_perm_continue"
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->refresh()V
    goto :done

    :missing_page
    const-string v0, "Dravion"
    const-string v1, "Permissions page container is missing"
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0x0
    sput-object v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->current:Lcom/rrs/dravion/ui/DravionPermissionsSheet;

    :done
    return-void
.end method

.method private static showLegacyDialog(Landroid/app/Activity;)V
    .registers 9

    if-eqz p0, :done
    new-instance v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;
    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;-><init>(Landroid/app/Activity;)V
    sput-object v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->current:Lcom/rrs/dravion/ui/DravionPermissionsSheet;

    new-instance v1, Lcom/google/android/material/bottomsheet/a;
    const/4 v2, 0x0
    invoke-direct {v1, p0, v2}, Lcom/google/android/material/bottomsheet/a;-><init>(Landroid/content/Context;I)V
    iput-object v1, v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->dialog:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "dravion_permissions"
    const-string v4, "layout"
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :missing_layout

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v3
    const/4 v4, 0x0
    invoke-virtual {v3, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v2
    iput-object v2, v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->root:Landroid/view/View;

    # Fix142: shared accent-blended sheet surface (was raw
    # dr_bottom_sheet_bg ?attr/drSheet, greenish under custom).
    :try_sheet_bg
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRateSheet;->surfaceColor(Landroid/content/Context;)I
    move-result v4
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v4, 0x1c
    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    int-to-float v4, v4
    const/16 v5, 0x8
    new-array v5, v5, [F
    const/4 v6, 0x0
    aput v4, v5, v6
    const/4 v6, 0x1
    aput v4, v5, v6
    const/4 v6, 0x2
    aput v4, v5, v6
    const/4 v6, 0x3
    aput v4, v5, v6
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_sheet_bg_end
    .catchall {:try_sheet_bg .. :try_sheet_bg_end} :sheet_bg_catch
    goto :sheet_background_done
    :sheet_bg_catch
    move-exception v3
    :sheet_background_done

    iget-object v3, v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    int-to-float v3, v3
    const v4, 0x3f4ccccd    # 0.80f Fix43
    mul-float/2addr v3, v4
    float-to-int v3, v3
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -0x1
    invoke-direct {v5, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v5}, Lcom/google/android/material/bottomsheet/a;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCancelable(Z)V
    new-instance v2, Lcom/rrs/dravion/ui/DravionPermissionsSheet$1;
    invoke-direct {v2, v0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet$1;-><init>(Lcom/rrs/dravion/ui/DravionPermissionsSheet;)V
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
    # Fix48: solid sheet, dim 0.15; existing OnDismissListener kept.
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->applySheetDim(Landroid/app/Dialog;)V
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->guardSheet(Landroid/app/Dialog;)V
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    const-string v1, "dr_perm_setup_btn"
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v1, "dr_perm_usage_btn"
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v1, "dr_perm_modify_btn"
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v1, "dr_perm_wireless_btn"
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v1, "dr_perm_shizuku_btn"
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v1, "dr_perm_notification_btn"
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v1, "dr_perm_battery_btn"
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v1, "dr_perm_accessibility_btn"
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    const-string v1, "dr_perm_continue"
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bind(Ljava/lang/String;)V
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->refresh()V
    iget-object v1, v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->dialog:Landroid/app/Dialog;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->retintDialog(Landroid/app/Dialog;)V
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMotion;->applyDialog(Landroid/app/Dialog;)V
    goto :done

    :missing_layout
    const-string v0, "Dravion"
    const-string v1, "Permissions layout is missing"
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0x0
    sput-object v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->current:Lcom/rrs/dravion/ui/DravionPermissionsSheet;

    :done
    return-void
.end method

.method public static refresh(Landroid/app/Activity;)V
    .registers 2

    sget-object v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->current:Lcom/rrs/dravion/ui/DravionPermissionsSheet;
    if-eqz v0, :done
    iget-object v0, v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    if-ne v0, p0, :done
    sget-object v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->current:Lcom/rrs/dravion/ui/DravionPermissionsSheet;
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->refresh()V

    :done
    return-void
.end method

.method private bind(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->root:Landroid/view/View;
    if-eqz v0, :done
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :done
    return-void
.end method

.method private isBatteryExempt()Z
    .registers 3

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    const-string v1, "power"
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Landroid/os/PowerManager;
    if-eqz v1, :not_granted
    check-cast v0, Landroid/os/PowerManager;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z
    move-result v0
    return v0

    :not_granted
    const/4 v0, 0x0
    return v0
.end method

.method private refresh()V
    .registers 5

    const-string v0, "dr_perm_usage_status"
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z
    move-result v2
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->setStatus(Ljava/lang/String;Z)V

    const-string v0, "dr_perm_modify_status"
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z
    move-result v2
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->setStatus(Ljava/lang/String;Z)V

    # Fix214: Wireless debugging lives in Writing engine section.
    const-string v0, "dr_perm_wireless_status"
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->writerReady(Landroid/content/Context;)Z
    move-result v2
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->setStatus(Ljava/lang/String;Z)V

    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->updateShizukuStatus()V

    const-string v0, "dr_perm_setup_status"
    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->hasPermission(Ljava/lang/String;)Z
    move-result v2
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->setStatus(Ljava/lang/String;Z)V

    const-string v0, "dr_perm_notification_status"
    const-string v1, "android.permission.POST_NOTIFICATIONS"
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->hasPermission(Ljava/lang/String;)Z
    move-result v2
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->setStatus(Ljava/lang/String;Z)V

    const-string v0, "dr_perm_battery_status"
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->isBatteryExempt()Z
    move-result v2
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->setStatus(Ljava/lang/String;Z)V
    const-string v0, "dr_perm_accessibility_status"
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z
    move-result v2
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->setStatus(Ljava/lang/String;Z)V
    # Fix116: enabled but not running is not "Ready".
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityStuck(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :accessibility_status_done
    const-string v0, "dr_perm_accessibility_status"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :accessibility_status_done
    check-cast v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    const-string v2, "dr_perm_accessibility_stuck"
    const-string v3, "Enabled, not running \u2014 toggle off/on, allow auto-launch, set battery to Unrestricted"
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :accessibility_status_done

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->permissionsReady(Landroid/content/Context;)Z
    move-result v2
    const-string v0, "dr_perm_continue"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    # Keep Continue clickable when blocked so the tap can explain why.
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V
    if-eqz v2, :disabled
    const/high16 v1, 0x3f800000
    goto :alpha
    :disabled
    const/high16 v1, 0x3f000000
    :alpha
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :done
    return-void
.end method

.method private updateShizukuStatus()V
    .registers 6

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z
    move-result v0
    if-eqz v0, :check_binder
    const-string v1, "dr_perm_ready"
    const-string v2, "Ready"
    const/4 v3, 0x1
    goto :set_shizuku_status

    :check_binder
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->isBinderReady()Z
    move-result v0
    if-eqz v0, :start_shizuku
    const-string v1, "dr_perm_not_granted"
    const-string v2, "Not granted"
    const/4 v3, 0x0
    goto :set_shizuku_status

    :start_shizuku
    const-string v1, "dr_perm_start_shizuku"
    const-string v2, "Start Shizuku"
    const/4 v3, 0x0

    :set_shizuku_status
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v4, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "dr_perm_shizuku_status"
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
    check-cast v2, Landroid/widget/TextView;
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    if-eqz v3, :not_granted
    const/high16 v1, 0x3f800000
    goto :set_alpha

    :not_granted
    const/high16 v1, 0x3f800000

    :set_alpha
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setAlpha(F)V

    const-string v1, "dr_perm_shizuku_btn"

    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->view(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :done

    invoke-static {v1, v3}, Lcom/rrs/dravion/ui/DravionPillStyler;->stylePermissionButton(Landroid/view/View;Z)V

    :done
    return-void
.end method

.method private hasPermission(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-virtual {v0, p1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I
    move-result v0
    if-nez v0, :denied
    const/4 v0, 0x1
    return v0
    :denied
    const/4 v0, 0x0
    return v0
.end method

.method private setStatus(Ljava/lang/String;Z)V
    .registers 7

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    check-cast v0, Landroid/widget/TextView;
    if-eqz p2, :missing
    const-string v1, "dr_perm_ready"
    const-string v2, "Ready"
    goto :set_text
    :missing
    const-string v1, "dr_perm_not_granted"
    const-string v2, "Not granted"
    :set_text
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v3, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "_status"

    const-string v2, "_btn"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->view(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :done

    invoke-static {v1, p2}, Lcom/rrs/dravion/ui/DravionPillStyler;->stylePermissionButton(Landroid/view/View;Z)V

    :done
    return-void
.end method

.method private view(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->root:Landroid/view/View;
    if-eqz v0, :missing
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
    :missing
    const/4 v0, 0x0
    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 7

    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->activity:Landroid/app/Activity;

    const-string v2, "dr_perm_continue"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :setup
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->refresh()V
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->permissionsReady(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :continue_ready
    # Blocked: stay on Permissions and say exactly what is missing.
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :need_writer
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :need_writer
    const-string v2, "dr_perm_need_detection"
    const-string v3, "Grant Usage Access or turn on MiraHz Accessibility for detection (one is enough), plus a rate writer: Modify system settings (main, no Shizuku needed) or optional Shizuku/Wireless debugging."
    goto :blocked_toast
    :need_writer
    const-string v2, "dr_perm_need_writer"
    const-string v3, "Turn on Modify system settings to write rates without Shizuku, or use optional Shizuku/Wireless debugging as backup."
    :blocked_toast
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    goto :done
    :continue_ready
    invoke-static {}, Lcom/rrs/dravion/ui/DravionMainUi;->showAppList()V
    goto :done

    :setup
    const-string v2, "dr_perm_setup_btn"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :usage
    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->hasPermission(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :update
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z
    move-result v2
    if-eqz v2, :open_shizuku
    const/4 v2, 0x1
    new-array v2, v2, [Ljava/lang/String;
    const/4 v3, 0x0
    const-string v4, "pm grant com.rrs.dravion android.permission.WRITE_SECURE_SETTINGS"
    aput-object v4, v2, v3
    invoke-static {v2}, Lcom/rrs/dravion/shizuku/ShizukuShell;->run([Ljava/lang/String;)I
    goto :update
    :open_shizuku
    const-string v2, "shizuku"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEngine;->openPermission(Landroid/app/Activity;Ljava/lang/String;)V
    goto :done

    :usage
    const-string v2, "dr_perm_usage_btn"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :shizuku
    invoke-static {v1}, Lcom/rrs/dravion/usage/UsageAccess;->openSettings(Landroid/content/Context;)V
    goto :done

    :shizuku
    const-string v2, "dr_perm_modify_btn"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :wireless_btn214
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionDirectWrite;->openSettings(Landroid/content/Context;)V
    goto :done

    :wireless_btn214
    const-string v2, "dr_perm_wireless_btn"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :shizuku_btn
    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->showDialog(Landroid/app/Activity;)V
    goto :done

    :shizuku_btn
    const-string v2, "dr_perm_shizuku_btn"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :notification
    const-string v2, "shizuku"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEngine;->openPermission(Landroid/app/Activity;Ljava/lang/String;)V
    goto :done

    :notification
    const-string v2, "dr_perm_notification_btn"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :battery
    const-string v2, "android.permission.POST_NOTIFICATIONS"
    invoke-virtual {v1, v2}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :update
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v3
    const-string v4, "dr_notification_prompted"
    const/4 v2, 0x0
    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :mark_notification_prompted
    const-string v2, "android.permission.POST_NOTIFICATIONS"
    invoke-virtual {v1, v2}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :mark_notification_prompted
    goto :notification_settings

    :mark_notification_prompted
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    const/4 v2, 0x1
    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    :request_notification
    const-string v2, "android.permission.POST_NOTIFICATIONS"
    const/16 v3, 0x21
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    if-lt v4, v3, :notification_settings
    const/4 v3, 0x1
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0x0
    aput-object v2, v3, v4
    const/16 v2, 0x6c1
    invoke-virtual {v1, v3, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    goto :done
    :notification_settings
    const-string v2, "android.settings.APP_NOTIFICATION_SETTINGS"
    goto :open_action
    :open_action
    new-instance v3, Landroid/content/Intent;
    invoke-direct {v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v2, "android.provider.extra.APP_PACKAGE"
    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    :try_start_notif
    invoke-virtual {v1, v3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_notif
    .catchall {:try_start_notif .. :try_end_notif} :catch_notif
    goto :done
    :catch_notif
    move-exception v2
    goto :done

    :battery
    const-string v2, "dr_perm_battery_btn"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :accessibility
    const-string v2, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"
    new-instance v3, Landroid/content/Intent;
    invoke-direct {v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "package:"
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-virtual {v3, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    :try_start_batt
    invoke-virtual {v1, v3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_batt
    .catchall {:try_start_batt .. :try_end_batt} :catch_batt
    goto :done
    :catch_batt
    move-exception v2
    goto :done

    :accessibility
    const-string v2, "dr_perm_accessibility_btn"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :done
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionEngine;->openAccessibilitySettings(Landroid/app/Activity;)V
    goto :done

    :update
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->refresh()V

    :done
    return-void
.end method
