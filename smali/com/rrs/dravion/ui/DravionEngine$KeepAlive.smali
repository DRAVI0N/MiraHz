.class public final Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;
.super Ljava/lang/Object;
.source "DravionEngine.java"

# Fix129: keep-alive rebind runs ONLY through captureShizukuOnly
# (authorized Shizuku, never the su fallback in runNow/run).
# Result is checked and failures are logged to Diagnostics.

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field private final ctx:Landroid/content/Context;

.field private final cmd:Ljava/lang/String;

# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;->ctx:Landroid/content/Context;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;->cmd:Ljava/lang/String;
    return-void
.end method

# virtual methods
.method public run()V
    .locals 7
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;->cmd:Ljava/lang/String;
    if-eqz v0, :post_rebind
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :retry_sync
    const-string v1, "bypass"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :rebind
    # Fix183: onUnbind debounce fired -> bypass keep-alive.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;->ctx:Landroid/content/Context;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypass(Landroid/content/Context;)V
    goto :done
    :post_rebind
    # Null cmd = post-rebind check so detectorMode flips back to
    # Accessibility and Usage polling stops without reopening
    # the app. Fix134: must NOT clear keepAliveRetryPending or
    # touch the retry cap; a pending unauthorized retry (if any)
    # still owns that flag and fires on its own schedule.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;->ctx:Landroid/content/Context;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V
    goto :done
    :retry_sync
    # Empty cmd = capped unauthorized-retry re-sync (Fix134).
    # Clear pending, then sync marked retry-driven so it can
    # schedule at most the remaining capped attempts and can
    # never re-arm the cap into the Fix133 infinite loop.
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryPending:Z
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;->ctx:Landroid/content/Context;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionEngine;->syncFromKeepAliveRetry(Landroid/content/Context;)V
    goto :done
    :rebind
    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->captureShizukuOnly(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;->ctx:Landroid/content/Context;
    if-nez v0, :have_result
    const-string v2, "Accessibility keep-alive failed: Shizuku not authorized (no su fallback used)"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    goto :done
    :have_result
    const-string v2, "0\n"
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :failed
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Accessibility keep-alive: rebind command ok via Shizuku, enabled list now: "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v3
    const/16 v4, 0xc8
    if-le v3, v4, :ok_short
    sub-int v3, v3, v4
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    :ok_short
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    # Re-sync in 500ms: if the service bound, engine flips back.
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    new-instance v3, Landroid/os/Handler;
    invoke-direct {v3, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v2, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;
    const/4 v4, 0x0
    invoke-direct {v2, v1, v4}, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const-wide/16 v4, 0x1f4
    # Fix183: post-rebind re-sync 500ms (was 2s)
    invoke-virtual {v3, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :done
    :failed
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Accessibility keep-alive failed: shell result "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v3
    const/16 v4, 0xc8
    if-le v3, v4, :short_result
    const/4 v3, 0x0
    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    :short_result
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method
