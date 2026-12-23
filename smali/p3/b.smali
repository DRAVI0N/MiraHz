.class public Lp3/b;
.super Ljava/io/InputStream;
.source ""


# instance fields
.field public final d:Lp3/i;

.field public final e:Ljava/io/InputStream;

.field public final f:[B

.field public final g:I

.field public final h:I

.field public final i:[B

.field public final j:[B

.field public k:I

.field public volatile l:Z

.field public volatile m:Z


# direct methods
.method public constructor <init>(Lp3/i;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lp3/b;->i:[B

    const/high16 v0, 0x10000

    new-array v0, v0, [B

    iput-object v0, p0, Lp3/b;->j:[B

    const/4 v0, 0x0

    iput v0, p0, Lp3/b;->k:I

    iput-boolean v0, p0, Lp3/b;->l:Z

    iput-boolean v0, p0, Lp3/b;->m:Z

    iput-object p1, p0, Lp3/b;->d:Lp3/i;

    invoke-virtual {p1}, Lp3/i;->b()V

    .line 1
    iget-object p1, p1, Lp3/i;->e:Ljava/io/InputStream;

    .line 2
    iput-object p1, p0, Lp3/b;->e:Ljava/io/InputStream;

    const-string p1, "UTF-8"

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lp3/b;->f:[B

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lp3/b;->g:I

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x5

    iput p1, p0, Lp3/b;->h:I

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 5

    invoke-virtual {p0}, Lp3/b;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lp3/b;->e:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    if-gtz v0, :cond_1

    if-lez p1, :cond_4

    :cond_1
    iget-object v1, p0, Lp3/b;->j:[B

    array-length v2, v1

    iget v3, p0, Lp3/b;->k:I

    sub-int/2addr v2, v3

    if-nez v2, :cond_2

    return-void

    :cond_2
    iget-object v4, p0, Lp3/b;->e:Ljava/io/InputStream;

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v4, v1, v3, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ltz v0, :cond_3

    iget v1, p0, Lp3/b;->k:I

    add-int/2addr v1, v0

    iput v1, p0, Lp3/b;->k:I

    sub-int/2addr p1, v0

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lp3/b;->c()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    invoke-virtual {p0}, Lp3/b;->c()V

    :cond_4
    :goto_1
    return-void
.end method

.method public declared-synchronized b()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lp3/b;->l:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized c()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lp3/b;->l:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized close()V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lp3/b;->b()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lp3/b;->m:Z

    if-nez v0, :cond_0

    const/16 v0, 0x400

    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p0, v0}, Lp3/b;->read([B)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ltz v1, :cond_0

    goto :goto_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public read()I
    .locals 3

    :catch_0
    :goto_0
    iget-object v0, p0, Lp3/b;->i:[B

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lp3/b;->read([BII)I

    move-result v0

    if-gez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-nez v0, :cond_1

    const-wide/16 v0, 0x10

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lp3/b;->i:[B

    aget-byte p0, p0, v2

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public read([B)I
    .locals 2

    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lp3/b;->read([BII)I

    move-result p0

    return p0
.end method

.method public declared-synchronized read([BII)I
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lp3/b;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    :try_start_1
    iget v0, p0, Lp3/b;->g:I

    iget v2, p0, Lp3/b;->k:I

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Lp3/b;->a(I)V

    iget v0, p0, Lp3/b;->k:I

    iget v2, p0, Lp3/b;->g:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v3, 0x0

    if-ge v0, v2, :cond_1

    monitor-exit p0

    return v3

    :cond_1
    :try_start_2
    iget v2, p0, Lp3/b;->h:I

    sub-int/2addr v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_0
    iget v2, p0, Lp3/b;->k:I

    iget v4, p0, Lp3/b;->g:I

    sub-int/2addr v2, v4

    const/4 v4, 0x1

    if-ge v0, v2, :cond_5

    move v2, v3

    :goto_1
    iget v5, p0, Lp3/b;->g:I

    if-ge v2, v5, :cond_3

    iget-object v5, p0, Lp3/b;->j:[B

    add-int v6, v0, v2

    aget-byte v5, v5, v6

    iget-object v6, p0, Lp3/b;->f:[B

    aget-byte v6, v6, v2

    if-eq v5, v6, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    move v2, v4

    :goto_2
    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    move v0, v1

    :goto_3
    if-nez v0, :cond_9

    :goto_4
    iget-object p1, p0, Lp3/b;->j:[B

    iget p2, p0, Lp3/b;->k:I

    add-int/lit8 p3, p2, -0x1

    aget-byte p3, p1, p3

    const/16 v0, 0xa

    if-eq p3, v0, :cond_7

    invoke-virtual {p0}, Lp3/b;->b()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {p0, v4}, Lp3/b;->a(I)V

    goto :goto_4

    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "EOF encountered, shell probably died"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    iget-object p3, p0, Lp3/b;->d:Lp3/i;

    .line 1
    iget-object p3, p3, Lp3/i;->g:Lp3/i$a;

    if-eqz p3, :cond_8

    .line 2
    new-instance v0, Ljava/lang/String;

    sub-int/2addr p2, v4

    const-string v2, "UTF-8"

    invoke-direct {v0, p1, v3, p2, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-interface {p3, v0}, Lp3/i$a;->a(Ljava/lang/String;)V

    :cond_8
    iput-boolean v4, p0, Lp3/b;->m:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v1

    :cond_9
    if-ne v0, v1, :cond_b

    :try_start_3
    invoke-virtual {p0}, Lp3/b;->b()Z

    move-result v0

    if-nez v0, :cond_a

    iget v0, p0, Lp3/b;->k:I

    iget v1, p0, Lp3/b;->h:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    goto :goto_5

    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "EOF encountered, shell probably died"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    :goto_5
    if-lez p3, :cond_c

    iget-object v0, p0, Lp3/b;->j:[B

    invoke-static {v0, v3, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lp3/b;->k:I

    sub-int/2addr p1, p3

    iput p1, p0, Lp3/b;->k:I

    iget-object p2, p0, Lp3/b;->j:[B

    invoke-static {p2, p3, p2, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_6

    :cond_c
    const-wide/16 p1, 0x4

    :try_start_4
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catch_0
    :goto_6
    monitor-exit p0

    return p3

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
