.class public Lcom/rrs/dravion/ui/DravionSmart$1;
.super Ljava/lang/Object;
.source "DravionSmart"
.implements Landroid/view/View$OnClickListener;
.field private final activity:Landroid/app/Activity;
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSmart$1;->activity:Landroid/app/Activity;
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .registers 3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSmart$1;->activity:Landroid/app/Activity;
    if-eqz v0, :done
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->toggleService(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionSmart;->refreshServiceButton(Landroid/app/Activity;Z)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->refreshInline(Landroid/app/Activity;)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v1
    const-string p1, "Service"
    invoke-static {v0, p1, v1}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    :done
    return-void
.end method
