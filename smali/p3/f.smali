.class public Lp3/f;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lp3/i$b;


# instance fields
.field public final synthetic a:Lp3/c$d;


# direct methods
.method public constructor <init>(Lp3/c$d;)V
    .locals 0

    iput-object p1, p0, Lp3/f;->a:Lp3/c$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 11

    iget-object v0, p0, Lp3/f;->a:Lp3/c$d;

    .line 1
    iget-boolean v1, v0, Lp3/c$d;->f:Z

    if-nez v1, :cond_0

    .line 2
    invoke-virtual {v0}, Lp3/c$d;->g()Z

    move-result v0

    if-nez v0, :cond_8

    :cond_0
    iget-object v0, p0, Lp3/f;->a:Lp3/c$d;

    .line 3
    iget-object v0, v0, Lp3/c$d;->n:Lp3/i;

    if-eqz v0, :cond_1

    .line 4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lp3/f;->a:Lp3/c$d;

    .line 5
    iget-object v2, v1, Lp3/c$d;->m:Lp3/i;

    if-ne v0, v2, :cond_1

    .line 6
    iget-object v0, v1, Lp3/c$d;->n:Lp3/i;

    .line 7
    invoke-virtual {v0}, Lp3/i;->a()V

    :cond_1
    iget-object v0, p0, Lp3/f;->a:Lp3/c$d;

    .line 8
    iget-object v0, v0, Lp3/c$d;->m:Lp3/i;

    if-eqz v0, :cond_2

    .line 9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lp3/f;->a:Lp3/c$d;

    .line 10
    iget-object v2, v1, Lp3/c$d;->n:Lp3/i;

    if-ne v0, v2, :cond_2

    .line 11
    iget-object v0, v1, Lp3/c$d;->m:Lp3/i;

    .line 12
    invoke-virtual {v0}, Lp3/i;->a()V

    :cond_2
    iget-object v0, p0, Lp3/f;->a:Lp3/c$d;

    .line 13
    iget-object v0, v0, Lp3/c$d;->o:Ljava/lang/Object;

    .line 14
    monitor-enter v0

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    iget-object v2, p0, Lp3/f;->a:Lp3/c$d;

    .line 15
    iget-object v3, v2, Lp3/c$d;->m:Lp3/i;

    const/4 v4, 0x1

    if-ne v1, v3, :cond_3

    .line 16
    iput-boolean v4, v2, Lp3/c$d;->p:Z

    .line 17
    :cond_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    iget-object v2, p0, Lp3/f;->a:Lp3/c$d;

    .line 18
    iget-object v3, v2, Lp3/c$d;->n:Lp3/i;

    if-ne v1, v3, :cond_4

    .line 19
    iput-boolean v4, v2, Lp3/c$d;->q:Z

    .line 20
    :cond_4
    iget-boolean v1, v2, Lp3/c$d;->p:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    .line 21
    iget-boolean v1, v2, Lp3/c$d;->q:Z

    if-eqz v1, :cond_5

    move v1, v4

    goto :goto_0

    :cond_5
    move v1, v3

    .line 22
    :goto_0
    iget-object v2, v2, Lp3/c$d;->I:Lp3/c$b;

    if-eqz v2, :cond_6

    .line 23
    iget-object v2, v2, Lp3/c$b;->h:Lp3/b;

    if-eqz v2, :cond_6

    .line 24
    invoke-virtual {v2}, Lp3/b;->c()V

    :cond_6
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_8

    iget-object v0, p0, Lp3/f;->a:Lp3/c$d;

    .line 25
    invoke-virtual {v0}, Lp3/c$d;->n()Z

    .line 26
    iget-object v0, p0, Lp3/f;->a:Lp3/c$d;

    monitor-enter v0

    :try_start_1
    iget-object v1, p0, Lp3/f;->a:Lp3/c$d;

    .line 27
    iget-object v1, v1, Lp3/c$d;->I:Lp3/c$b;

    if-eqz v1, :cond_7

    .line 28
    iget-object v5, p0, Lp3/f;->a:Lp3/c$d;

    .line 29
    iget-object v6, v5, Lp3/c$d;->I:Lp3/c$b;

    const/4 v7, -0x2

    .line 30
    iget-object v1, p0, Lp3/f;->a:Lp3/c$d;

    .line 31
    iget-object v8, v1, Lp3/c$d;->J:Ljava/util/List;

    .line 32
    iget-object v1, p0, Lp3/f;->a:Lp3/c$d;

    .line 33
    iget-object v9, v1, Lp3/c$d;->K:Ljava/util/List;

    const/4 v10, 0x0

    .line 34
    invoke-virtual/range {v5 .. v10}, Lp3/c$d;->j(Lp3/c$b;ILjava/util/List;Ljava/util/List;Ljava/io/InputStream;)Z

    .line 35
    iget-object v1, p0, Lp3/f;->a:Lp3/c$d;

    const/4 v2, 0x0

    .line 36
    iput-object v2, v1, Lp3/c$d;->I:Lp3/c$b;

    .line 37
    :cond_7
    iget-object v1, p0, Lp3/f;->a:Lp3/c$d;

    iput-boolean v4, v1, Lp3/c$d;->w:Z

    iget-object v1, p0, Lp3/f;->a:Lp3/c$d;

    .line 38
    iput-boolean v3, v1, Lp3/c$d;->u:Z

    .line 39
    iget-object p0, p0, Lp3/f;->a:Lp3/c$d;

    .line 40
    invoke-virtual {p0, v4}, Lp3/c$d;->l(Z)V

    .line 41
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_8
    :goto_1
    return-void

    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method
