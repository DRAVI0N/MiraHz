.class Lcom/rrs/dravion/ui/DravionMainUi$5;
.super Ljava/lang/Object;
.source "DravionMainUi.java"
.implements Landroid/view/View$OnClickListener;
.field final synthetic this$0:Lcom/rrs/dravion/ui/DravionMainUi;
.field final synthetic val$mode:I
.method constructor <init>(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    .registers 3
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$5;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;
    iput p2, p0, Lcom/rrs/dravion/ui/DravionMainUi$5;->val$mode:I
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .registers 3
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$5;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;
    iget v0, p0, Lcom/rrs/dravion/ui/DravionMainUi$5;->val$mode:I
    if-eqz v0, :toggle
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMainUi;->access$1100(Lcom/rrs/dravion/ui/DravionMainUi;)V
    return-void
    :toggle
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMainUi;->access$1000(Lcom/rrs/dravion/ui/DravionMainUi;)V
    return-void
.end method
