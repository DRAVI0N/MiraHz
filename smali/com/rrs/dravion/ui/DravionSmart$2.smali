.class public Lcom/rrs/dravion/ui/DravionSmart$2;
.super Ljava/lang/Object;
.source "DravionSmart"
.implements Landroid/view/View$OnClickListener;
.field private final activity:Landroid/app/Activity;
.field private final mode:I
.method public constructor <init>(Landroid/app/Activity;I)V
    .registers 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSmart$2;->activity:Landroid/app/Activity;
    iput p2, p0, Lcom/rrs/dravion/ui/DravionSmart$2;->mode:I
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .registers 5
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSmart$2;->activity:Landroid/app/Activity;
    if-eqz v0, :done
    iget v1, p0, Lcom/rrs/dravion/ui/DravionSmart$2;->mode:I
    if-nez v1, :check_apply
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->touchEnabled(Landroid/content/Context;)Z
    move-result v1
    const/4 v2, 0x1
    xor-int/2addr v1, v2
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionSmart;->setTouch(Landroid/content/Context;Z)V
    const-string p1, "Touch adaptive"
    invoke-static {v0, p1, v1}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    goto :refresh
    :check_apply
    const/4 v2, 0x3
    if-ne v1, v2, :check_apply2
    const-string v1, "Your LTPO display already does this"
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    goto :done
    :check_apply2
    const/4 v2, 0x1
    if-ne v1, v2, :dismiss
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->applySuggestion(Landroid/content/Context;)V
    goto :refresh
    :dismiss
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->dismissSuggestion(Landroid/content/Context;)V
    const-string p1, "Suggestion dismissed"
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :refresh
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->bindSettings(Landroid/app/Activity;)V
    :done
    return-void
.end method
