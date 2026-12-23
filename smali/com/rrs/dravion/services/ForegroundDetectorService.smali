.class public final Lcom/rrs/dravion/services/ForegroundDetectorService;
.super Landroid/app/Service;
.source ""


# static fields
.field private static volatile sInstance:Lcom/rrs/dravion/services/ForegroundDetectorService;

.field public static final synthetic v:I


# instance fields
.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:J

.field public final g:I

.field public h:Landroid/content/SharedPreferences;

.field public i:Landroid/content/SharedPreferences;

.field public j:Landroid/content/SharedPreferences;

.field public k:Le3/a;

.field public l:I

.field public m:Z

.field public n:I

.field public o:Le3/a;

.field public p:Z

.field public q:Z

.field public r:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field public s:Lh3/d;

.field public t:Ljava/lang/String;

.field public u:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public w:Lcom/rrs/dravion/usage/UsagePoller;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-string v0, "FOREGROUND_SERVICE"

    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->d:Ljava/lang/String;

    const-string v0, "com.android.vending"

    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->e:Ljava/lang/String;

    const v0, 0x36ee80

    invoke-static {v0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->f:J

    const/4 v0, 0x5

    iput v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->g:I

    const/16 v0, 0x64

    iput v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->n:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->p:Z

    return-void
.end method

.method public final a()V
    .locals 5

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->j:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->m:Z

    const v3, 0x7f10002b

    invoke-virtual {p0, v3}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iget-object v4, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->k:Le3/a;

    if-eqz v4, :cond_0

    invoke-virtual {p0, v4}, Landroid/app/Service;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iput-object v1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->k:Le3/a;

    :cond_0
    if-eqz v3, :cond_1

    new-instance v1, Le3/a;

    new-instance v3, Lcom/rrs/dravion/services/ForegroundDetectorService$a;

    invoke-direct {v3, p0}, Lcom/rrs/dravion/services/ForegroundDetectorService$a;-><init>(Lcom/rrs/dravion/services/ForegroundDetectorService;)V

    invoke-direct {v1, v3, v2}, Le3/a;-><init>(Lz3/l;I)V

    iput-object v1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->k:Le3/a;

    const v1, 0x7f10002c

    invoke-virtual {p0, v1}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getString(R.string.battery_level_key)"

    invoke-static {v1, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "0"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lx/d;->b(Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->l:I

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->k:Le3/a;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v1, v2}, Landroid/app/Service;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 1
    iget-object p0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->d:Ljava/lang/String;

    const-string v0, "BATTERY RECEIVER DONE"

    .line 2
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    const-string p0, "defaultPreferences"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    throw v1
.end method

.method public final b()V
    .locals 1

    # Lock-screen refresh-rate feature removed. Keep detector active.
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->p:Z

    # Unregister any receiver left from a previous service state.
    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->o:Le3/a;
    if-eqz v0, :cond_done

    invoke-virtual {p0, v0}, Landroid/app/Service;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0
    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->o:Le3/a;

    :cond_done
    return-void
.end method

.method public final c(I)V
    .locals 5
    move-object v2, p0
    iget-boolean v3, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->m:Z

    iput p1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->n:I

    iget v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->l:I

    const/4 v1, 0x0

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iput-boolean p1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->m:Z
    const/4 v4, 0x0
    if-eq p1, v3, :state_same
    const/4 v4, 0x1
    :state_same

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->s:Lh3/d;

    if-eqz p0, :cond_1

    # Fix85: BATTERY_CHANGED fires on every level/temp change. Only
    # apply the battery rate on entering the limit state, or if
    # originals were restored since (restored flag set). Otherwise
    # the rate is already applied; re-submitting shell commands on
    # every broadcast wastes battery and spams the log.
    if-nez v4, :battery_apply_needed

    iget-boolean v0, p0, Lh3/d;->restored:Z

    if-eqz v0, :goto_1

    :battery_apply_needed

    .line 1
    invoke-virtual {p0}, Lh3/d;->j()Lz3/l;

    move-result-object p1

    iget-object p0, p0, Lh3/d;->h:Ljava/util/List;

    # Fix65 bug hunt: empty/stale rate list must not crash battery path.
    if-eqz p0, :goto_1
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :goto_1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz v4, :apply_battery
    check-cast p0, Ljava/lang/Number;
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I
    move-result v0
    const-string v1, "battery limit"
    invoke-static {v2, v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->recordKeepFg(Landroid/content/Context;ILjava/lang/String;)V
    const/4 v1, 0x0
    :apply_battery
    invoke-interface {p1, p0}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    const-string p0, "refreshRateSwitcher"

    .line 2
    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    if-eqz v4, :no_battery_log
    # Fix75: preserve req (per-app rate re-applies on next poll);
    # recordKeepFg(0) falsely showed Auto/restored in Diagnostics.
    const-string v1, "battery recovered"
    invoke-static {v2, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->noteReason(Landroid/content/Context;Ljava/lang/String;)V
    :no_battery_log
    # Fix65 bug hunt: battery recovered above threshold; clear the
    # poller dedupe so the foreground app rate is re-applied.
    # Fix85: only on the recovery transition. Clearing on every
    # BATTERY_CHANGED broadcast re-dispatched the foreground app
    # (and repeated original restoration) again and again.
    if-eqz v4, :return_now

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->w:Lcom/rrs/dravion/usage/UsagePoller;
    if-eqz v0, :return_now
    invoke-virtual {v0}, Lcom/rrs/dravion/usage/UsagePoller;->clearApplied()V
    :return_now
    return-void
    :goto_1
    return-void
.end method

.method public onCreate()V
    .locals 4

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->init(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->d:Ljava/lang/String;

    const-string v1, "I\'m alive and well"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/app/Service;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000e9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Service;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "getSharedPreferences(\n  \u2026   MODE_PRIVATE\n        )"

    invoke-static {v0, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->h:Landroid/content/SharedPreferences;

    invoke-virtual {p0}, Landroid/app/Service;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f10003f

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Landroid/app/Service;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->i:Landroid/content/SharedPreferences;

    const-string v0, "context"

    .line 1
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lg3/b;->b(Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-string v2, "{\n            launcherAp\u2026nfo.packageName\n        }"

    invoke-static {v0, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    :goto_0
    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->t:Ljava/lang/String;

    invoke-static {p0}, Lg3/b;->a(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lr3/d;->v(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ld3/a;

    .line 3
    iget-object v3, v3, Ld3/a;->b:Ljava/lang/String;

    .line 4
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    const-string v0, "<this>"

    .line 5
    invoke-static {v2, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashSet;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lr3/d;->v(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-static {v3}, Le2/f;->k(I)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v2, v0}, Lr3/g;->z(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/Collection;

    .line 6
    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->u:Ljava/util/HashSet;

    new-instance v0, Lh3/d;

    invoke-direct {v0, p0}, Lh3/d;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->s:Lh3/d;

    invoke-static {p0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "getDefaultSharedPreferences(this)"

    invoke-static {v0, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->j:Landroid/content/SharedPreferences;

    new-instance v2, Lf3/a;

    invoke-direct {v2, p0}, Lf3/a;-><init>(Lcom/rrs/dravion/services/ForegroundDetectorService;)V

    iput-object v2, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->r:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->j:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_3

    const v2, 0x7f1000db

    invoke-virtual {p0, v2}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    iput-boolean v1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->q:Z

    .line 7
    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->d:Ljava/lang/String;

    const-string v1, "Initializing receivers"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->a()V

    invoke-virtual {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->b()V

    sput-object p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->sInstance:Lcom/rrs/dravion/services/ForegroundDetectorService;

    return-void

    :cond_3
    const-string p0, "defaultPreferences"

    .line 8
    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onDestroy()V
    .locals 3

    const/4 v0, 0x0

    sput-object v0, Lcom/rrs/dravion/services/ForegroundDetectorService;->sInstance:Lcom/rrs/dravion/services/ForegroundDetectorService;

    # Stop monitoring before requesting restoration.
    invoke-virtual {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->h()V

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->s:Lh3/d;
    if-eqz v0, :restore_done
    invoke-virtual {v0}, Lh3/d;->restoreOriginal()V
    :restore_done

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->d:Ljava/lang/String;

    const-string v1, "I\'m being killed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->o:Le3/a;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/app/Service;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->k:Le3/a;

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/app/Service;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_1
    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->j:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->r:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    if-eqz v2, :cond_2

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void

    # Fix71 Stage2: lateinit fields can be null if onCreate failed early;
    # teardown must not crash (restore already done above).
    :cond_2
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void

    :cond_3
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method



.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 5

    if-eqz p1, :read_mode

    const-string v0, "disable_foreground_detector_service"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :read_mode

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->d:Ljava/lang/String;

    const-string v1, "Disabling received, killing service..."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->blocked:Z

    invoke-virtual {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->h()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    const/4 v0, 0x2

    return v0

    :read_mode
    # Round 2 (verifier FAIL): never trust the intent mode extra.
    # Recompute detectorMode at start; the polling FGS runs only in
    # "usage" mode. In "accessibility" mode it must stop (the
    # Accessibility service dispatches; running both double
    # dispatches), and in "none" mode nothing is authorised.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "usage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :not_none

    invoke-virtual {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->h()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    const/4 v0, 0x2

    return v0

    :not_none
    invoke-virtual {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->g()V

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->isGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :usage_granted

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->d:Ljava/lang/String;

    const-string v1, "Usage Access is not granted, stopping"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->h()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    const/4 v0, 0x2

    return v0

    :usage_granted
    const/4 v0, 0x1

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->running:Z

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->w:Lcom/rrs/dravion/usage/UsagePoller;

    if-nez v0, :started

    new-instance v0, Lcom/rrs/dravion/usage/UsagePoller;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/usage/UsagePoller;-><init>(Lcom/rrs/dravion/services/ForegroundDetectorService;)V

    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->w:Lcom/rrs/dravion/usage/UsagePoller;

    invoke-virtual {v0}, Lcom/rrs/dravion/usage/UsagePoller;->start()V

    :started
    const/4 v0, 0x1

    return v0

.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    # Dravion: body of the former window-event callback, fed with the package/class
    # of the activity that UsageStats reports as resumed.

    iget-boolean v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->q:Z

    if-nez v0, :cond_end

    iget-boolean v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->m:Z

    if-nez v0, :cond_end

    iget-boolean v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->p:Z

    if-eqz v0, :cond_end

    if-eqz p1, :cond_end

    if-eqz p2, :cond_end

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->e:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_end

    # Launcher membership is not required: non-launcher/system activities
    # must also reach the configured-rate or System Default decision.

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->t:Ljava/lang/String;

    if-eqz v0, :cond_end

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_resolve

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "recent"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_end

    const-string v1, "scrollview"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_end

    :cond_resolve
    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Service;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_end

    iget-object v2, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->s:Lh3/d;

    if-eqz v2, :cond_end

    invoke-virtual {v2}, Lh3/d;->j()Lz3/l;

    move-result-object v2

    iget-object v3, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->h:Landroid/content/SharedPreferences;

    if-eqz v3, :cond_end

    iget-object v4, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->i:Landroid/content/SharedPreferences;

    if-eqz v4, :cond_end

    iget-object v5, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->category:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    # Fix74: schedule/power override wins over per-app/category.
    const-string v5, "per-app/category"
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->overrideHz(Landroid/content/Context;)I
    move-result v1
    if-lez v1, :no_override
    move v0, v1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->overrideReason(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v5
    :no_override
    if-gtz v0, :rate_configured

    const-string v1, "per-app/category auto"
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->record(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->s:Lh3/d;

    if-eqz v0, :cond_end

    invoke-virtual {v0}, Lh3/d;->restoreOriginal()V

    goto :cond_end

    :rate_configured
    invoke-static {p0, p1, v0, v5}, Lcom/rrs/dravion/ui/DravionEventLog;->record(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_end
    return-void
.end method

.method public final g()V
    .locals 5

    # Dravion: promote to a foreground service so ColorOS does not kill the monitor.
    # Never throws: a refused startForeground() leaves a plain background service.
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    new-instance v1, Landroid/app/NotificationChannel;

    # Fix47: user does not want the monitor notification. Android
    # requires a notification while a foreground service runs (and
    # dropping FGS would let ColorOS kill refresh monitoring), so make
    # it as invisible as allowed: new MIN-importance channel (existing
    # channel importance cannot be lowered in code), silent, no badge,
    # no vibration, hidden on lockscreen. It collapses to the bottom
    # of the shade with no status-bar icon/sound.
    const-string v2, "dravion_monitor_min"

    const-string v3, "Dravion monitoring"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v1, v4}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    const/4 v4, -0x1

    invoke-virtual {v1, v4}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    const-string v3, "dravion_monitor"

    invoke-virtual {v0, v3}, Landroid/app/NotificationManager;->deleteNotificationChannel(Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rrs/dravion/views/TabActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    # Fix47: reuse the existing task/instance (singleTop TabActivity)
    # instead of stacking a second TabActivity from the notification.
    const v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    const v1, 0x44000000

    const/4 v3, 0x0

    invoke-static {p0, v3, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x7f0800b0

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    const-string v2, "Dravion"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    const-string v2, "Refresh rate monitoring is active"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    const/4 v0, -0x2

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    const/4 v0, -0x1

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x1d2b

    invoke-virtual {p0, v1, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->d:Ljava/lang/String;

    const-string v2, "startForeground failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public final h()V
    .locals 2

    iget-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->w:Lcom/rrs/dravion/usage/UsagePoller;

    if-eqz v0, :cond_poller

    invoke-virtual {v0}, Lcom/rrs/dravion/usage/UsagePoller;->stop()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->w:Lcom/rrs/dravion/usage/UsagePoller;

    :cond_poller
    const/4 v0, 0x0

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->running:Z

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/app/Service;->stopForeground(Z)V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final isConfigured(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Service;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->category:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->i:Landroid/content/SharedPreferences;

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iget-object v2, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->h:Landroid/content/SharedPreferences;

    invoke-interface {v2, p1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v4, :no

    const/4 v0, 0x1

    :no
    return v0

    :catch_0
    move-exception v1

    return v0
.end method
