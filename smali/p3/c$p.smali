.class public Lp3/c$p;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lp3/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "p"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp3/c$p;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)I
    .locals 9

    .line 1
    iget-object p0, p0, Lp3/c$p;->a:Ljava/lang/String;

    .line 2
    const-class v0, Lp3/c$o;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    monitor-enter v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-static {v3, v2}, Lp3/c$o;->b(Lp3/c$s;Z)V

    sget-object v4, Lp3/c$o;->a:Ljava/util/Map;

    check-cast v4, Ljava/util/HashMap;

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lp3/c$s;

    .line 3
    iget-boolean v7, v6, Lp3/c$s;->R:Z

    if-nez v7, :cond_0

    .line 4
    iput-boolean v5, v6, Lp3/c$s;->R:Z

    goto :goto_0

    :cond_1
    move-object v6, v3

    .line 5
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-nez v6, :cond_8

    .line 6
    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v6, "newInstance(shell:%s, pooled:%d)"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object p0, v7, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v5

    invoke-static {v4, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 7
    monitor-enter v0

    .line 8
    :try_start_1
    new-instance v4, Lp3/c$a;

    invoke-direct {v4}, Lp3/c$a;-><init>()V

    .line 9
    iput-boolean v5, v4, Lp3/c$a;->c:Z

    .line 10
    iput v2, v4, Lp3/c$a;->h:I

    .line 11
    sget v6, Lp3/a;->a:I

    or-int/lit8 v6, v6, 0x6

    sput v6, Lp3/a;->a:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 12
    monitor-exit v0

    .line 13
    iput-object p0, v4, Lp3/c$a;->b:Ljava/lang/String;

    .line 14
    new-instance v6, Lp3/c$t;

    invoke-direct {v6, v4, v3, v5}, Lp3/c$t;-><init>(Lp3/c$a;Lp3/c$n;Z)V

    .line 15
    invoke-virtual {v6}, Lp3/c$d;->g()Z

    move-result p0

    if-eqz p0, :cond_7

    .line 16
    invoke-virtual {v6}, Lp3/c$d;->g()Z

    move-result p0

    if-eqz p0, :cond_3

    iget-object p0, v6, Lp3/c$d;->D:Ljava/lang/Object;

    monitor-enter p0

    :catch_0
    :goto_1
    :try_start_2
    iget-boolean v4, v6, Lp3/c$d;->u:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v4, :cond_2

    :try_start_3
    iget-object v4, v6, Lp3/c$d;->D:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_2
    :try_start_4
    monitor-exit p0

    goto :goto_2

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1

    :cond_3
    :goto_2
    invoke-virtual {v6}, Lp3/c$d;->g()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 17
    monitor-enter v0

    .line 18
    :try_start_5
    iget-object p0, v6, Lp3/c$s;->P:Ljava/lang/Object;

    monitor-enter p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    iget-boolean v4, v6, Lp3/c$s;->Q:Z

    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-nez v4, :cond_5

    .line 19
    :try_start_7
    sget-object p0, Lp3/c$o;->a:Ljava/util/Map;

    move-object v4, p0

    check-cast v4, Ljava/util/HashMap;

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_4

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v5, p0

    check-cast v5, Ljava/util/HashMap;

    invoke-virtual {v5, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    check-cast p0, Ljava/util/HashMap;

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    invoke-virtual {p0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_3

    :catchall_1
    move-exception p1

    .line 20
    :try_start_8
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    throw p1

    :catchall_2
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    throw p0

    :cond_6
    new-instance p0, Lp3/c$r;

    invoke-direct {p0}, Lp3/c$r;-><init>()V

    throw p0

    :cond_7
    new-instance p0, Lp3/c$r;

    invoke-direct {p0}, Lp3/c$r;-><init>()V

    throw p0

    :catchall_3
    move-exception p0

    .line 22
    monitor-exit v0

    throw p0

    .line 23
    :cond_8
    :goto_3
    :try_start_a
    invoke-virtual {v6, p1, v3, v3, v2}, Lp3/c$d;->k(Ljava/lang/Object;Ljava/util/List;Ljava/util/List;Z)I

    move-result p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    invoke-virtual {v6}, Lp3/c$s;->close()V

    return p0

    :catchall_4
    move-exception p0

    invoke-virtual {v6}, Lp3/c$s;->close()V

    throw p0

    :catchall_5
    move-exception p0

    .line 24
    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    throw p0
.end method
