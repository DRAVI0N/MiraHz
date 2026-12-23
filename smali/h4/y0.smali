.class public final Lh4/y0;
.super Lj4/n;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lj4/n<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public g:Lt3/f;

.field public h:Ljava/lang/Object;


# virtual methods
.method public J(Ljava/lang/Object;)V
    .locals 5

    iget-object v0, p0, Lh4/y0;->g:Lt3/f;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lh4/y0;->h:Ljava/lang/Object;

    invoke-static {v0, v2}, Lj4/p;->a(Lt3/f;Ljava/lang/Object;)V

    iput-object v1, p0, Lh4/y0;->g:Lt3/f;

    iput-object v1, p0, Lh4/y0;->h:Ljava/lang/Object;

    :goto_0
    iget-object v0, p0, Lj4/n;->f:Lt3/d;

    invoke-static {p1, v0}, Le2/f;->o(Ljava/lang/Object;Lt3/d;)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Lj4/n;->f:Lt3/d;

    invoke-interface {v0}, Lt3/d;->d()Lt3/f;

    move-result-object v2

    invoke-static {v2, v1}, Lj4/p;->c(Lt3/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lj4/p;->a:Lk1/k;

    if-eq v3, v4, :cond_1

    invoke-static {v0, v2, v3}, Lh4/o;->a(Lt3/d;Lt3/f;Ljava/lang/Object;)Lh4/y0;

    move-result-object v1

    :cond_1
    :try_start_0
    iget-object p0, p0, Lj4/n;->f:Lt3/d;

    invoke-interface {p0, p1}, Lt3/d;->k(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lh4/y0;->K()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    invoke-static {v2, v3}, Lj4/p;->a(Lt3/f;Ljava/lang/Object;)V

    :cond_3
    return-void

    :catchall_0
    move-exception p0

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lh4/y0;->K()Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    invoke-static {v2, v3}, Lj4/p;->a(Lt3/f;Ljava/lang/Object;)V

    :cond_5
    throw p0
.end method

.method public final K()Z
    .locals 1

    iget-object v0, p0, Lh4/y0;->g:Lt3/f;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lh4/y0;->g:Lt3/f;

    iput-object v0, p0, Lh4/y0;->h:Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method
