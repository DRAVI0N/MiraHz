.class Lcom/rrs/dravion/ui/DravionSettingsUi$19;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Ljava/lang/Runnable;
.field final synthetic val$a:Landroid/app/Activity;
.field final synthetic val$sw:Landroid/widget/Switch;
.field final synthetic val$checked:Z
.field final synthetic val$message:Ljava/lang/String;
.field final synthetic val$persist:Z
.method constructor <init>(Landroid/app/Activity;Landroid/widget/Switch;ZLjava/lang/String;Z)V
    .registers 6
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$a:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$sw:Landroid/widget/Switch;
    iput-boolean p3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$checked:Z
    iput-object p4, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$message:Ljava/lang/String;
    iput-boolean p5, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$persist:Z
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public run()V
    .registers 7
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$a:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$sw:Landroid/widget/Switch;
    iget-boolean v2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$checked:Z
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$message:Ljava/lang/String;
    iget-boolean v4, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;->val$persist:Z
    invoke-static {v0, v1, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->applyShowRateUi(Landroid/app/Activity;Landroid/widget/Switch;ZLjava/lang/String;Z)V
    return-void
.end method
