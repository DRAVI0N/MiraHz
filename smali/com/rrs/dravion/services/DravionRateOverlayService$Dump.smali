.class Lcom/rrs/dravion/services/DravionRateOverlayService$Dump;
.super Ljava/lang/Object;
.source "DravionRateOverlayService.java"
.implements Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;

.method constructor <init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Dump;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
    .registers 4
    # Worker thread (ShizukuShell executor). Read-only dumpsys probe,
    # Shizuku-authorized only, never su. Result parsed in service.
    const-string v0, "dumpsys display | grep -iE 'mActiveRenderFrameRate|activeRenderFrameRate|mRenderFrameRate|mCurrentRefreshRate|currentRefreshRate|renderFrameRate|mRefreshRate' | head -8"
    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->captureShizukuOnly(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService$Dump;->this$0:Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-virtual {v1, v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->dumpResult(Ljava/lang/String;)V
    return-void
.end method
