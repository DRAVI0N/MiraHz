.class public Lcom/rrs/dravion/ui/DravionPillToast$Run;
.super Ljava/lang/Object;
.source "DravionPillToast.java"
.implements Ljava/lang/Runnable;

.field private ctx:Landroid/content/Context;
.field private msg:Ljava/lang/String;
.field private dur:I

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionPillToast$Run;->ctx:Landroid/content/Context;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionPillToast$Run;->msg:Ljava/lang/String;
    iput p3, p0, Lcom/rrs/dravion/ui/DravionPillToast$Run;->dur:I
    return-void
.end method

.method public run()V
    .locals 3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPillToast$Run;->ctx:Landroid/content/Context;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPillToast$Run;->msg:Ljava/lang/String;
    iget v2, p0, Lcom/rrs/dravion/ui/DravionPillToast$Run;->dur:I
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    return-void
.end method
