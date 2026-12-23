.class public Lp3/c$s;
.super Lp3/c$d;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lp3/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "s"
.end annotation


# static fields
.field public static T:I


# instance fields
.field public final L:Landroid/os/HandlerThread;

.field public final M:Z

.field public final N:Ljava/lang/Object;

.field public volatile O:Z

.field public final P:Ljava/lang/Object;

.field public volatile Q:Z

.field public volatile R:Z

.field public volatile S:Z


# direct methods
.method public constructor <init>(Lp3/c$a;Lp3/c$n;Z)V
    .locals 5

    .line 1
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "Shell.Threaded#"

    invoke-static {v1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2
    const-class v2, Lp3/c$s;

    monitor-enter v2

    :try_start_0
    sget v3, Lp3/c$s;->T:I

    add-int/lit8 v4, v3, 0x1

    sput v4, Lp3/c$s;->T:I

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 4
    iput-object v1, p1, Lp3/c$a;->a:Landroid/os/Handler;

    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p1, Lp3/c$a;->e:Z

    .line 6
    iput-boolean v0, p1, Lp3/c$a;->d:Z

    .line 7
    invoke-direct {p0, p1, p2}, Lp3/c$d;-><init>(Lp3/c$a;Lp3/c$n;)V

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp3/c$s;->N:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lp3/c$s;->O:Z

    new-instance p2, Ljava/lang/Object;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lp3/c$s;->P:Ljava/lang/Object;

    iput-boolean p1, p0, Lp3/c$s;->Q:Z

    iput-boolean v0, p0, Lp3/c$s;->R:Z

    iput-boolean p1, p0, Lp3/c$s;->S:Z

    iget-object p1, p0, Lp3/c$d;->d:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    check-cast p1, Landroid/os/HandlerThread;

    iput-object p1, p0, Lp3/c$s;->L:Landroid/os/HandlerThread;

    iput-boolean p3, p0, Lp3/c$s;->M:Z

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Lp3/c$s;->r()V

    :cond_0
    return-void

    :catchall_0
    move-exception p0

    .line 8
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public close()V
    .locals 2

    invoke-virtual {p0}, Lp3/c$s;->r()V

    iget-boolean v0, p0, Lp3/c$s;->M:Z

    if-eqz v0, :cond_1

    .line 1
    iget-boolean v0, p0, Lp3/c$d;->v:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lp3/c$s;->d(Z)V

    goto :goto_0

    :cond_0
    iput-boolean v1, p0, Lp3/c$d;->z:Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Lp3/c$s;->p(Z)V

    :goto_0
    return-void
.end method

.method public d(Z)V
    .locals 3

    invoke-virtual {p0}, Lp3/c$s;->r()V

    iget-boolean v0, p0, Lp3/c$s;->M:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lp3/c$s;->P:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-boolean v2, p0, Lp3/c$s;->Q:Z

    xor-int/2addr v2, v1

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_0

    sget-object p1, Lp3/c$o;->a:Ljava/util/Map;

    .line 1
    const-class p1, Lp3/c$o;

    monitor-enter p1

    .line 2
    :try_start_1
    iput-boolean v0, p0, Lp3/c$s;->R:Z

    const/4 v2, 0x0

    .line 3
    invoke-static {v2, v0}, Lp3/c$o;->b(Lp3/c$s;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit p1

    throw p0

    .line 4
    :cond_0
    :goto_0
    iget-boolean p1, p0, Lp3/c$s;->S:Z

    if-eqz p1, :cond_5

    invoke-super {p0, v1}, Lp3/c$d;->d(Z)V

    goto :goto_2

    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_1
    iget-object v2, p0, Lp3/c$s;->P:Ljava/lang/Object;

    monitor-enter v2

    :try_start_3
    iget-boolean p1, p0, Lp3/c$s;->Q:Z

    if-nez p1, :cond_2

    iput-boolean v1, p0, Lp3/c$s;->Q:Z

    goto :goto_1

    :cond_2
    move v1, v0

    :goto_1
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v1, :cond_3

    invoke-static {p0}, Lp3/c$o;->a(Lp3/c$s;)V

    :cond_3
    invoke-super {p0, v0}, Lp3/c$d;->d(Z)V

    goto :goto_2

    :catchall_2
    move-exception p0

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0

    :cond_4
    invoke-super {p0, p1}, Lp3/c$d;->d(Z)V

    :cond_5
    :goto_2
    return-void
.end method

.method public finalize()V
    .locals 1

    iget-boolean v0, p0, Lp3/c$s;->M:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lp3/c$d;->w:Z

    :cond_0
    invoke-super {p0}, Lp3/c$d;->finalize()V

    return-void
.end method

.method public i()V
    .locals 4

    iget-boolean v0, p0, Lp3/c$d;->A:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lp3/c$s;->M:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iget-object v2, p0, Lp3/c$s;->P:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-boolean v3, p0, Lp3/c$s;->Q:Z

    if-nez v3, :cond_1

    iput-boolean v1, p0, Lp3/c$s;->Q:Z

    move v0, v1

    :cond_1
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lp3/c$s;->r()V

    invoke-static {p0}, Lp3/c$o;->a(Lp3/c$s;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_2
    :goto_0
    iget-object v0, p0, Lp3/c$s;->N:Ljava/lang/Object;

    if-nez v0, :cond_3

    return-void

    :cond_3
    monitor-enter v0

    :try_start_2
    iget-boolean v2, p0, Lp3/c$s;->O:Z

    if-eqz v2, :cond_4

    monitor-exit v0

    return-void

    :cond_4
    iput-boolean v1, p0, Lp3/c$s;->O:Z

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    iget-object v0, p0, Lp3/c$s;->L:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lp3/c$s;->q()V

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lp3/c$d;->d:Landroid/os/Handler;

    new-instance v1, Lp3/c$s$a;

    invoke-direct {v1, p0}, Lp3/c$s$a;-><init>(Lp3/c$s;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public final p(Z)V
    .locals 3

    invoke-virtual {p0}, Lp3/c$s;->r()V

    iget-boolean v0, p0, Lp3/c$s;->M:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lp3/c$s;->P:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v2, p0, Lp3/c$s;->Q:Z

    if-nez v2, :cond_0

    iput-boolean v1, p0, Lp3/c$s;->Q:Z

    invoke-static {p0}, Lp3/c$o;->a(Lp3/c$s;)V

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    iput-boolean v1, p0, Lp3/c$s;->S:Z

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 1
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lp3/c$d;->v:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0, v1}, Lp3/c$s;->d(Z)V

    goto :goto_1

    :cond_2
    iput-boolean v1, p0, Lp3/c$d;->z:Z

    :goto_1
    return-void
.end method

.method public final q()V
    .locals 4

    sget-object v0, Lp3/c$c;->a:Ljava/util/ArrayList;

    .line 1
    const-class v0, Lp3/c$c;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lp3/c$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final r()V
    .locals 5

    iget-object v0, p0, Lp3/c$s;->N:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lp3/c$s;->O:Z

    if-nez v1, :cond_1

    sget-object v1, Lp3/c$c;->a:Ljava/util/ArrayList;

    .line 1
    const-class v1, Lp3/c$c;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v2, Lp3/c$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :try_start_2
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    .line 2
    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method
