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
    # Fix116: no SF 1034. Report failure capture so existing flow
    # uses own overlay (Panel/Live/Auto engine) for on/query, and
    # off simply stops it.
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$a:Landroid/app/Activity;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$sw:Landroid/widget/Switch;
    iget v3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;->val$value:I
    const-string v4, "1\n\nown overlay engine"
    invoke-static {v1, v2, v3, v4, v4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->handleShowRateResult(Landroid/app/Activity;Landroid/widget/Switch;ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method
