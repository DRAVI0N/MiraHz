.class Lcom/rrs/dravion/ui/DravionSettingsUi$24;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.field final synthetic val$a:Landroid/app/Activity;
.field final synthetic val$root:Landroid/view/View;
.field final synthetic val$kind:I
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;I)V
    .registers 4
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$24;->val$a:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$24;->val$root:Landroid/view/View;
    iput p3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$24;->val$kind:I
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 7
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$24;->val$a:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$24;->val$root:Landroid/view/View;
    iget v2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$24;->val$kind:I
    invoke-static {v0, v1, v2, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->onOverlayToggle(Landroid/app/Activity;Landroid/view/View;IZ)V
    return-void
.end method
