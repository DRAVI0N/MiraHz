.class public final Lcom/rrs/dravion/ui/DravionPullRefresh$Fade;
.super Ljava/lang/Object;
.source "DravionPullRefresh.java"
.implements Ljava/lang/Runnable;

# Fix171: delayed pill fade after the done tick.
.field private final pull:Lcom/rrs/dravion/ui/DravionPullRefresh;

.method public constructor <init>(Lcom/rrs/dravion/ui/DravionPullRefresh;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh$Fade;->pull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    return-void
.end method

.method public run()V
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh$Fade;->pull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->beginFade()V
    return-void
.end method
