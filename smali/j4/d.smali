.class public final Lj4/d;
.super Lh4/v;
.source ""

# interfaces
.implements Lv3/d;
.implements Lt3/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lh4/v<",
        "TT;>;",
        "Lv3/d;",
        "Lt3/d<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private volatile synthetic _reusableCancellableContinuation:Ljava/lang/Object;

.field public final g:Lh4/q;

.field public final h:Lt3/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt3/d<",
            "TT;>;"
        }
    .end annotation
.end field

.field public i:Ljava/lang/Object;

.field public final j:Ljava/lang/Object;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const-class v0, Lj4/d;

    const-class v1, Ljava/lang/Object;

    const-string v2, "_reusableCancellableContinuation"

    invoke-static {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(Lh4/q;Lt3/d;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lh4/q;",
            "Lt3/d<",
            "-TT;>;)V"
        }
    .end annotation

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lh4/v;-><init>(I)V

    iput-object p1, p0, Lj4/d;->g:Lh4/q;

    iput-object p2, p0, Lj4/d;->h:Lt3/d;

    .line 1
    sget-object p1, Lj4/e;->a:Lk1/k;

    .line 2
    iput-object p1, p0, Lj4/d;->i:Ljava/lang/Object;

    invoke-virtual {p0}, Lj4/d;->d()Lt3/f;

    move-result-object p1

    sget-object p2, Lj4/p;->a:Lk1/k;

    const/4 p2, 0x0

    .line 3
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object v0, Lj4/p$a;->e:Lj4/p$a;

    invoke-interface {p1, p2, v0}, Lt3/f;->fold(Ljava/lang/Object;Lz3/p;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lx/d;->b(Ljava/lang/Object;)V

    .line 4
    iput-object p1, p0, Lj4/d;->j:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-object p1, p0, Lj4/d;->_reusableCancellableContinuation:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 0

    instance-of p0, p1, Lh4/m;

    if-eqz p0, :cond_0

    check-cast p1, Lh4/m;

    iget-object p0, p1, Lh4/m;->b:Lz3/l;

    invoke-interface {p0, p2}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public b()Lt3/d;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lt3/d<",
            "TT;>;"
        }
    .end annotation

    return-object p0
.end method

.method public d()Lt3/f;
    .locals 0

    iget-object p0, p0, Lj4/d;->h:Lt3/d;

    invoke-interface {p0}, Lt3/d;->d()Lt3/f;

    move-result-object p0

    return-object p0
.end method

.method public g()Lv3/d;
    .locals 1

    iget-object p0, p0, Lj4/d;->h:Lt3/d;

    instance-of v0, p0, Lv3/d;

    if-eqz v0, :cond_0

    check-cast p0, Lv3/d;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public h()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lj4/d;->i:Ljava/lang/Object;

    .line 1
    sget-object v1, Lj4/e;->a:Lk1/k;

    .line 2
    iput-object v1, p0, Lj4/d;->i:Ljava/lang/Object;

    return-object v0
.end method

.method public final i()V
    .locals 2

    .line 1
    :cond_0
    iget-object v0, p0, Lj4/d;->_reusableCancellableContinuation:Ljava/lang/Object;

    sget-object v1, Lj4/e;->b:Lk1/k;

    if-eq v0, v1, :cond_0

    .line 2
    iget-object p0, p0, Lj4/d;->_reusableCancellableContinuation:Ljava/lang/Object;

    instance-of v0, p0, Lh4/d;

    if-eqz v0, :cond_1

    check-cast p0, Lh4/d;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_2

    goto :goto_1

    .line 3
    :cond_2
    iget-object v0, p0, Lh4/d;->g:Lh4/x;

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {v0}, Lh4/x;->c()V

    sget-object v0, Lh4/s0;->d:Lh4/s0;

    iput-object v0, p0, Lh4/d;->g:Lh4/x;

    :goto_1
    return-void
.end method

.method public k(Ljava/lang/Object;)V
    .locals 6

    iget-object v0, p0, Lj4/d;->h:Lt3/d;

    invoke-interface {v0}, Lt3/d;->d()Lt3/f;

    move-result-object v0

    const/4 v1, 0x0

    .line 1
    invoke-static {p1, v1}, Le2/f;->u(Ljava/lang/Object;Lz3/l;)Ljava/lang/Object;

    move-result-object v2

    .line 2
    iget-object v3, p0, Lj4/d;->g:Lh4/q;

    invoke-virtual {v3, v0}, Lh4/q;->m(Lt3/f;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iput-object v2, p0, Lj4/d;->i:Ljava/lang/Object;

    iput v4, p0, Lh4/v;->f:I

    iget-object p1, p0, Lj4/d;->g:Lh4/q;

    invoke-virtual {p1, v0, p0}, Lh4/q;->k(Lt3/f;Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_0
    sget-object v0, Lh4/w0;->a:Lh4/w0;

    invoke-static {}, Lh4/w0;->a()Lh4/z;

    move-result-object v0

    invoke-virtual {v0}, Lh4/z;->r()Z

    move-result v3

    if-eqz v3, :cond_1

    iput-object v2, p0, Lj4/d;->i:Ljava/lang/Object;

    iput v4, p0, Lh4/v;->f:I

    invoke-virtual {v0, p0}, Lh4/z;->p(Lh4/v;)V

    goto :goto_1

    :cond_1
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lh4/z;->q(Z)V

    :try_start_0
    invoke-virtual {p0}, Lj4/d;->d()Lt3/f;

    move-result-object v3

    iget-object v4, p0, Lj4/d;->j:Ljava/lang/Object;

    invoke-static {v3, v4}, Lj4/p;->c(Lt3/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v5, p0, Lj4/d;->h:Lt3/d;

    invoke-interface {v5, p1}, Lt3/d;->k(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v3, v4}, Lj4/p;->a(Lt3/f;Ljava/lang/Object;)V

    :cond_2
    invoke-virtual {v0}, Lh4/z;->s()Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {v3, v4}, Lj4/p;->a(Lt3/f;Ljava/lang/Object;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_3
    invoke-virtual {p0, p1, v1}, Lh4/v;->f(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :goto_0
    invoke-virtual {v0, v2}, Lh4/z;->n(Z)V

    :goto_1
    return-void

    :catchall_2
    move-exception p0

    invoke-virtual {v0, v2}, Lh4/z;->n(Z)V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    const-string v0, "DispatchedContinuation["

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lj4/d;->g:Lh4/q;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lj4/d;->h:Lt3/d;

    invoke-static {p0}, Le2/f;->t(Lt3/d;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
