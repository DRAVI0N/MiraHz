.class Lcom/rrs/dravion/services/DravionRateOverlayService$Drag;
.super Ljava/lang/Object;
.source "DravionRateOverlayService.java"
.implements Landroid/view/View$OnTouchListener;

.field final synthetic this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;

.method constructor <init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Drag;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Drag;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-virtual {v0, p1, p2}, Lcom/rrs/dravion/services/DravionRateOverlayService;->onDrag(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method
