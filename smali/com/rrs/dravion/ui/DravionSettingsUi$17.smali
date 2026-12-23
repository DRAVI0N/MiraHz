.class Lcom/rrs/dravion/ui/DravionSettingsUi$17;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.field final synthetic val$a:Landroid/app/Activity;
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$17;->val$a:Landroid/app/Activity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$17;->val$a:Landroid/app/Activity;
    check-cast p1, Landroid/widget/Switch;
    invoke-static {v0, p1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->requestShowRate(Landroid/app/Activity;Landroid/widget/Switch;I)V
    return-void
.end method
