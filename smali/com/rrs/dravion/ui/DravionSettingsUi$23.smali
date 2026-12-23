.class Lcom/rrs/dravion/ui/DravionSettingsUi$23;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$a:Landroid/app/Activity;

.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$23;->val$a:Landroid/app/Activity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$23;->val$a:Landroid/app/Activity;
    invoke-static {v0, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setOverlayEngine(Landroid/app/Activity;I)V
    return-void
.end method
