.class Lcom/rrs/dravion/ui/DravionSettingsUi$22;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Landroid/view/View$OnClickListener;

.field final synthetic val$a:Landroid/app/Activity;

.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$22;->val$a:Landroid/app/Activity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$22;->val$a:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->chooseOverlayEngine(Landroid/app/Activity;)V
    return-void
.end method
