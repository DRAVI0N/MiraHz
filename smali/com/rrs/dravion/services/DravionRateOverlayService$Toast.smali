.class Lcom/rrs/dravion/services/DravionRateOverlayService$Toast;
.super Ljava/lang/Object;
.source "DravionRateOverlayService.java"
.implements Ljava/lang/Runnable;
.field final synthetic this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
.field final synthetic val$msg:Ljava/lang/String;
.method constructor <init>(Lcom/rrs/dravion/services/DravionRateOverlayService;Ljava/lang/String;)V
    .registers 3
    iput-object p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Toast;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    iput-object p2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Toast;->val$msg:Ljava/lang/String;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public run()V
    .registers 3
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Toast;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Toast;->val$msg:Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
