.class final Lcom/rrs/dravion/ui/DravionDiag221$Expand221;
.super Ljava/lang/Object;
.source "DravionDiag221.java"
.implements Landroid/view/View$OnClickListener;
.field private final key:Ljava/lang/String;
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionDiag221$Expand221;->key:Ljava/lang/String;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .locals 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionDiag221$Expand221;->key:Ljava/lang/String;
    sget-object v1, Lcom/rrs/dravion/ui/DravionDiag221;->expanded221:Ljava/lang/String;
    if-eqz v1, :expand
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :expand
    const/4 v0, 0x0
    sput-object v0, Lcom/rrs/dravion/ui/DravionDiag221;->expanded221:Ljava/lang/String;
    goto :render
    :expand
    sput-object v0, Lcom/rrs/dravion/ui/DravionDiag221;->expanded221:Ljava/lang/String;
    :render
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$200()V
    return-void
.end method
