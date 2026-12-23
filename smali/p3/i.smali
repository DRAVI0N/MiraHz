.class public Lp3/i;
.super Ljava/lang/Thread;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lp3/i$b;,
        Lp3/i$a;
    }
.end annotation


# static fields
.field public static k:I


# instance fields
.field public final d:Ljava/lang/String;

.field public final e:Ljava/io/InputStream;

.field public final f:Ljava/io/BufferedReader;

.field public final g:Lp3/i$a;

.field public final h:Lp3/i$b;

.field public volatile i:Z

.field public volatile j:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/io/InputStream;Lp3/i$a;Lp3/i$b;)V
    .locals 4

    const-string v0, "Gobbler#"

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1
    const-class v1, Lp3/i;

    monitor-enter v1

    :try_start_0
    sget v2, Lp3/i;->k:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Lp3/i;->k:I

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lp3/i;->i:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lp3/i;->j:Z

    iput-object p1, p0, Lp3/i;->d:Ljava/lang/String;

    iput-object p2, p0, Lp3/i;->e:Ljava/io/InputStream;

    new-instance p1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object p1, p0, Lp3/i;->f:Ljava/io/BufferedReader;

    iput-object p3, p0, Lp3/i;->g:Lp3/i$a;

    iput-object p4, p0, Lp3/i;->h:Lp3/i$b;

    return-void

    :catchall_0
    move-exception p0

    .line 3
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-boolean v0, p0, Lp3/i;->i:Z

    if-nez v0, :cond_0

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lp3/i;->i:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_0
    :goto_0
    return-void
.end method

.method public b()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lp3/i;->i:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public run()V
    .locals 7

    :cond_0
    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lp3/i;->f:Ljava/io/BufferedReader;

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v3, "[%s] %s"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lp3/i;->d:Ljava/lang/String;

    aput-object v6, v4, v5

    aput-object v1, v4, v0

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    iget-object v2, p0, Lp3/i;->g:Lp3/i$a;

    if-eqz v2, :cond_1

    invoke-interface {v2, v1}, Lp3/i$a;->a(Ljava/lang/String;)V

    :cond_1
    :goto_0
    iget-boolean v1, p0, Lp3/i;->i:Z

    if-nez v1, :cond_0

    monitor-enter p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v1, 0x80

    :try_start_1
    invoke-virtual {p0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    :goto_1
    :try_start_2
    monitor-exit p0

    goto :goto_0

    :goto_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    iget-object v1, p0, Lp3/i;->h:Lp3/i$b;

    if-eqz v1, :cond_2

    iput-boolean v0, p0, Lp3/i;->j:Z

    iget-object v1, p0, Lp3/i;->h:Lp3/i$b;

    check-cast v1, Lp3/f;

    invoke-virtual {v1}, Lp3/f;->a()V

    :cond_2
    :try_start_4
    iget-object v1, p0, Lp3/i;->f:Ljava/io/BufferedReader;

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    iget-boolean v1, p0, Lp3/i;->j:Z

    if-nez v1, :cond_3

    iget-object v1, p0, Lp3/i;->h:Lp3/i$b;

    if-eqz v1, :cond_3

    iput-boolean v0, p0, Lp3/i;->j:Z

    iget-object p0, p0, Lp3/i;->h:Lp3/i$b;

    check-cast p0, Lp3/f;

    invoke-virtual {p0}, Lp3/f;->a()V

    :cond_3
    return-void
.end method
