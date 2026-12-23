.class public final Lj4/e;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final a:Lk1/k;

.field public static final b:Lk1/k;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lk1/k;

    const-string v1, "UNDEFINED"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lj4/e;->a:Lk1/k;

    new-instance v0, Lk1/k;

    const-string v1, "REUSABLE_CLAIMED"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lj4/e;->b:Lk1/k;

    return-void
.end method

.method public static final a(Lt3/d;Ljava/lang/Object;Lz3/l;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lt3/d<",
            "-TT;>;",
            "Ljava/lang/Object;",
            "Lz3/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lq3/e;",
            ">;)V"
        }
    .end annotation

    instance-of v0, p0, Lj4/d;

    if-eqz v0, :cond_9

    check-cast p0, Lj4/d;

    invoke-static {p1, p2}, Le2/f;->u(Ljava/lang/Object;Lz3/l;)Ljava/lang/Object;

    move-result-object p2

    iget-object v0, p0, Lj4/d;->g:Lh4/q;

    invoke-virtual {p0}, Lj4/d;->d()Lt3/f;

    move-result-object v1

    invoke-virtual {v0, v1}, Lh4/q;->m(Lt3/f;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iput-object p2, p0, Lj4/d;->i:Ljava/lang/Object;

    iput v1, p0, Lh4/v;->f:I

    iget-object p1, p0, Lj4/d;->g:Lh4/q;

    invoke-virtual {p0}, Lj4/d;->d()Lt3/f;

    move-result-object p2

    invoke-virtual {p1, p2, p0}, Lh4/q;->k(Lt3/f;Ljava/lang/Runnable;)V

    goto/16 :goto_4

    :cond_0
    sget-object v0, Lh4/w0;->a:Lh4/w0;

    invoke-static {}, Lh4/w0;->a()Lh4/z;

    move-result-object v0

    invoke-virtual {v0}, Lh4/z;->r()Z

    move-result v2

    if-eqz v2, :cond_1

    iput-object p2, p0, Lj4/d;->i:Ljava/lang/Object;

    iput v1, p0, Lh4/v;->f:I

    invoke-virtual {v0, p0}, Lh4/z;->p(Lh4/v;)V

    goto/16 :goto_4

    :cond_1
    invoke-virtual {v0, v1}, Lh4/z;->q(Z)V

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Lj4/d;->d()Lt3/f;

    move-result-object v3

    sget-object v4, Lh4/k0$b;->d:Lh4/k0$b;

    invoke-interface {v3, v4}, Lt3/f;->get(Lt3/f$c;)Lt3/f$b;

    move-result-object v3

    check-cast v3, Lh4/k0;

    if-eqz v3, :cond_3

    invoke-interface {v3}, Lh4/k0;->a()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-interface {v3}, Lh4/k0;->f()Ljava/util/concurrent/CancellationException;

    move-result-object v3

    .line 1
    instance-of v4, p2, Lh4/m;

    if-eqz v4, :cond_2

    check-cast p2, Lh4/m;

    iget-object p2, p2, Lh4/m;->b:Lz3/l;

    invoke-interface {p2, v3}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    :cond_2
    invoke-static {v3}, Lm1/a;->c(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p0, p2}, Lt3/d;->k(Ljava/lang/Object;)V

    move p2, v1

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    :goto_0
    if-nez p2, :cond_8

    iget-object p2, p0, Lj4/d;->h:Lt3/d;

    iget-object v3, p0, Lj4/d;->j:Ljava/lang/Object;

    invoke-interface {p2}, Lt3/d;->d()Lt3/f;

    move-result-object v4

    invoke-static {v4, v3}, Lj4/p;->c(Lt3/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v5, Lj4/p;->a:Lk1/k;

    if-eq v3, v5, :cond_4

    invoke-static {p2, v4, v3}, Lh4/o;->a(Lt3/d;Lt3/f;Ljava/lang/Object;)Lh4/y0;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_1

    :cond_4
    move-object p2, v2

    :goto_1
    :try_start_1
    iget-object v5, p0, Lj4/d;->h:Lt3/d;

    invoke-interface {v5, p1}, Lt3/d;->k(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p2, :cond_5

    :try_start_2
    invoke-virtual {p2}, Lh4/y0;->K()Z

    move-result p1

    if-eqz p1, :cond_8

    :cond_5
    invoke-static {v4, v3}, Lj4/p;->a(Lt3/f;Ljava/lang/Object;)V

    goto :goto_2

    :catchall_0
    move-exception p1

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Lh4/y0;->K()Z

    move-result p2

    if-eqz p2, :cond_7

    :cond_6
    invoke-static {v4, v3}, Lj4/p;->a(Lt3/f;Ljava/lang/Object;)V

    :cond_7
    throw p1

    :cond_8
    :goto_2
    invoke-virtual {v0}, Lh4/z;->s()Z

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez p1, :cond_8

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_3
    invoke-virtual {p0, p1, v2}, Lh4/v;->f(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :goto_3
    invoke-virtual {v0, v1}, Lh4/z;->n(Z)V

    goto :goto_4

    :catchall_2
    move-exception p0

    invoke-virtual {v0, v1}, Lh4/z;->n(Z)V

    throw p0

    :cond_9
    invoke-interface {p0, p1}, Lt3/d;->k(Ljava/lang/Object;)V

    :goto_4
    return-void
.end method

.method public static synthetic b(Lt3/d;Ljava/lang/Object;Lz3/l;I)V
    .locals 0

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lj4/e;->a(Lt3/d;Ljava/lang/Object;Lz3/l;)V

    return-void
.end method
