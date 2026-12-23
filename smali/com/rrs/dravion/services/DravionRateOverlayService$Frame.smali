.class Lcom/rrs/dravion/services/DravionRateOverlayService$Frame;
.super Ljava/lang/Object;
.source "DravionRateOverlayService.java"
.implements Landroid/view/Choreographer$FrameCallback;

.field final synthetic this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;

.method constructor <init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Frame;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public doFrame(J)V
    .registers 4
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Frame;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-virtual {v0, p1, p2}, Lcom/rrs/dravion/services/DravionRateOverlayService;->onFrame(J)V
    return-void
.end method
