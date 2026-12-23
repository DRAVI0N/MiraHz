.class public final Lcom/rrs/dravion/shizuku/ShizukuStatusListener;
.super Ljava/lang/Object;
.implements Lrikka/shizuku/Shizuku$OnBinderReceivedListener;
.implements Lrikka/shizuku/Shizuku$OnBinderDeadListener;
.implements Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;
.source "ShizukuStatusListener.java"

.field private final status:Landroid/widget/TextView;
.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->activity:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->status:Landroid/widget/TextView;
    return-void
.end method

.method public onBinderReceived()V
    .locals 4
    :try_start_0
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->activity:Landroid/app/Activity;
    const-string v1, "dr_shizuku_checking"
    const-string v2, "Shizuku Binder connected. Checking Dravion authorization..."
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->status:Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->hasPermission()Z
    move-result v1
    if-eqz v1, :not_granted
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->getShizukuUid()I
    move-result v1
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->activity:Landroid/app/Activity;
    const-string v2, "dr_shizuku_connected_uid"
    const-string v3, "Shizuku connected and Dravion is authorized. Shizuku UID: "
    invoke-static {v0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->status:Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    # Binder connection is status-only. Continue is the only route to main.
    goto :done
  :not_granted
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->activity:Landroid/app/Activity;
    const-string v1, "dr_shizuku_not_authorized"
    const-string v2, "Shizuku connected, but Dravion is not authorized. Tap Check Shizuku to request permission."
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->status:Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
  :catch_0
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->activity:Landroid/app/Activity;
    const-string v1, "dr_shizuku_check_failed"
    const-string v2, "Shizuku status check failed. Restart Shizuku and tap Check Shizuku."
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->status:Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onBinderDead()V
    .locals 3
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->activity:Landroid/app/Activity;
    const-string v1, "dr_shizuku_disconnected"
    const-string v2, "Shizuku Binder disconnected. Restart Shizuku and check again."
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->status:Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onRequestPermissionResult(II)V
    .locals 4
    sget v0, Lcom/rrs/dravion/shizuku/ShizukuAccess;->REQUEST_CODE:I
    if-ne p1, v0, :done
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->activity:Landroid/app/Activity;
    if-nez p2, :denied
    # Dravion: status only. Continue is the only route to the main screen.
    const-string v2, "dr_shizuku_granted"
    const-string v3, "Shizuku permission granted. Tap Continue to open the main screen."
    invoke-static {v0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :show
  :denied
    const-string v2, "dr_shizuku_denied"
    const-string v3, "Shizuku permission was denied. Approve Dravion in Shizuku Manager."
    invoke-static {v0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  :show
    iget-object v1, p0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->status:Landroid/widget/TextView;
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :done
    return-void
.end method
