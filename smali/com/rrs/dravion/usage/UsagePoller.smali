.class public final Lcom/rrs/dravion/usage/UsagePoller;
.super Ljava/lang/Object;
.source "UsagePoller.java"

# Dravion: UsageStatsManager.queryEvents() poller.
# Runs on its own HandlerThread.  Event handling:
#   type 1  ACTIVITY_RESUMED  (= legacy MOVE_TO_FOREGROUND)  -> current = (package, class)
#   type 2  ACTIVITY_PAUSED   (= legacy MOVE_TO_BACKGROUND)  -> clear current if it matches
#   type 23 ACTIVITY_STOPPED                                  -> clear current if it matches
# Interval: 500 ms while the screen is interactive, 4 s (no query) while it is off.

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private volatile active:Z

.field private appliedCls:Ljava/lang/String;

.field private appliedPkg:Ljava/lang/String;

.field private curCls:Ljava/lang/String;

.field private curPkg:Ljava/lang/String;

.field private final handler:Landroid/os/Handler;

.field private lastEnd:J

# configured app that currently owns the refresh rate
.field private heldPkg:Ljava/lang/String;

.field private heldCls:Ljava/lang/String;

# "package/class" of activities resumed and not yet stopped
.field private final visible:Ljava/util/HashSet;

.field private final service:Lcom/rrs/dravion/services/ForegroundDetectorService;

.field private final thread:Landroid/os/HandlerThread;

.field private final usm:Landroid/app/usage/UsageStatsManager;

.field private wasInteractive:Z

.field private lastOverride:I

# Fix187: last dispatch; dedupe expires after 3s (turant retry).
.field private lastDispatch:J

# Fix187: writer state -1 unknown, 0 none, 1 modify, 2 shizuku, 3 both
.field private lastWriter:I


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/services/ForegroundDetectorService;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->visible:Ljava/util/HashSet;

    iput-object p1, p0, Lcom/rrs/dravion/usage/UsagePoller;->service:Lcom/rrs/dravion/services/ForegroundDetectorService;

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DravionUsagePoller"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/rrs/dravion/usage/UsagePoller;->handler:Landroid/os/Handler;

    const-string v0, "usagestats"

    invoke-virtual {p1, v0}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/UsageStatsManager;

    iput-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->usm:Landroid/app/usage/UsageStatsManager;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->wasInteractive:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastWriter:I

    return-void
.end method

.method private interactive()Z
    .locals 2

    iget-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->service:Lcom/rrs/dravion/services/ForegroundDetectorService;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-nez v0, :cond_pm

    const/4 v0, 0x1

    return v0

    :cond_pm
    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    return v0
.end method

.method private poll()V
    .locals 12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastEnd:J

    # re-read the last 1.5 s so late-delivered events are not missed
    const-wide/16 v6, 0x5dc

    sub-long/2addr v2, v6

    iget-object v4, p0, Lcom/rrs/dravion/usage/UsagePoller;->usm:Landroid/app/usage/UsageStatsManager;

    if-nez v4, :cond_usm

    iput-wide v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastEnd:J

    return-void

    :cond_usm
    invoke-virtual {v4, v2, v3, v0, v1}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v4

    iput-wide v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastEnd:J

    if-nez v4, :cond_events

    return-void

    :cond_events
    new-instance v5, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v5}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    :cond_loop
    invoke-virtual {v4}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v6

    if-eqz v6, :cond_loop_end

    invoke-virtual {v4, v5}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    invoke-virtual {v5}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v6

    invoke-direct {p0, v5, v6}, Lcom/rrs/dravion/usage/UsagePoller;->track(Landroid/app/usage/UsageEvents$Event;I)V

    # Fix71 Stage2: per-event Log.d removed (1s poll, 1.5s window duplicates; battery/log spam). Event handling unchanged.

    const/4 v7, 0x1

    if-ne v6, v7, :cond_not_resume

    # Seed the configured visible owner during event replay. A popup resume
    # must not replace a configured app that is still present in visible.
    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldPkg:Ljava/lang/String;
    if-eqz v8, :seed_candidate
    invoke-direct {p0, v8}, Lcom/rrs/dravion/usage/UsagePoller;->isVisible(Ljava/lang/String;)Z
    move-result v9
    if-nez v9, :seed_done

    :seed_candidate
    invoke-virtual {v5}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;
    move-result-object v8
    if-eqz v8, :seed_done
    iget-object v9, p0, Lcom/rrs/dravion/usage/UsagePoller;->service:Lcom/rrs/dravion/services/ForegroundDetectorService;
    invoke-virtual {v9, v8}, Lcom/rrs/dravion/services/ForegroundDetectorService;->isConfigured(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :seed_done
    iput-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldPkg:Ljava/lang/String;
    invoke-virtual {v5}, Landroid/app/usage/UsageEvents$Event;->getClassName()Ljava/lang/String;
    move-result-object v9
    iput-object v9, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldCls:Ljava/lang/String;

    :seed_done

    invoke-virtual {v5}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Landroid/app/usage/UsageEvents$Event;->getClassName()Ljava/lang/String;

    move-result-object v8

    iput-object v7, p0, Lcom/rrs/dravion/usage/UsagePoller;->curPkg:Ljava/lang/String;

    iput-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->curCls:Ljava/lang/String;

    goto :cond_loop

    :cond_not_resume
    const/4 v7, 0x2

    if-eq v6, v7, :cond_pause

    const/16 v7, 0x17

    if-ne v6, v7, :cond_loop

    :cond_pause
    invoke-virtual {v5}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->curPkg:Ljava/lang/String;

    if-eqz v7, :cond_loop

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_loop

    invoke-virtual {v5}, Landroid/app/usage/UsageEvents$Event;->getClassName()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->curCls:Ljava/lang/String;

    if-eqz v7, :cond_clear

    if-eqz v8, :cond_clear

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_loop

    :cond_clear
    const/4 v7, 0x0

    iput-object v7, p0, Lcom/rrs/dravion/usage/UsagePoller;->curPkg:Ljava/lang/String;

    iput-object v7, p0, Lcom/rrs/dravion/usage/UsagePoller;->curCls:Ljava/lang/String;

    goto :cond_loop

    :cond_loop_end
    # If replay discovered a configured app behind a popup, apply that
    # app's rate before returning early for the popup foreground event.
    iget-object v6, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldPkg:Ljava/lang/String;
    if-eqz v6, :check_current
    invoke-direct {p0, v6}, Lcom/rrs/dravion/usage/UsagePoller;->isVisible(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :check_current
    iget-object v7, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedPkg:Ljava/lang/String;
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :check_current
    iget-object v7, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldCls:Ljava/lang/String;
    if-eqz v7, :check_current
    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->service:Lcom/rrs/dravion/services/ForegroundDetectorService;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v8
    iput-wide v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastDispatch:J
    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->service:Lcom/rrs/dravion/services/ForegroundDetectorService;
    invoke-virtual {v8, v6, v7}, Lcom/rrs/dravion/services/ForegroundDetectorService;->d(Ljava/lang/String;Ljava/lang/String;)V
    iput-object v6, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedPkg:Ljava/lang/String;
    iput-object v7, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedCls:Ljava/lang/String;
    goto :cond_return

    :check_current
    iget-object v6, p0, Lcom/rrs/dravion/usage/UsagePoller;->curPkg:Ljava/lang/String;

    if-eqz v6, :cond_return

    iget-object v7, p0, Lcom/rrs/dravion/usage/UsagePoller;->curCls:Ljava/lang/String;

    if-eqz v7, :cond_return

    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedPkg:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_apply

    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedCls:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_apply

    # Fix187 watchdog: re-dispatch same app every 3s max.
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iget-wide v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastDispatch:J

    sub-long/2addr v10, v8

    const-wide/16 v8, 0xbb8

    cmp-long v9, v10, v8

    if-ltz v9, :cond_return

    :cond_apply
    # pop-up / floating window: keep the held app's rate while it is still on screen
    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldPkg:Ljava/lang/String;

    if-eqz v8, :do_apply

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :do_apply

    invoke-direct {p0, v8}, Lcom/rrs/dravion/usage/UsagePoller;->isVisible(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :do_apply

    # Log the actual hold path before returning; include the held package.
    new-instance v9, Ljava/lang/StringBuilder;
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "Holding configured visible app over popup foreground: "
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldPkg:Ljava/lang/String;
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    const-string v8, "UsagePoller"
    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    goto :cond_return

    :do_apply
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iput-wide v10, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastDispatch:J

    iput-object v6, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedPkg:Ljava/lang/String;

    iput-object v7, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedCls:Ljava/lang/String;

    iget-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->service:Lcom/rrs/dravion/services/ForegroundDetectorService;

    invoke-virtual {v8, v6, v7}, Lcom/rrs/dravion/services/ForegroundDetectorService;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Lcom/rrs/dravion/services/ForegroundDetectorService;->isConfigured(Ljava/lang/String;)Z

    move-result v9

    const/4 v8, 0x0

    if-eqz v9, :set_held

    move-object v8, v6

    :set_held
    iput-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldPkg:Ljava/lang/String;
    # Fix65 bug hunt: keep held class in sync with held package.
    if-eqz v8, :held_cls_null
    iput-object v7, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldCls:Ljava/lang/String;
    goto :cond_return
    :held_cls_null
    iput-object v8, p0, Lcom/rrs/dravion/usage/UsagePoller;->heldCls:Ljava/lang/String;

    :cond_return
    return-void
.end method


.method private track(Landroid/app/usage/UsageEvents$Event;I)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/app/usage/UsageEvents$Event;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/rrs/dravion/usage/UsagePoller;->visible:Ljava/util/HashSet;

    const/4 v2, 0x1

    if-ne p2, v2, :not_resume

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void

    :not_resume
    # only STOPPED removes: a PAUSED activity can still be visible behind a pop-up
    const/16 v2, 0x17

    if-ne p2, v2, :done

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    :done
    return-void
.end method

.method private isVisible(Ljava/lang/String;)Z
    .locals 4

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/rrs/dravion/usage/UsagePoller;->visible:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :next
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :none

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :next

    const/4 v0, 0x1

    return v0

    :none
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-boolean v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->active:Z

    if-nez v0, :cond_active

    return-void

    :cond_active
    const-wide/16 v0, 0x1f4

    :try_start_0
    iget-object v2, p0, Lcom/rrs/dravion/usage/UsagePoller;->service:Lcom/rrs/dravion/services/ForegroundDetectorService;

    invoke-static {v2}, Lcom/rrs/dravion/usage/UsageAccess;->isGranted(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_granted

    const-string v3, "UsagePoller"

    const-string v4, "Usage Access revoked, stopping service"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Landroid/app/Service;->stopSelf()V

    return-void

    :cond_granted
    # Round 2: poll only while detectorMode is "usage". If the
    # Accessibility engine took over, or Shizuku authorisation was
    # revoked, stop instead of double dispatching / su fallback.
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "usage"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_mode_ok

    const-string v3, "UsagePoller"

    const-string v4, "Detector mode is not usage, stopping service"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Landroid/app/Service;->stopSelf()V

    return-void

    :cond_mode_ok
    invoke-direct {p0}, Lcom/rrs/dravion/usage/UsagePoller;->interactive()Z

    move-result v3

    if-eqz v3, :cond_screen_off

    iget-boolean v4, p0, Lcom/rrs/dravion/usage/UsagePoller;->wasInteractive:Z

    if-nez v4, :cond_poll

    # screen just came back on: let the screen receiver finish, then re-apply
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/rrs/dravion/usage/UsagePoller;->wasInteractive:Z

    const/4 v4, 0x0

    iput-object v4, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedPkg:Ljava/lang/String;

    iput-object v4, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedCls:Ljava/lang/String;

    const-wide/16 v0, 0x5dc

    goto :cond_post

    :cond_poll
    invoke-direct {p0}, Lcom/rrs/dravion/usage/UsagePoller;->checkWriter()V
    invoke-direct {p0}, Lcom/rrs/dravion/usage/UsagePoller;->checkOverride()V
    invoke-direct {p0}, Lcom/rrs/dravion/usage/UsagePoller;->poll()V

    goto :cond_post

    :cond_screen_off
    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/rrs/dravion/usage/UsagePoller;->wasInteractive:Z

    const-wide/16 v0, 0xfa0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_post
    iget-boolean v2, p0, Lcom/rrs/dravion/usage/UsagePoller;->active:Z

    if-eqz v2, :cond_done

    iget-object v2, p0, Lcom/rrs/dravion/usage/UsagePoller;->handler:Landroid/os/Handler;

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_done
    return-void

    :catch_0
    move-exception v2

    const-string v3, "UsagePoller"

    const-string v4, "poll failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-wide/16 v0, 0xbb8

    goto :cond_post
.end method

.method public start()V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->active:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    # first poll replays the last 24 hours to reconstruct long-running visible activities
    const-wide/32 v2, 0x5265c00

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastEnd:J

    iget-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stop()V
    .locals 3

    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->active:Z

    iget-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->handler:Landroid/os/Handler;
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->thread:Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    # Drain an in-flight poll before service restoration. poll() executes its
    # Shizuku command synchronously on this worker, so join prevents late writes.
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    if-ne v1, v0, :join_begin
    return-void

    :join_begin
    const/4 v2, 0x0
    :join_loop
    :try_start_join
    # Fix202 ANR guard: stop() can run on the main thread (service
    # stop / UI toggle) while an in-flight poll waits on shell or
    # wireless connect for tens of seconds. Bound the join on the
    # main thread; background callers still drain fully.
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    if-ne v1, v2, :anr202_join_full
    const-wide/16 v1, 0x5dc
    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    goto :anr202_join_done
    :anr202_join_full
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :anr202_join_done
    const/4 v2, 0x0
    :try_end_join
    goto :join_done

    :catch_join
    move-exception v1
    const/4 v2, 0x1
    goto :join_loop

    :join_done
    if-eqz v2, :join_return
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :join_return
    return-void
    .catch Ljava/lang/InterruptedException; {:try_start_join .. :try_end_join} :catch_join
.end method

.method public clearApplied()V
    # Fix188: .locals 2 (was 1): const-wide v0 pair is v0/v1;
    # with 1 local v1 was p0/this, so the wide constant's high
    # half overwrote this -> VerifyError on iput-wide (Fix187
    # phone crash at app open / FGS onStartCommand).
    .locals 2
    # Fix65 bug hunt: force re-apply on next poll after tile/battery
    # transitions or preference changes.
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedPkg:Ljava/lang/String;
    iput-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->appliedCls:Ljava/lang/String;
    const-wide/16 v0, 0x0
    iput-wide v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastDispatch:J
    return-void
.end method


.method private checkWriter()V
    .locals 3
    # Fix187: writer change (Modify/Shizuku on/off) resets dedupe
    # so current app re-dispatches on this same poll, turant.
    iget-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->service:Lcom/rrs/dravion/services/ForegroundDetectorService;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z
    move-result v1
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z
    move-result v2
    if-eqz v2, :no_shizuku
    add-int/lit8 v1, v1, 0x2
    :no_shizuku
    iget v2, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastWriter:I
    if-eq v1, v2, :done
    iput v1, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastWriter:I
    if-ltz v2, :done
    invoke-virtual {p0}, Lcom/rrs/dravion/usage/UsagePoller;->clearApplied()V
    :done
    return-void
.end method

.method private checkOverride()V
    .locals 5
    # Fix74: schedule/power override starting or ending while the same
    # app stays foreground must re-dispatch (dedupe would hide it).
    iget-object v0, p0, Lcom/rrs/dravion/usage/UsagePoller;->service:Lcom/rrs/dravion/services/ForegroundDetectorService;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRules;->anyEnabled(Landroid/content/Context;)Z
    move-result v1
    iget v2, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastOverride:I
    if-nez v1, :enabled
    if-eqz v2, :done
    const/4 v1, 0x0
    goto :compare
    :enabled
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRules;->overrideHz(Landroid/content/Context;)I
    move-result v1
    :compare
    if-eq v1, v2, :done
    iput v1, p0, Lcom/rrs/dravion/usage/UsagePoller;->lastOverride:I
    invoke-virtual {p0}, Lcom/rrs/dravion/usage/UsagePoller;->clearApplied()V
    if-gtz v1, :on
    const-string v1, "Schedule/power override ended - restoring per-app rate"
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    goto :done
    :on
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRules;->overrideReason(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Override started: "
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
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :done
    return-void
.end method
