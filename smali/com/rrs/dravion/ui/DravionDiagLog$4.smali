.class Lcom/rrs/dravion/ui/DravionDiagLog$4;
.super Ljava/lang/Object;
.source "DravionDiagLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionDiagLog;->startTicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 294
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 296
    # getter for: Lcom/rrs/dravion/ui/DravionDiagLog;->rowsRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$500()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_12

    :cond_8
    # getter for: Lcom/rrs/dravion/ui/DravionDiagLog;->rowsRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$500()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 297
    :goto_12
    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_2e

    .line 300
    :cond_1b
    # getter for: Lcom/rrs/dravion/ui/DravionDiagLog;->paused:Z
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$400()Z

    move-result v0

    if-nez v0, :cond_24

    # invokes: Lcom/rrs/dravion/ui/DravionDiagLog;->render()V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$200()V

    .line 301
    :cond_24
    # getter for: Lcom/rrs/dravion/ui/DravionDiagLog;->handler:Landroid/os/Handler;
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$600()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 302
    return-void

    .line 298
    :cond_2e
    :goto_2e
    return-void
.end method
