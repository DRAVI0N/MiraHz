.class public Lcom/rrs/dravion/ui/DravionAnimScale$Run;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private ctx:Landroid/content/Context;
.field private act:Landroid/app/Activity;
.field private root:Landroid/view/View;
.field private w:I
.field private t:I
.field private a:I
.field private restore:I

.method public constructor <init>(Landroid/content/Context;Landroid/app/Activity;Landroid/view/View;IIII)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->ctx:Landroid/content/Context;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->act:Landroid/app/Activity;
    iput-object p3, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->root:Landroid/view/View;
    iput p4, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->w:I
    iput p5, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->t:I
    iput p6, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->a:I
    iput p7, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->restore:I
    return-void
.end method

# Fix216: ek hi worker thread. Current apply ke baad pending
# (latest queued click) check: same values = duplicate drop
# (koi dusra toast/shell nahi), alag values = loop me apply.
# Pending na ho to takePending216 guard release karta hai.
.method public run()V
    .locals 10
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->ctx:Landroid/content/Context;
    if-eqz v0, :release216
    :loop216
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->ctx:Landroid/content/Context;
    iget v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->w:I
    iget v2, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->t:I
    iget v3, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->a:I
    iget v4, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->restore:I
    invoke-static {v0, v1, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionAnimScale;->doApply(Landroid/content/Context;IIII)I
    move-result v5
    iget-object v6, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->act:Landroid/app/Activity;
    if-eqz v6, :next216
    :try_toast216
    if-eqz v5, :ok216
    const/4 v7, 0x4
    if-ne v5, v7, :not_already216
    const-string v7, "Animation scale already applied"
    goto :toast216
    :not_already216
    const/4 v7, 0x1
    if-ne v5, v7, :fail216
    const-string v7, "Wireless/Shizuku permission needed"
    goto :toast216
    :fail216
    const-string v7, "Animation scale failed - see Diagnostics"
    goto :toast216
    :ok216
    const-string v7, "Animation scale applied"
    :toast216
    iget-object v8, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->root:Landroid/view/View;
    new-instance v9, Lcom/rrs/dravion/ui/DravionAnimScale$L;
    const/16 v5, 0x63
    invoke-direct {v9, v6, v8, v5}, Lcom/rrs/dravion/ui/DravionAnimScale$L;-><init>(Landroid/app/Activity;Landroid/view/View;I)V
    iput-object v7, v9, Lcom/rrs/dravion/ui/DravionAnimScale$L;->msg:Ljava/lang/String;
    invoke-virtual {v6, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_toast216_end
    .catchall {:try_toast216 .. :try_toast216_end} :catch_toast216
    goto :next216
    :catch_toast216
    move-exception v5
    :next216
    const/4 v9, 0x4
    new-array v9, v9, [I
    invoke-static {v9}, Lcom/rrs/dravion/ui/DravionAnimScale;->takePending216([I)Z
    move-result v8
    if-eqz v8, :done216
    const/4 v8, 0x0
    aget v1, v9, v8
    const/4 v8, 0x1
    aget v2, v9, v8
    const/4 v8, 0x2
    aget v3, v9, v8
    const/4 v8, 0x3
    aget v4, v9, v8
    iget v6, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->w:I
    if-ne v1, v6, :apply_pending216
    iget v6, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->t:I
    if-ne v2, v6, :apply_pending216
    iget v6, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->a:I
    if-ne v3, v6, :apply_pending216
    iget v6, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->restore:I
    if-eq v4, v6, :next216
    :apply_pending216
    sget-object v6, Lcom/rrs/dravion/ui/DravionAnimScale;->nextAct216:Landroid/app/Activity;
    iput-object v6, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->act:Landroid/app/Activity;
    sget-object v6, Lcom/rrs/dravion/ui/DravionAnimScale;->nextRoot216:Landroid/view/View;
    iput-object v6, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->root:Landroid/view/View;
    iput v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->w:I
    iput v2, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->t:I
    iput v3, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->a:I
    iput v4, p0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;->restore:I
    goto :loop216
    :release216
    const/4 v0, 0x0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->takePending216([I)Z
    :done216
    return-void
.end method
