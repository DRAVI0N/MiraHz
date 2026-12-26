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

# Fix120: true while TabActivity is resumed. startForMode only
# issues startForegroundService() from a foreground context
# (activity caller or appForeground); boot/background starts are
# deferred instead of risking DidNotStartInTime process crash.
.field public static volatile appForeground:Z

# Fix120: deferred-start Diagnostics line already written (dedupe
# against Accessibility tick sync retries); reset on real start.
.field private static deferredLogged:Z

# Fix181: true only synchronously inside BootReceiver.onReceive
# (FGS-exempt window); startForMode/startBootWait may start then.
.field public static volatile bootWindow:Z

# Fix181: true while the boot-wait FGS is waiting for Shizuku /
# Accessibility; Engine.sync stop() must not kill it early.
.field public static volatile bootWaitActive:Z

# Fix221: last FGS start request (duplicate start guard)
.field private static volatile lastStart221:J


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

    invoke-static {p0, v0}, Lcom/rrs/dravion/usage/UsageAccess;->startForMode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return-void
.end method

.method public static startForMode(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 6

    # Fix119: returns true only if startForegroundService() was
    # actually issued, so Engine.sync does not cache the mode as
    # done after a refused start (boot/background restriction)
    # and the next resume/sync retries. Only start the FGS when
    # it will really poll: mode "usage" AND Usage Access granted
    # (otherwise the service would promote then immediately stop,
    # and in Accessibility mode polling must not run at all).
    if-nez p0, :have_ctx

    const/4 v0, 0x0

    return v0

    :have_ctx
    const-string v0, "usage"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :usage_mode

    const/4 v0, 0x0

    return v0

    :usage_mode
    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->isGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :granted

    const-string v0, "Foreground monitor not started: Usage Access not granted"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    :granted
    # Fix120 gate: only start the FGS when promotion is expected to
    # succeed promptly - caller is an Activity (resume/UI flow) or
    # the app is in the foreground. BootReceiver no longer calls
    # here at all, and Accessibility-tick fallback starts while the
    # app is backgrounded are deferred to the next app open. A
    # deferred start returns false so Engine.sync retries later;
    # polling simply waits, the process cannot crash.
    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->appForeground:Z

    if-nez v0, :allowed

    # Fix181: boot receiver window is FGS-exempt.
    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->bootWindow:Z

    if-nez v0, :allowed

    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :allowed

    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->deferredLogged:Z

    if-nez v0, :deferred_done

    const/4 v0, 0x1

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->deferredLogged:Z

    const-string v0, "FGS start deferred: app not in foreground (boot/background); starts when MiraHz is opened"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    :deferred_done
    const/4 v0, 0x0

    return v0

    :allowed
    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->running:Z
    if-eqz v0, :fgs_check221
    const/4 v0, 0x1
    return v0
    :fgs_check221
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    sget-wide v2, Lcom/rrs/dravion/usage/UsageAccess;->lastStart221:J
    sub-long v2, v0, v2
    const-wide/16 v4, 0x7d0
    cmp-long v2, v2, v4
    if-gez v2, :fgs_start221
    sget-wide v2, Lcom/rrs/dravion/usage/UsageAccess;->lastStart221:J
    const-wide/16 v4, 0x0
    cmp-long v2, v2, v4
    if-lez v2, :fgs_start221
    const/4 v0, 0x1
    return v0
    :fgs_start221
    sput-wide v0, Lcom/rrs/dravion/usage/UsageAccess;->lastStart221:J
    const/4 v0, 0x0

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->deferredLogged:Z

    const-string v0, "FGS start requested"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rrs/dravion/services/ForegroundDetectorService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "dravion_engine_mode"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    # Fix119: ForegroundServiceStartNotAllowedException (boot /
    # background start restrictions, Android 12+/15 type rules),
    # SecurityException etc. must never crash the app. Log to
    # Diagnostics and report failure so sync retries later
    # (app open / resume / Accessibility path).
    move-exception v0
    const-wide/16 v1, 0x0
    sput-wide v1, Lcom/rrs/dravion/usage/UsageAccess;->lastStart221:J

    const-string v1, "UsageAccess"

    const-string v2, "Unable to start the foreground monitor"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Foreground monitor start refused: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public static stop(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :end

    # Fix181: never kill the boot-wait FGS from a sync while it is
    # still legitimately waiting (toggle ON, Service ON, engine
    # not yet Accessibility). Service OFF / toggle OFF / healthy
    # Accessibility still stop it.
    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->bootWaitActive:Z
    if-eqz v0, :do_stop
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBootStart;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :do_stop
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :do_stop
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :do_stop
    return-void
    :do_stop
    const-wide/16 v0, 0x0
    sput-wide v0, Lcom/rrs/dravion/usage/UsageAccess;->lastStart221:J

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

.method public static startBootWait(Landroid/content/Context;)Z
    .locals 3

    # Fix181: start the monitor FGS in boot-wait mode. Only inside
    # the boot receiver window (exempt); anywhere else refused so
    # no background FGS start can crash the process.
    if-eqz p0, :refused
    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->bootWindow:Z
    if-eqz v0, :refused
    const-string v0, "Boot auto-start: waiting for Shizuku/Accessibility in background"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/rrs/dravion/services/ForegroundDetectorService;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "dr_boot_wait"
    const/4 v2, 0x1
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object v0
    :try_start
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end
    .catchall {:try_start .. :try_end} :catch
    const/4 v0, 0x1
    return v0
    :catch
    move-exception v0
    const-string v1, "UsageAccess"
    const-string v2, "Boot-wait FGS start refused"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :refused
    const/4 v0, 0x0
    return v0
.end method
