.class Lcom/rrs/dravion/services/DravionRateOverlayService$Ticker;
.super Ljava/lang/Object;
.source "DravionRateOverlayService.java"
.implements Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;

.method constructor <init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Ticker;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
    .registers 5
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Ticker;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-virtual {v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->tick()V
    sget-boolean v1, Lcom/rrs/dravion/services/DravionRateOverlayService;->running:Z
    if-eqz v1, :done
    iget-object v1, v0, Lcom/rrs/dravion/services/DravionRateOverlayService;->handler:Landroid/os/Handler;
    if-eqz v1, :done
    const-wide/16 v2, 0xfa
    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :done
    return-void
.end method
