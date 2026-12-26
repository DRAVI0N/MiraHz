.class public final Lcom/rrs/dravion/views/PermissionsActivity;
.super Lh/e;
.source "PermissionsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final synthetic w:I


# instance fields
.field public r:Lc3/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh/e;-><init>()V

    return-void
.end method


.method private bind(Ljava/lang/String;)V
    .locals 2

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :end

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :end
    return-void
.end method

.method private isWriteGranted()Z
    .locals 4

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v2, v0, v1}, Lcom/rrs/dravion/views/PermissionsActivity;->checkPermission(Ljava/lang/String;II)I

    move-result v0

    if-nez v0, :no

    const/4 v0, 0x1

    return v0

    :no
    const/4 v0, 0x0

    return v0
.end method

.method private openNotificationSettings()V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "Could not open notification settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private requestNotifications()V
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :api_33

    invoke-direct {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->openNotificationSettings()V

    return-void

    :api_33
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :not_granted

    return-void

    :not_granted
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "dr_notification_prompted"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :request

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :request

    invoke-direct {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->openNotificationSettings()V

    return-void

    :request
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/16 v2, 0x6c1

    invoke-virtual {p0, v1, v2}, Lcom/rrs/dravion/views/PermissionsActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private requestBatteryExemption()V
    .locals 4

    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :open_settings

    return-void

    :open_settings
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "Could not open battery exemption settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private onSetupClick()V
    .locals 6

    invoke-direct {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->isWriteGranted()Z

    move-result v0

    if-nez v0, :ready

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z

    move-result v0

    if-eqz v0, :request_shizuku

    :grant
    const/4 v3, 0x1

    new-array v0, v3, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "pm grant com.rrs.dravion android.permission.WRITE_SECURE_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->run([Ljava/lang/String;)I

    const-string v1, "dr_perm_granting"

    const-string v2, "Granting access via Shizuku…"

    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->scheduleRefresh()V

    return-void

    :request_shizuku
    const-string v1, "shizuku"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEngine;->openPermission(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :ready
    const-string v1, "dr_perm_setup_ready_toast"

    const-string v2, "Setup is already ready."

    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private scheduleRefresh()V
    .locals 4

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/rrs/dravion/views/PermissionsActivity$1;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/views/PermissionsActivity$1;-><init>(Lcom/rrs/dravion/views/PermissionsActivity;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private updateButton(Ljava/lang/String;Z)V
    .locals 3

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :end

    const-string v1, "dr_perm_continue"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :normal_enabled

    # Continue stays clickable when blocked so the tap can explain why;
    # alpha below still shows the blocked state.
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    goto :alpha_check

    :normal_enabled
    invoke-virtual {v0, p2}, Landroid/view/View;->setEnabled(Z)V

    :alpha_check
    if-eqz p2, :on

    const/high16 v1, 0x3f800000

    goto :alpha

    :on
    const/high16 v1, 0x3f000000

    :alpha
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const-string v1, "dr_perm_continue"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :end

    xor-int/lit8 v1, p2, 0x1

    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionPillStyler;->stylePermissionButton(Landroid/view/View;Z)V

    :end
    return-void
.end method

.method private updateStatus(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :end

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :on

    const/high16 v1, 0x3f000000

    goto :alpha

    :on
    const/high16 v1, 0x3f800000

    :alpha
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :end
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionUi;->wrapContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Lh/e;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public finish()V
    .locals 0

    invoke-super {p0}, Lh/e;->finish()V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBackTransition(Landroid/app/Activity;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    if-eqz p1, :end

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const-string v1, "dr_perm_setup_btn"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :usage

    invoke-direct {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->onSetupClick()V

    return-void

    :usage
    const-string v1, "dr_perm_usage_btn"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :shizuku

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->openSettings(Landroid/content/Context;)V

    return-void

    :shizuku
    const-string v1, "dr_perm_modify_btn"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :wireless_btn214

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->openSettings(Landroid/content/Context;)V

    return-void

    :wireless_btn214
    const-string v1, "dr_perm_wireless_btn"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :shizuku_btn

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->showDialog(Landroid/app/Activity;)V

    return-void

    :shizuku_btn
    const-string v1, "dr_perm_shizuku_btn"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :notifications

    const-string v1, "shizuku"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEngine;->openPermission(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :notifications
    const-string v1, "dr_perm_notification_btn"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :battery

    invoke-direct {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->requestNotifications()V

    return-void

    :battery
    const-string v1, "dr_perm_battery_btn"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :cont

    invoke-direct {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->requestBatteryExemption()V

    return-void

    :cont
    const-string v1, "dr_perm_continue"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :end

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->permissionsReady(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :continue_ready

    # Blocked: stay on Permissions and say exactly what is missing.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :need_writer

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :need_writer

    const-string v0, "dr_perm_need_detection"

    const-string v1, "Grant Usage Access or turn on MiraHz Accessibility for detection (one is enough), plus a rate writer: Modify system settings (main, no Shizuku needed) or optional Shizuku/Wireless debugging."

    goto :blocked_toast

    :need_writer
    const-string v0, "dr_perm_need_writer"

    const-string v1, "Turn on Modify system settings to write rates without Shizuku, or use optional Shizuku/Wireless debugging as backup."

    :blocked_toast
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :end

    :continue_ready
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->continueToMain(Landroid/app/Activity;)V

    :end
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBeforeCreate(Landroid/app/Activity;)V

    invoke-super {p0, p1}, Lw0/i;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyAfterCreate(Landroid/app/Activity;)V

    :try_start_0
    const-string v0, "dravion_permissions"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->setContentView(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->onContent(Landroid/app/Activity;)V

    const-string v0, "dr_permissions_root"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :no_root

    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :status_done

    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    :status_done
    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "navigation_bar_height"

    const-string v5, "dimen"

    invoke-virtual {v1, v3, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x0

    if-lez v1, :nav_done

    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    :nav_done
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    :no_root
    const-string v0, "dr_perm_setup_btn"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->bind(Ljava/lang/String;)V

    const-string v0, "dr_perm_usage_btn"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->bind(Ljava/lang/String;)V

    const-string v0, "dr_perm_modify_btn"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->bind(Ljava/lang/String;)V

    const-string v0, "dr_perm_wireless_btn"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->bind(Ljava/lang/String;)V

    const-string v0, "dr_perm_shizuku_btn"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->bind(Ljava/lang/String;)V

    const-string v0, "dr_perm_continue"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->bind(Ljava/lang/String;)V

    const-string v0, "dr_perm_notification_btn"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->bind(Ljava/lang/String;)V

    const-string v0, "dr_perm_battery_btn"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->bind(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->refreshStatuses()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :end

    :catch_0
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "Permissions onCreate failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :end
    return-void
.end method

.method public onDestroy()V
    .locals 0

    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuPermissionUi;->uninstall()V

    invoke-super {p0}, Lh/e;->onDestroy()V

    return-void
.end method

.method public onResume()V
    .locals 3

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->ensureFresh(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :fresh

    return-void

    :fresh
    invoke-super {p0}, Lw0/i;->onResume()V

    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->applyPending(Landroid/content/Context;)Z

    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->refreshStatuses()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :end

    :catch_0
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "Permissions refresh failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :end
    return-void
.end method

.method public refreshStatuses()V
    .locals 6

    invoke-direct {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->isWriteGranted()Z

    move-result v0

    if-eqz v0, :setup_off

    const-string v1, "dr_perm_setup_ready"

    const-string v2, "Ready"

    goto :setup_text

    :setup_off
    const-string v1, "dr_perm_setup_missing"

    const-string v2, "Not configured"

    :setup_text
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dr_perm_setup_status"

    invoke-direct {p0, v2, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "dr_perm_setup_btn"

    invoke-direct {p0, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateButton(Ljava/lang/String;Z)V

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->isGranted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :usage_off

    const-string v1, "dr_perm_granted"

    const-string v2, "Granted"

    goto :usage_text

    :usage_off
    const-string v1, "dr_perm_not_granted"

    const-string v2, "Not granted"

    :usage_text
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dr_perm_usage_status"

    invoke-direct {p0, v2, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "dr_perm_usage_btn"

    invoke-direct {p0, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateButton(Ljava/lang/String;Z)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :modify_off

    const-string v1, "dr_perm_granted"

    const-string v2, "Granted"

    goto :modify_text

    :modify_off
    const-string v1, "dr_perm_not_granted"

    const-string v2, "Not granted"

    :modify_text
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dr_perm_modify_status"

    invoke-direct {p0, v2, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "dr_perm_modify_btn"

    invoke-direct {p0, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateButton(Ljava/lang/String;Z)V

    # Fix214: Wireless debugging in Writing engine section.
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->writerReady(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :wireless_off214

    const-string v1, "dr_perm_ready"

    const-string v2, "Ready"

    goto :wireless_text214

    :wireless_off214
    const-string v1, "dr_perm_not_granted"

    const-string v2, "Not granted"

    :wireless_text214
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dr_perm_wireless_status"

    invoke-direct {p0, v2, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "dr_perm_wireless_btn"

    invoke-direct {p0, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateButton(Ljava/lang/String;Z)V

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z

    move-result v0

    if-eqz v0, :shizuku_off

    const-string v1, "dr_perm_granted"

    const-string v2, "Granted"

    goto :shizuku_text

    :shizuku_off
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->isBinderReady()Z

    move-result v2

    if-eqz v2, :shizuku_stopped

    const-string v1, "dr_perm_not_granted"

    const-string v2, "Not granted"

    goto :shizuku_text

    :shizuku_stopped
    const-string v1, "dr_perm_start_shizuku"

    const-string v2, "Start Shizuku"

    :shizuku_text
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dr_perm_shizuku_status"

    invoke-direct {p0, v2, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "dr_perm_shizuku_btn"

    invoke-direct {p0, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateButton(Ljava/lang/String;Z)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :notifications_check

    const/4 v0, 0x1

    goto :notifications_done

    :notifications_check
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :notifications_denied

    const/4 v0, 0x1

    goto :notifications_done

    :notifications_denied
    const/4 v0, 0x0

    :notifications_done
    if-eqz v0, :notifications_missing

    const-string v1, "dr_perm_granted"

    const-string v2, "Granted"

    goto :notifications_text

    :notifications_missing
    const-string v1, "dr_perm_not_granted"

    const-string v2, "Not granted"

    :notifications_text
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dr_perm_notification_status"

    invoke-direct {p0, v2, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "dr_perm_notification_btn"

    invoke-direct {p0, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateButton(Ljava/lang/String;Z)V

    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {p0}, Lcom/rrs/dravion/views/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :battery_missing

    const-string v1, "dr_perm_granted"

    const-string v2, "Granted"

    goto :battery_text

    :battery_missing
    const-string v1, "dr_perm_not_granted"

    const-string v2, "Not granted"

    :battery_text
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dr_perm_battery_status"

    invoke-direct {p0, v2, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "dr_perm_battery_btn"

    invoke-direct {p0, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateButton(Ljava/lang/String;Z)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->permissionsReady(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "dr_perm_continue"

    invoke-direct {p0, v1, v0}, Lcom/rrs/dravion/views/PermissionsActivity;->updateButton(Ljava/lang/String;Z)V

    return-void
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1}, Lh/e;->startActivity(Landroid/content/Intent;)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyForwardTransition(Landroid/app/Activity;)V

    return-void
.end method

.method public final w()Lc3/b;
    .locals 0

    iget-object p0, p0, Lcom/rrs/dravion/views/PermissionsActivity;->r:Lc3/b;

    return-object p0
.end method
