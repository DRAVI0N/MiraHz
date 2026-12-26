.class Lcom/rrs/dravion/ui/DravionSettingsUi$20;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.field final synthetic val$a:Landroid/app/Activity;
.field final synthetic val$root:Landroid/view/View;
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$20;->val$a:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$20;->val$root:Landroid/view/View;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 6
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$20;->val$a:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$20;->val$root:Landroid/view/View;
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->onOverlaySlider(Landroid/app/Activity;Landroid/view/View;)V
    return-void
.end method
.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2
    return-void
.end method
.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$20;->val$a:Landroid/app/Activity;
    const-string p1, "Overlay setting applied"
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
