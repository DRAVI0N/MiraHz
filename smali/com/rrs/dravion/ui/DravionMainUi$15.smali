.class Lcom/rrs/dravion/ui/DravionMainUi$15;
.super Ljava/lang/Object;
.source "DravionMainUi.java"
.implements Landroid/content/DialogInterface$OnClickListener;
.field final synthetic this$0:Lcom/rrs/dravion/ui/DravionMainUi;
.method constructor <init>(Lcom/rrs/dravion/ui/DravionMainUi;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$15;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3
    if-ltz p2, :done
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$15;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;
    invoke-static {p1, p2}, Lcom/rrs/dravion/ui/DravionMainUi;->access$1200(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    :done
    return-void
.end method
