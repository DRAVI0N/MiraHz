.class public final Lcom/rrs/dravion/shizuku/ShizukuCheckClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "ShizukuCheckClick.java"

.field private final status:Landroid/widget/TextView;

.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/shizuku/ShizukuCheckClick;->status:Landroid/widget/TextView;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6
    iget-object v5, p0, Lcom/rrs/dravion/shizuku/ShizukuCheckClick;->status:Landroid/widget/TextView;
    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v4
    :try_start_0
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->isBinderReady()Z
    move-result v0
    if-nez v0, :binder_ready

    const-string v1, "dr_shizuku_not_connected_yet"
    const-string v2, "Shizuku Binder is not connected yet. Keep this screen open and make sure Shizuku is started; Dravion will update when the Binder arrives."
    invoke-static {v4, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void

  :binder_ready
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->hasPermission()Z
    move-result v0
    if-eqz v0, :request

    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->getShizukuUid()I
    move-result v1
    const-string v2, "dr_shizuku_connected_uid"
    const-string v3, "Shizuku connected and Dravion is authorized. Shizuku UID: "
    invoke-static {v4, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void

  :request
    sget v0, Lcom/rrs/dravion/shizuku/ShizukuAccess;->REQUEST_CODE:I
    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->requestPermission(I)V
    const-string v1, "dr_shizuku_request_sent"
    const-string v2, "Shizuku permission request sent. Approve Dravion in Shizuku, then tap Grant again."
    invoke-static {v4, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_all
    return-void

  :catch_all
    move-exception v0
    const-string v1, "dr_shizuku_check_failed_safe"
    const-string v2, "Shizuku check failed safely: "
    invoke-static {v4, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, ". "
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :no_message
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :no_message
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method
