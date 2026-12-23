.class Lcom/rrs/dravion/ui/DravionSettingsUi$21;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.field final synthetic val$a:Landroid/app/Activity;
.field final synthetic val$root:Landroid/view/View;
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$21;->val$a:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$21;->val$root:Landroid/view/View;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 6
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$21;->val$a:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$21;->val$root:Landroid/view/View;
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->onOverlayAccent(Landroid/app/Activity;Landroid/view/View;Z)V
    return-void
.end method
