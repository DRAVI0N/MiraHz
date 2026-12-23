.class public Lp3/c$d;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lp3/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public volatile A:Z

.field public final B:Ljava/lang/Object;

.field public final C:Ljava/lang/Object;

.field public final D:Ljava/lang/Object;

.field public final E:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public volatile F:I

.field public volatile G:Ljava/lang/String;

.field public volatile H:Ljava/lang/String;

.field public volatile I:Lp3/c$b;

.field public volatile J:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public volatile K:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Landroid/os/Handler;

.field public final e:Ljava/lang/String;

.field public f:Z

.field public final g:Z

.field public final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lp3/c$b;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public j:I

.field public k:Ljava/lang/Process;

.field public l:Ljava/io/DataOutputStream;

.field public m:Lp3/i;

.field public n:Lp3/i;

.field public final o:Ljava/lang/Object;

.field public p:Z

.field public q:Z

.field public r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field public volatile s:Z

.field public volatile t:Z

.field public volatile u:Z

.field public volatile v:Z

.field public volatile w:Z

.field public volatile x:I

.field public volatile y:I

.field public volatile z:Z


# direct methods
.method public constructor <init>(Lp3/c$a;Lp3/c$n;)V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lp3/c$d;->k:Ljava/lang/Process;

    iput-object v0, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    iput-object v0, p0, Lp3/c$d;->m:Lp3/i;

    iput-object v0, p0, Lp3/c$d;->n:Lp3/i;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lp3/c$d;->o:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lp3/c$d;->p:Z

    iput-boolean v1, p0, Lp3/c$d;->q:Z

    iput-object v0, p0, Lp3/c$d;->r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    iput-boolean v1, p0, Lp3/c$d;->s:Z

    iput-boolean v1, p0, Lp3/c$d;->t:Z

    iput-boolean v1, p0, Lp3/c$d;->u:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lp3/c$d;->v:Z

    iput-boolean v2, p0, Lp3/c$d;->w:Z

    iput v1, p0, Lp3/c$d;->x:I

    iput-boolean v1, p0, Lp3/c$d;->z:Z

    iput-boolean v1, p0, Lp3/c$d;->A:Z

    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lp3/c$d;->B:Ljava/lang/Object;

    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lp3/c$d;->C:Ljava/lang/Object;

    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lp3/c$d;->D:Ljava/lang/Object;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lp3/c$d;->E:Ljava/util/List;

    iput v1, p0, Lp3/c$d;->F:I

    iput-object v0, p0, Lp3/c$d;->G:Ljava/lang/String;

    iput-object v0, p0, Lp3/c$d;->H:Ljava/lang/String;

    iput-object v0, p0, Lp3/c$d;->I:Lp3/c$b;

    iput-object v0, p0, Lp3/c$d;->J:Ljava/util/List;

    iput-object v0, p0, Lp3/c$d;->K:Ljava/util/List;

    .line 1
    iget-object v0, p1, Lp3/c$a;->b:Ljava/lang/String;

    .line 2
    iput-object v0, p0, Lp3/c$d;->e:Ljava/lang/String;

    .line 3
    iget-boolean v3, p1, Lp3/c$a;->d:Z

    .line 4
    iput-boolean v3, p0, Lp3/c$d;->f:Z

    .line 5
    iget-boolean v3, p1, Lp3/c$a;->c:Z

    .line 6
    iput-boolean v3, p0, Lp3/c$d;->g:Z

    .line 7
    iget-object v3, p1, Lp3/c$a;->f:Ljava/util/List;

    .line 8
    iput-object v3, p0, Lp3/c$d;->h:Ljava/util/List;

    .line 9
    iget-object v4, p1, Lp3/c$a;->g:Ljava/util/Map;

    .line 10
    iput-object v4, p0, Lp3/c$d;->i:Ljava/util/Map;

    .line 11
    iget v5, p1, Lp3/c$a;->h:I

    .line 12
    iput v5, p0, Lp3/c$d;->j:I

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 13
    iget-object v5, p1, Lp3/c$a;->a:Landroid/os/Handler;

    if-nez v5, :cond_0

    .line 14
    new-instance v5, Landroid/os/Handler;

    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    goto :goto_0

    .line 15
    :cond_0
    iget-object v5, p1, Lp3/c$a;->a:Landroid/os/Handler;

    .line 16
    :goto_0
    iput-object v5, p0, Lp3/c$d;->d:Landroid/os/Handler;

    if-nez p2, :cond_1

    .line 17
    iget-boolean v5, p1, Lp3/c$a;->e:Z

    if-eqz v5, :cond_2

    .line 18
    :cond_1
    iput-boolean v2, p0, Lp3/c$d;->t:Z

    iput-boolean v2, p0, Lp3/c$d;->u:Z

    const/16 v5, 0x3c

    iput v5, p0, Lp3/c$d;->j:I

    new-instance v5, Lp3/c$b;

    sget-object v6, Lp3/c;->a:[Ljava/lang/String;

    new-instance v7, Lp3/c$d$a;

    invoke-direct {v7, p0, p1, p2}, Lp3/c$d$a;-><init>(Lp3/c$d;Lp3/c$a;Lp3/c$n;)V

    invoke-direct {v5, v6, v1, v7}, Lp3/c$b;-><init>(Ljava/lang/Object;ILp3/c$m;)V

    invoke-interface {v3, v1, v5}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 19
    :cond_2
    monitor-enter p0

    :try_start_0
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v3, "[%s%%] START"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {p1, v3, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result p1

    if-nez p1, :cond_3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    goto :goto_2

    :cond_3
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    invoke-static {}, Ljava/lang/System;->getenv()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-virtual {p1, v4}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v3, v1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    iget-object v3, p0, Lp3/c$d;->e:Ljava/lang/String;

    invoke-virtual {p1, v3, v0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    :goto_2
    iput-object p1, p0, Lp3/c$d;->k:Ljava/lang/Process;

    if-eqz p1, :cond_5

    new-instance p1, Lp3/f;

    invoke-direct {p1, p0}, Lp3/f;-><init>(Lp3/c$d;)V

    new-instance v0, Ljava/io/DataOutputStream;

    iget-object v3, p0, Lp3/c$d;->k:Ljava/lang/Process;

    invoke-virtual {v3}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    new-instance v0, Lp3/i;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lp3/c$d;->e:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lp3/c$d;->k:Ljava/lang/Process;

    invoke-virtual {v4}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    new-instance v6, Lp3/g;

    invoke-direct {v6, p0}, Lp3/g;-><init>(Lp3/c$d;)V

    invoke-direct {v0, v3, v4, v6, p1}, Lp3/i;-><init>(Ljava/lang/String;Ljava/io/InputStream;Lp3/i$a;Lp3/i$b;)V

    iput-object v0, p0, Lp3/c$d;->m:Lp3/i;

    new-instance v0, Lp3/i;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lp3/c$d;->e:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "*"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lp3/c$d;->k:Ljava/lang/Process;

    invoke-virtual {v4}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    new-instance v5, Lp3/h;

    invoke-direct {v5, p0}, Lp3/h;-><init>(Lp3/c$d;)V

    invoke-direct {v0, v3, v4, v5, p1}, Lp3/i;-><init>(Ljava/lang/String;Ljava/io/InputStream;Lp3/i$a;Lp3/i$b;)V

    iput-object v0, p0, Lp3/c$d;->n:Lp3/i;

    iget-object p1, p0, Lp3/c$d;->m:Lp3/i;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    iget-object p1, p0, Lp3/c$d;->n:Lp3/i;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    iput-boolean v2, p0, Lp3/c$d;->s:Z

    iput-boolean v1, p0, Lp3/c$d;->w:Z

    .line 20
    invoke-virtual {p0, v2}, Lp3/c$d;->l(Z)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 21
    monitor-exit p0

    goto :goto_3

    :cond_5
    :try_start_2
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1}, Ljava/lang/NullPointerException;-><init>()V

    throw p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_0
    monitor-exit p0

    move v2, v1

    :goto_3
    if-nez v2, :cond_7

    if-eqz p2, :cond_7

    .line 22
    iget-object p1, p0, Lp3/c$d;->d:Landroid/os/Handler;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lp3/c$d;->m()V

    iget-object p1, p0, Lp3/c$d;->d:Landroid/os/Handler;

    new-instance v0, Lp3/c$d$b;

    invoke-direct {v0, p0, p2}, Lp3/c$d$b;-><init>(Lp3/c$d;Lp3/c$n;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    :cond_6
    const/4 p0, -0x3

    invoke-interface {p2, v1, p0}, Lp3/c$n;->b(ZI)V

    :cond_7
    :goto_4
    return-void

    :catchall_0
    move-exception p1

    .line 23
    monitor-exit p0

    throw p1
.end method

.method public static a(Lp3/c$d;Ljava/lang/String;Z)V
    .locals 0

    .line 1
    monitor-enter p0

    if-eqz p2, :cond_1

    :try_start_0
    iget-object p2, p0, Lp3/c$d;->K:Ljava/util/List;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lp3/c$d;->K:Ljava/util/List;

    goto :goto_1

    :cond_0
    iget-boolean p2, p0, Lp3/c$d;->g:Z

    if-eqz p2, :cond_2

    iget-object p2, p0, Lp3/c$d;->J:Ljava/util/List;

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lp3/c$d;->J:Ljava/util/List;

    if-eqz p2, :cond_2

    :goto_0
    iget-object p2, p0, Lp3/c$d;->J:Ljava/util/List;

    :goto_1
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public static b(Lp3/c$d;Ljava/lang/String;Ljava/lang/Object;Z)V
    .locals 2

    .line 1
    monitor-enter p0

    if-eqz p2, :cond_3

    :try_start_0
    iget-object v0, p0, Lp3/c$d;->d:Landroid/os/Handler;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lp3/c$d;->m()V

    iget-object v0, p0, Lp3/c$d;->d:Landroid/os/Handler;

    new-instance v1, Lp3/e;

    invoke-direct {v1, p0, p2, p1, p3}, Lp3/e;-><init>(Lp3/c$d;Ljava/lang/Object;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_0
    instance-of v0, p2, Lp3/i$a;

    if-eqz v0, :cond_1

    check-cast p2, Lp3/i$a;

    invoke-interface {p2, p1}, Lp3/i$a;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    instance-of v0, p2, Lp3/c$i;

    if-eqz v0, :cond_2

    if-nez p3, :cond_2

    check-cast p2, Lp3/c$i;

    invoke-interface {p2, p1}, Lp3/c$i;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    instance-of v0, p2, Lp3/c$h;

    if-eqz v0, :cond_3

    if-eqz p3, :cond_3

    check-cast p2, Lp3/c$h;

    invoke-interface {p2, p1}, Lp3/c$h;->b(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_3
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public static c(Lp3/c$d;)V
    .locals 7

    .line 1
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lp3/c$d;->I:Lp3/c$b;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lp3/c$d;->I:Lp3/c$b;

    .line 2
    iget-object v0, v0, Lp3/c$b;->g:Ljava/lang/String;

    .line 3
    iget-object v1, p0, Lp3/c$d;->G:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lp3/c$d;->I:Lp3/c$b;

    .line 4
    iget-object v0, v0, Lp3/c$b;->g:Ljava/lang/String;

    .line 5
    iget-object v1, p0, Lp3/c$d;->H:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v2, p0, Lp3/c$d;->I:Lp3/c$b;

    iget v3, p0, Lp3/c$d;->F:I

    iget-object v4, p0, Lp3/c$d;->J:Ljava/util/List;

    iget-object v5, p0, Lp3/c$d;->K:Ljava/util/List;

    const/4 v6, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lp3/c$d;->j(Lp3/c$b;ILjava/util/List;Ljava/util/List;Ljava/io/InputStream;)Z

    .line 6
    iget-object v0, p0, Lp3/c$d;->r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    iput-object v1, p0, Lp3/c$d;->r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 7
    :cond_0
    iput-object v1, p0, Lp3/c$d;->I:Lp3/c$b;

    iput-object v1, p0, Lp3/c$d;->J:Ljava/util/List;

    iput-object v1, p0, Lp3/c$d;->K:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lp3/c$d;->v:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lp3/c$d;->u:Z

    .line 8
    invoke-virtual {p0, v0}, Lp3/c$d;->l(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public d(Z)V
    .locals 5

    iget-object p1, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    const/4 v0, 0x0

    if-eqz p1, :cond_d

    iget-object p1, p0, Lp3/c$d;->m:Lp3/i;

    if-eqz p1, :cond_d

    iget-object p1, p0, Lp3/c$d;->n:Lp3/i;

    if-eqz p1, :cond_d

    iget-object p1, p0, Lp3/c$d;->k:Ljava/lang/Process;

    if-eqz p1, :cond_d

    invoke-virtual {p0}, Lp3/c$d;->f()Z

    move-result p1

    monitor-enter p0

    :try_start_0
    iget-boolean v1, p0, Lp3/c$d;->s:Z

    if-nez v1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lp3/c$d;->s:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lp3/c$d;->w:Z

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lp3/c$d;->g()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p0}, Lp3/c$d;->i()V

    return-void

    :cond_1
    if-nez p1, :cond_2

    invoke-virtual {p0}, Lp3/c$d;->o()Z

    :cond_2
    :try_start_1
    iget-object p1, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    const-string v3, "exit\n"

    const-string v4, "UTF-8"

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->write([B)V

    iget-object p1, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Ljava/io/DataOutputStream;->flush()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "EPIPE"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Stream closed"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    throw p1

    :cond_4
    :goto_0
    iget-object p1, p0, Lp3/c$d;->k:Ljava/lang/Process;

    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    :try_start_3
    iget-object p1, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Ljava/io/DataOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2

    :catch_1
    :try_start_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iget-object v3, p0, Lp3/c$d;->m:Lp3/i;

    if-eq p1, v3, :cond_5

    invoke-virtual {v3}, Lp3/i;->a()V

    :cond_5
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iget-object v3, p0, Lp3/c$d;->n:Lp3/i;

    if-eq p1, v3, :cond_6

    invoke-virtual {v3}, Lp3/i;->a()V

    :cond_6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iget-object v3, p0, Lp3/c$d;->m:Lp3/i;

    if-eq p1, v3, :cond_b

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iget-object v3, p0, Lp3/c$d;->n:Lp3/i;

    if-eq p1, v3, :cond_b

    iput-boolean v2, p0, Lp3/c$d;->A:Z

    iget-object p1, p0, Lp3/c$d;->m:Lp3/i;

    .line 1
    iget-boolean v3, p1, Lp3/i;->j:Z

    if-eqz v3, :cond_7

    goto :goto_1

    :cond_7
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    if-ne v3, p1, :cond_8

    goto :goto_1

    :cond_8
    invoke-virtual {p1}, Ljava/lang/Thread;->join()V

    .line 2
    :goto_1
    iget-object p1, p0, Lp3/c$d;->n:Lp3/i;

    .line 3
    iget-boolean v3, p1, Lp3/i;->j:Z

    if-eqz v3, :cond_9

    goto :goto_2

    :cond_9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    if-ne v3, p1, :cond_a

    goto :goto_2

    :cond_a
    invoke-virtual {p1}, Ljava/lang/Thread;->join()V

    .line 4
    :goto_2
    iput-boolean v1, p0, Lp3/c$d;->A:Z

    .line 5
    :cond_b
    iget-object p1, p0, Lp3/c$d;->r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    iput-object v0, p0, Lp3/c$d;->r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 6
    :cond_c
    iget-object p1, p0, Lp3/c$d;->k:Ljava/lang/Process;

    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v0, "[%s%%] END"

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lp3/c$d;->e:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-static {p1, v0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    invoke-virtual {p0}, Lp3/c$d;->i()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1

    :cond_d
    throw v0
.end method

.method public e()V
    .locals 2

    iget-object v0, p0, Lp3/c$d;->C:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lp3/c$d;->x:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lp3/c$d;->x:I

    iget v1, p0, Lp3/c$d;->x:I

    if-nez v1, :cond_0

    iget-object p0, p0, Lp3/c$d;->C:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public declared-synchronized f()Z
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lp3/c$d;->g()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lp3/c$d;->v:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lp3/c$d;->u:Z

    iget-object v0, p0, Lp3/c$d;->B:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v1, p0, Lp3/c$d;->B:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-boolean v0, p0, Lp3/c$d;->t:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lp3/c$d;->u:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lp3/c$d;->u:Z

    iput-boolean v0, p0, Lp3/c$d;->t:Z

    iget-object v0, p0, Lp3/c$d;->D:Ljava/lang/Object;

    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    iget-object v1, p0, Lp3/c$d;->D:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_1
    move-exception v1

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v1

    :cond_0
    :goto_0
    iget-boolean v0, p0, Lp3/c$d;->v:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    monitor-exit p0

    return v0

    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public finalize()V
    .locals 1

    iget-boolean v0, p0, Lp3/c$d;->w:Z

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public g()Z
    .locals 1

    iget-object p0, p0, Lp3/c$d;->k:Ljava/lang/Process;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Process;->exitValue()I
    :try_end_0
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 p0, 0x1

    return p0
.end method

.method public declared-synchronized h()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lp3/c$d;->k:Ljava/lang/Process;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lp3/c$d;->s:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lp3/c$d;->w:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v2, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :catch_0
    :try_start_2
    iget-object v2, p0, Lp3/c$d;->k:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catch_1
    :try_start_3
    iput-boolean v1, p0, Lp3/c$d;->v:Z

    iput-boolean v0, p0, Lp3/c$d;->u:Z

    iget-object v0, p0, Lp3/c$d;->B:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    iget-object v1, p0, Lp3/c$d;->B:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    iget-boolean v0, p0, Lp3/c$d;->t:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lp3/c$d;->u:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lp3/c$d;->u:Z

    iput-boolean v0, p0, Lp3/c$d;->t:Z

    iget-object v0, p0, Lp3/c$d;->D:Ljava/lang/Object;

    monitor-enter v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    iget-object v1, p0, Lp3/c$d;->D:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw v1

    :cond_0
    :goto_0
    invoke-virtual {p0}, Lp3/c$d;->i()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    monitor-exit p0

    return-void

    :catchall_1
    move-exception v1

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    throw v1

    :cond_1
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public i()V
    .locals 0

    const p0, 0x0

    throw p0
.end method

.method public final j(Lp3/c$b;ILjava/util/List;Ljava/util/List;Ljava/io/InputStream;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lp3/c$b;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/InputStream;",
            ")Z"
        }
    .end annotation

    .line 1
    iget-object v0, p1, Lp3/c$b;->c:Lp3/c$k;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 2
    iget-object v2, p1, Lp3/c$b;->d:Lp3/c$j;

    if-nez v2, :cond_0

    .line 3
    iget-object v2, p1, Lp3/c$b;->e:Lp3/c$g;

    if-nez v2, :cond_0

    .line 4
    iget-object v2, p1, Lp3/c$b;->f:Lp3/c$f;

    if-nez v2, :cond_0

    return v1

    .line 5
    :cond_0
    iget-object v2, p0, Lp3/c$d;->d:Landroid/os/Handler;

    if-eqz v2, :cond_2

    .line 6
    iget-object v2, p1, Lp3/c$b;->a:[Ljava/lang/String;

    .line 7
    sget-object v3, Lp3/c;->a:[Ljava/lang/String;

    if-ne v2, v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lp3/c$d;->m()V

    iget-object v0, p0, Lp3/c$d;->d:Landroid/os/Handler;

    new-instance v8, Lp3/c$d$c;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p5

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v7}, Lp3/c$d$c;-><init>(Lp3/c$d;Ljava/io/InputStream;Lp3/c$b;ILjava/util/List;Ljava/util/List;)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    if-nez p5, :cond_9

    if-eqz v0, :cond_4

    .line 8
    iget p5, p1, Lp3/c$b;->b:I

    if-eqz p3, :cond_3

    move-object v2, p3

    goto :goto_1

    .line 9
    :cond_3
    iget-object v2, p0, Lp3/c$d;->E:Ljava/util/List;

    :goto_1
    invoke-interface {v0, p5, p2, v2}, Lp3/c$k;->a(IILjava/util/List;)V

    .line 10
    :cond_4
    iget-object p5, p1, Lp3/c$b;->d:Lp3/c$j;

    if-eqz p5, :cond_7

    .line 11
    iget v0, p1, Lp3/c$b;->b:I

    if-eqz p3, :cond_5

    goto :goto_2

    .line 12
    :cond_5
    iget-object p3, p0, Lp3/c$d;->E:Ljava/util/List;

    :goto_2
    if-eqz p4, :cond_6

    goto :goto_3

    :cond_6
    iget-object p4, p0, Lp3/c$d;->E:Ljava/util/List;

    :goto_3
    invoke-interface {p5, v0, p2, p3, p4}, Lp3/c$j;->d(IILjava/util/List;Ljava/util/List;)V

    .line 13
    :cond_7
    iget-object p0, p1, Lp3/c$b;->e:Lp3/c$g;

    if-eqz p0, :cond_8

    .line 14
    iget p3, p1, Lp3/c$b;->b:I

    .line 15
    invoke-interface {p0, p3, p2}, Lp3/c$l;->c(II)V

    .line 16
    :cond_8
    iget-object p0, p1, Lp3/c$b;->f:Lp3/c$f;

    if-eqz p0, :cond_a

    .line 17
    iget p1, p1, Lp3/c$b;->b:I

    .line 18
    invoke-interface {p0, p1, p2}, Lp3/c$l;->c(II)V

    goto :goto_4

    .line 19
    :cond_9
    iget-object p0, p1, Lp3/c$b;->f:Lp3/c$f;

    if-eqz p0, :cond_a

    .line 20
    invoke-interface {p0, p5}, Lp3/c$e;->a(Ljava/io/InputStream;)V

    :cond_a
    :goto_4
    return v1
.end method

.method public k(Ljava/lang/Object;Ljava/util/List;Ljava/util/List;Z)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)I"
        }
    .end annotation

    if-eqz p4, :cond_1

    if-eqz p2, :cond_0

    invoke-interface {p2}, Ljava/util/List;->clear()V

    :cond_0
    if-eqz p3, :cond_1

    invoke-interface {p3}, Ljava/util/List;->clear()V

    :cond_1
    const/4 p4, 0x1

    new-array v0, p4, [I

    new-instance v1, Lp3/c$d$d;

    invoke-direct {v1, p0, v0, p2, p3}, Lp3/c$d$d;-><init>(Lp3/c$d;[ILjava/util/List;Ljava/util/List;)V

    .line 1
    monitor-enter p0

    :try_start_0
    iget-object p2, p0, Lp3/c$d;->h:Ljava/util/List;

    new-instance p3, Lp3/c$b;

    const/4 v2, 0x0

    invoke-direct {p3, p1, v2, v1}, Lp3/c$b;-><init>(Ljava/lang/Object;ILp3/c$m;)V

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2
    invoke-virtual {p0, p4}, Lp3/c$d;->l(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    monitor-exit p0

    .line 4
    invoke-virtual {p0}, Lp3/c$d;->o()Z

    aget p0, v0, v2

    if-ltz p0, :cond_2

    aget p0, v0, v2

    return p0

    :cond_2
    new-instance p0, Lp3/c$r;

    invoke-direct {p0}, Lp3/c$r;-><init>()V

    throw p0

    :catchall_0
    move-exception p1

    .line 5
    monitor-exit p0

    throw p1
.end method

.method public final l(Z)V
    .locals 13

    invoke-virtual {p0}, Lp3/c$d;->g()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-boolean v3, p0, Lp3/c$d;->w:Z

    if-eqz v3, :cond_1

    :cond_0
    iput-boolean v1, p0, Lp3/c$d;->v:Z

    iput-boolean v2, p0, Lp3/c$d;->u:Z

    :cond_1
    if-eqz v0, :cond_c

    iget-boolean v3, p0, Lp3/c$d;->w:Z

    if-nez v3, :cond_c

    iget-boolean v3, p0, Lp3/c$d;->v:Z

    if-eqz v3, :cond_c

    iget-object v3, p0, Lp3/c$d;->h:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_c

    iget-object v3, p0, Lp3/c$d;->h:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lp3/c$b;

    iget-object v3, p0, Lp3/c$d;->h:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    const/4 v3, 0x0

    iput-object v3, p0, Lp3/c$d;->J:Ljava/util/List;

    iput-object v3, p0, Lp3/c$d;->K:Ljava/util/List;

    iput v2, p0, Lp3/c$d;->F:I

    iput-object v3, p0, Lp3/c$d;->G:Ljava/lang/String;

    iput-object v3, p0, Lp3/c$d;->H:Ljava/lang/String;

    .line 1
    iget-object v3, v5, Lp3/c$b;->a:[Ljava/lang/String;

    .line 2
    array-length v3, v3

    if-lez v3, :cond_b

    iget-object v3, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    if-eqz v3, :cond_f

    iget-object v3, p0, Lp3/c$d;->m:Lp3/i;

    if-eqz v3, :cond_f

    .line 3
    :try_start_0
    iget-object v3, v5, Lp3/c$b;->c:Lp3/c$k;

    if-eqz v3, :cond_2

    .line 4
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v3}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lp3/c$d;->J:Ljava/util/List;

    goto :goto_0

    .line 5
    :cond_2
    iget-object v3, v5, Lp3/c$b;->d:Lp3/c$j;

    if-eqz v3, :cond_3

    .line 6
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v3}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lp3/c$d;->J:Ljava/util/List;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v3}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lp3/c$d;->K:Ljava/util/List;

    :cond_3
    :goto_0
    iput-boolean v2, p0, Lp3/c$d;->v:Z

    iput-object v5, p0, Lp3/c$d;->I:Lp3/c$b;

    .line 7
    iget-object v3, v5, Lp3/c$b;->f:Lp3/c$f;

    if-eqz v3, :cond_7

    .line 8
    iget-object v3, p0, Lp3/c$d;->m:Lp3/i;

    .line 9
    monitor-enter v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-boolean v4, v3, Lp3/i;->i:Z

    if-nez v4, :cond_4

    move v4, v1

    goto :goto_1

    :cond_4
    move v4, v2

    :goto_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v4, :cond_9

    .line 10
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v3

    iget-object v6, p0, Lp3/c$d;->m:Lp3/i;

    invoke-virtual {v6}, Ljava/lang/Thread;->getId()J

    move-result-wide v6

    cmp-long v3, v3, v6

    if-nez v3, :cond_5

    iget-object v3, p0, Lp3/c$d;->m:Lp3/i;

    invoke-virtual {v3}, Lp3/i;->b()V

    goto :goto_3

    :cond_5
    iget-object v3, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    const-string v4, "echo inputstream\n"

    const-string v6, "UTF-8"

    invoke-virtual {v4, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->write([B)V

    iget-object v3, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    iget-object v3, p0, Lp3/c$d;->m:Lp3/i;

    .line 11
    monitor-enter v3
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_0
    :goto_2
    :try_start_3
    iget-boolean v4, v3, Lp3/i;->i:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v4, :cond_6

    const-wide/16 v6, 0x20

    :try_start_4
    invoke-virtual {v3, v6, v7}, Ljava/lang/Object;->wait(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :cond_6
    :try_start_5
    monitor-exit v3

    goto :goto_3

    :catchall_0
    move-exception v4

    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v4
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    :catchall_1
    move-exception v4

    .line 12
    :try_start_7
    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw v4

    .line 13
    :cond_7
    iget-object v3, p0, Lp3/c$d;->m:Lp3/i;

    invoke-virtual {v3}, Lp3/i;->a()V

    .line 14
    iget v3, p0, Lp3/c$d;->j:I

    if-nez v3, :cond_8

    goto :goto_3

    :cond_8
    iput v2, p0, Lp3/c$d;->y:I

    new-instance v6, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-direct {v6, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    iput-object v6, p0, Lp3/c$d;->r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v7, Lp3/d;

    invoke-direct {v7, p0}, Lp3/d;-><init>(Lp3/c$d;)V

    const-wide/16 v8, 0x1

    const-wide/16 v10, 0x1

    sget-object v12, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual/range {v6 .. v12}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 15
    :cond_9
    :goto_3
    iget-object v3, v5, Lp3/c$b;->a:[Ljava/lang/String;

    .line 16
    array-length v4, v3

    move v6, v2

    :goto_4
    if-ge v6, v4, :cond_a

    aget-object v7, v3, v6

    sget-object v8, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v9, "[%s+] %s"

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    iget-object v11, p0, Lp3/c$d;->e:Ljava/lang/String;

    invoke-virtual {v11, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v2

    aput-object v7, v10, v1

    invoke-static {v8, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    iget-object v8, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "UTF-8"

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/io/DataOutputStream;->write([B)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_a
    iget-object v3, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "echo "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    iget-object v6, v5, Lp3/c$b;->g:Ljava/lang/String;

    .line 18
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " $?\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "UTF-8"

    invoke-virtual {v4, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->write([B)V

    iget-object v3, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "echo "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    iget-object v6, v5, Lp3/c$b;->g:Ljava/lang/String;

    .line 20
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " >&2\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "UTF-8"

    invoke-virtual {v4, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->write([B)V

    iget-object v3, p0, Lp3/c$d;->l:Ljava/io/DataOutputStream;

    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    .line 21
    iget-object v3, v5, Lp3/c$b;->f:Lp3/c$f;

    if-eqz v3, :cond_f

    .line 22
    new-instance v3, Lp3/b;

    iget-object v4, p0, Lp3/c$d;->m:Lp3/i;

    .line 23
    iget-object v6, v5, Lp3/c$b;->g:Ljava/lang/String;

    .line 24
    invoke-direct {v3, v4, v6}, Lp3/b;-><init>(Lp3/i;Ljava/lang/String;)V

    .line 25
    iput-object v3, v5, Lp3/c$b;->h:Lp3/b;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 26
    iget-object v9, v5, Lp3/c$b;->h:Lp3/b;

    move-object v4, p0

    .line 27
    invoke-virtual/range {v4 .. v9}, Lp3/c$d;->j(Lp3/c$b;ILjava/util/List;Ljava/util/List;Ljava/io/InputStream;)Z
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1

    goto :goto_6

    :cond_b
    invoke-virtual {p0, v2}, Lp3/c$d;->l(Z)V

    goto :goto_6

    :cond_c
    if-eqz v0, :cond_d

    iget-boolean v3, p0, Lp3/c$d;->w:Z

    if-eqz v3, :cond_f

    :cond_d
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v4, "[%s%%] SHELL_DIED"

    new-array v5, v1, [Ljava/lang/Object;

    iget-object v6, p0, Lp3/c$d;->e:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    :goto_5
    iget-object v3, p0, Lp3/c$d;->h:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_e

    iget-object v3, p0, Lp3/c$d;->h:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lp3/c$b;

    const/4 v6, -0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lp3/c$d;->j(Lp3/c$b;ILjava/util/List;Ljava/util/List;Ljava/io/InputStream;)Z

    goto :goto_5

    :cond_e
    invoke-virtual {p0}, Lp3/c$d;->i()V

    :catch_1
    :cond_f
    :goto_6
    iget-boolean v3, p0, Lp3/c$d;->v:Z

    if-eqz v3, :cond_11

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lp3/c$d;->z:Z

    if-eqz v0, :cond_10

    iput-boolean v2, p0, Lp3/c$d;->z:Z

    invoke-virtual {p0, v1}, Lp3/c$d;->d(Z)V

    :cond_10
    if-eqz p1, :cond_11

    iget-object p1, p0, Lp3/c$d;->B:Ljava/lang/Object;

    monitor-enter p1

    :try_start_9
    iget-object v0, p0, Lp3/c$d;->B:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p1

    goto :goto_7

    :catchall_2
    move-exception p0

    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    throw p0

    :cond_11
    :goto_7
    iget-boolean p1, p0, Lp3/c$d;->t:Z

    if-eqz p1, :cond_12

    iget-boolean p1, p0, Lp3/c$d;->u:Z

    if-nez p1, :cond_12

    iget-boolean p1, p0, Lp3/c$d;->u:Z

    iput-boolean p1, p0, Lp3/c$d;->t:Z

    iget-object p1, p0, Lp3/c$d;->D:Ljava/lang/Object;

    monitor-enter p1

    :try_start_a
    iget-object p0, p0, Lp3/c$d;->D:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p1

    goto :goto_8

    :catchall_3
    move-exception p0

    monitor-exit p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw p0

    :cond_12
    :goto_8
    return-void
.end method

.method public m()V
    .locals 2

    iget-object v0, p0, Lp3/c$d;->C:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lp3/c$d;->x:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lp3/c$d;->x:I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final n()Z
    .locals 2

    iget-object v0, p0, Lp3/c$d;->d:Landroid/os/Handler;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lp3/c$d;->d:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lp3/c$d;->C:Ljava/lang/Object;

    monitor-enter v0

    :goto_0
    :try_start_0
    iget v1, p0, Lp3/c$d;->x:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lp3/c$d;->C:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :try_start_2
    monitor-exit v0

    return p0

    :cond_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_1
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method public o()Z
    .locals 2

    invoke-virtual {p0}, Lp3/c$d;->g()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lp3/c$d;->B:Ljava/lang/Object;

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lp3/c$d;->v:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lp3/c$d;->B:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :try_start_2
    monitor-exit v0

    return p0

    :cond_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {p0}, Lp3/c$d;->n()Z

    move-result p0

    return p0

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
