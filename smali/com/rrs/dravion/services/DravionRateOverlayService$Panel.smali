.class Lcom/rrs/dravion/services/DravionRateOverlayService$Panel;
.super Ljava/lang/Object;
.source "DravionRateOverlayService.java"
.implements Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;

.method constructor <init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Panel;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
    .registers 4
    # Fix116 Panel mode worker: Shizuku-only, never su, no SF 1034.
    # First line of --latency output is the refresh period in ns.
    const-string v0, "dumpsys SurfaceFlinger --latency | head -5"
    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->captureShizukuOnly(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Panel;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-virtual {v1, v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelResult(Ljava/lang/String;)V
    return-void
.end method
