.class public final Lcom/rrs/dravion/ui/DravionPullRefresh$Done;
.super Ljava/lang/Object;
.source "DravionPullRefresh.java"
.implements Ljava/lang/Runnable;

.field private final pull:Lcom/rrs/dravion/ui/DravionPullRefresh;

.method public constructor <init>(Lcom/rrs/dravion/ui/DravionPullRefresh;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh$Done;->pull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    return-void
.end method

.method public run()V
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh$Done;->pull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->reloadNow()V
    return-void
.end method
