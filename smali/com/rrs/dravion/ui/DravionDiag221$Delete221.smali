.class final Lcom/rrs/dravion/ui/DravionDiag221$Delete221;
.super Ljava/lang/Object;
.source "DravionDiag221.java"
.implements Landroid/content/DialogInterface$OnClickListener;
.field private final ctx:Landroid/app/Activity;
.field private final listener:Landroid/view/View$OnClickListener;
.method constructor <init>(Landroid/app/Activity;Landroid/view/View$OnClickListener;)V
    .locals 0
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionDiag221$Delete221;->ctx:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionDiag221$Delete221;->listener:Landroid/view/View$OnClickListener;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionDiag221$Delete221;->listener:Landroid/view/View$OnClickListener;
    if-eqz v0, :done
    new-instance v1, Landroid/view/View;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionDiag221$Delete221;->ctx:Landroid/app/Activity;
    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const/16 v2, 0x16
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    invoke-interface {v0, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V
    :done
    return-void
.end method
