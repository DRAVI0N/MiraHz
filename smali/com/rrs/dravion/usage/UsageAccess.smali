.class public final Lcom/rrs/dravion/usage/UsageAccess;
.super Ljava/lang/Object;
.source "UsageAccess.java"

# Dravion: Usage Access (PACKAGE_USAGE_STATS) helper.
#   isGranted()       AppOpsManager.checkOpNoThrow(OPSTR_GET_USAGE_STATS, myUid, packageName)
#   openSettings()    Settings.ACTION_USAGE_ACCESS_SETTINGS for this package
#   ensureRunning()   explicit user flow: prompt (once per process) or start the monitor
#   startIfGranted()  automatic flow (onResume / boot): never opens settings


# static fields
# set when monitoring is explicitly stopped; blocks automatic restarts only
.field public static volatile blocked:Z

# true while ForegroundDetectorService is polling
.field public static volatile running:Z

# Usage Access settings were already opened in this process
.field private static prompted:Z


# direct methods
.method public static isGranted(Landroid/content/Context;)Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "appops"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    if-nez v1, :cond_mgr

    return v0

    :cond_mgr
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "android:get_usage_stats"

    invoke-virtual {v1, v4, v2, v3}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v1

    if-nez v1, :cond_notallowed

    const/4 v0, 0x1

    return v0

    :cond_notallowed
    # MODE_DEFAULT (3): fall back to the manifest permission state
    const/4 v2, 0x3

    if-ne v1, v2, :cond_end

    const-string v1, "android.permission.PACKAGE_USAGE_STATS"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_end

    const/4 v0, 0x1

    :cond_end
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public static openSettings(Landroid/content/Context;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    # retry on the generic Usage Access list (some builds reject the package URI)
    const/4 v1, 0x0

    :try_start_1
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception v0

    const-string v1, "UsageAccess"

    const-string v2, "Unable to open Usage Access settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static start(Landroid/content/Context;)V
    .locals 1

    const-string v0, "usage"

    invoke-static {p0, v0}, Lcom/rrs/dravion/usage/UsageAccess;->startForMode(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static startForMode(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    if-eqz p0, :end

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rrs/dravion/services/ForegroundDetectorService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "dravion_engine_mode"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :end

    :catch_0
    move-exception v0

    const-string v1, "UsageAccess"

    const-string v2, "Unable to start the foreground monitor"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :end
    return-void
.end method

.method public static stop(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :end

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rrs/dravion/services/ForegroundDetectorService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :end

    :catch_0
    move-exception v0

    const-string v1, "UsageAccess"

    const-string v2, "Unable to stop the foreground monitor"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :end
    return-void
.end method

.method public static ensureRunning(Landroid/content/Context;)V
    .locals 2

    # explicit user flow clears the prior manual-stop marker before restarting monitoring
    const/4 v0, 0x0

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->blocked:Z

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->isGranted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_prompt

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    return-void

    :cond_prompt
    # Usage Access missing: send the user to the toggle, once per process.
    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->prompted:Z

    if-nez v0, :cond_done

    const/4 v0, 0x1

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->prompted:Z

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->openSettings(Landroid/content/Context;)V

    :cond_done
    return-void
.end method

.method public static startIfGranted(Landroid/content/Context;)V
    .locals 1

    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->blocked:Z

    if-nez v0, :cond_done

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    :cond_done
    return-void
.end method
