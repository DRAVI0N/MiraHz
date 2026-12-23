.class Lcom/rrs/dravion/ui/DravionSettingsUi$18;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Ljava/lang/Runnable;
.field final synthetic val$a:Landroid/app/Activity;
.field final synthetic val$sw:Landroid/widget/Switch;
.field final synthetic val$value:I
.method constructor <init>(Landroid/app/Activity;Landroid/widget/Switch;I)V
    .registers 4
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$a:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$sw:Landroid/widget/Switch;
    iput p3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$value:I
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public run()V
    .registers 8
    # AOSP Developer Options mechanism: SurfaceFlinger transact 1034,
    # 1=on, 0=off, 2=query. Shell form documented in AOSP commits:
    # service call SurfaceFlinger 1034 i32 <value>
    iget v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$value:I
    const/4 v1, 0x2
    if-ne v0, v1, :write
    const-string v0, "service call SurfaceFlinger 1034 i32 2"
    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->captureShizukuOnly(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$a:Landroid/app/Activity;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$sw:Landroid/widget/Switch;
    iget v3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$value:I
    const/4 v4, 0x0
    invoke-static {v1, v2, v3, v4, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->handleShowRateResult(Landroid/app/Activity;Landroid/widget/Switch;ILjava/lang/String;Ljava/lang/String;)V
    return-void
    :write
    if-eqz v0, :off
    const-string v0, "service call SurfaceFlinger 1034 i32 1"
    goto :exec
    :off
    const-string v0, "service call SurfaceFlinger 1034 i32 0"
    :exec
    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->captureShizukuOnly(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "service call SurfaceFlinger 1034 i32 2"
    invoke-static {v1}, Lcom/rrs/dravion/shizuku/ShizukuShell;->captureShizukuOnly(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$a:Landroid/app/Activity;
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$sw:Landroid/widget/Switch;
    iget v4, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$value:I
    invoke-static {v2, v3, v4, v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->handleShowRateResult(Landroid/app/Activity;Landroid/widget/Switch;ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method
