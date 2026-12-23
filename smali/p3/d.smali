.class public Lp3/d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic d:Lp3/c$d;


# direct methods
.method public constructor <init>(Lp3/c$d;)V
    .locals 0

    iput-object p1, p0, Lp3/d;->d:Lp3/c$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-object p0, p0, Lp3/d;->d:Lp3/c$d;

    .line 1
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lp3/c$d;->r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget v0, p0, Lp3/c$d;->j:I

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p0}, Lp3/c$d;->g()Z

    move-result v0

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v0, :cond_2

    const/4 v0, -0x2

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v2, "[%s%%] SHELL_DIED"

    new-array v3, v7, [Ljava/lang/Object;

    iget-object v4, p0, Lp3/c$d;->e:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    :goto_0
    move v2, v0

    goto :goto_1

    :cond_2
    iget v0, p0, Lp3/c$d;->y:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lp3/c$d;->y:I

    iget v1, p0, Lp3/c$d;->j:I

    if-ge v0, v1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, -0x1

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v2, "[%s%%] WATCHDOG_EXIT"

    new-array v3, v7, [Ljava/lang/Object;

    iget-object v4, p0, Lp3/c$d;->e:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    goto :goto_0

    :goto_1
    iget-object v0, p0, Lp3/c$d;->I:Lp3/c$b;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lp3/c$d;->I:Lp3/c$b;

    iget-object v3, p0, Lp3/c$d;->J:Ljava/util/List;

    iget-object v4, p0, Lp3/c$d;->K:Ljava/util/List;

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lp3/c$d;->j(Lp3/c$b;ILjava/util/List;Ljava/util/List;Ljava/io/InputStream;)Z

    :cond_4
    const/4 v0, 0x0

    iput-object v0, p0, Lp3/c$d;->I:Lp3/c$b;

    iput-object v0, p0, Lp3/c$d;->J:Ljava/util/List;

    iput-object v0, p0, Lp3/c$d;->K:Ljava/util/List;

    iput-boolean v7, p0, Lp3/c$d;->v:Z

    iput-boolean v6, p0, Lp3/c$d;->u:Z

    iget-object v1, p0, Lp3/c$d;->r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdown()V

    iput-object v0, p0, Lp3/c$d;->r:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {p0}, Lp3/c$d;->h()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
