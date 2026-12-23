.class public Lh4/o0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lh4/k0;
.implements Lh4/h;
.implements Lh4/u0;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lh4/o0$b;,
        Lh4/o0$a;
    }
.end annotation


# static fields
.field public static final synthetic d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _parentHandle:Ljava/lang/Object;

.field private volatile synthetic _state:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-class v0, Lh4/o0;

    const-class v1, Ljava/lang/Object;

    const-string v2, "_state"

    invoke-static {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final B(Lj4/h;)Lh4/g;
    .locals 0

    :goto_0
    invoke-virtual {p1}, Lj4/h;->k()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lj4/h;->j()Lj4/h;

    move-result-object p1

    goto :goto_0

    :cond_0
    :goto_1
    invoke-virtual {p1}, Lj4/h;->i()Lj4/h;

    move-result-object p1

    invoke-virtual {p1}, Lj4/h;->k()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    instance-of p0, p1, Lh4/g;

    if-eqz p0, :cond_2

    check-cast p1, Lh4/g;

    return-object p1

    :cond_2
    instance-of p0, p1, Lh4/r0;

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final C(Lh4/r0;Ljava/lang/Throwable;)V
    .locals 7

    invoke-virtual {p1}, Lj4/h;->h()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj4/h;

    const/4 v1, 0x0

    move-object v2, v1

    :goto_0
    invoke-static {v0, p1}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    instance-of v3, v0, Lh4/m0;

    if-eqz v3, :cond_1

    move-object v3, v0

    check-cast v3, Lh4/n0;

    :try_start_0
    invoke-virtual {v3, p2}, Lh4/n;->m(Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v4

    if-nez v2, :cond_0

    move-object v5, v1

    goto :goto_1

    :cond_0
    invoke-static {v2, v4}, Le2/f;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    move-object v5, v2

    :goto_1
    if-nez v5, :cond_1

    new-instance v2, Le1/c;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Exception in completion handler "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " for "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v4}, Le1/c;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_2
    invoke-virtual {v0}, Lj4/h;->i()Lj4/h;

    move-result-object v0

    goto :goto_0

    :cond_2
    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p0, v2}, Lh4/o0;->x(Ljava/lang/Throwable;)V

    :goto_3
    invoke-virtual {p0, p2}, Lh4/o0;->p(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public D(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public final E(Lh4/n0;)V
    .locals 2

    new-instance v0, Lh4/r0;

    invoke-direct {v0}, Lh4/r0;-><init>()V

    .line 1
    sget-object v1, Lj4/h;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lj4/h;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {p1}, Lj4/h;->h()Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p1, :cond_1

    goto :goto_0

    :cond_1
    sget-object v1, Lj4/h;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p1, p1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1}, Lj4/h;->g(Lj4/h;)V

    .line 2
    :goto_0
    invoke-virtual {p1}, Lj4/h;->i()Lj4/h;

    move-result-object v0

    sget-object v1, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0, p1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    return-void
.end method

.method public final F(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    instance-of p0, p1, Lh4/o0$b;

    const-string v0, "Active"

    if-eqz p0, :cond_1

    check-cast p1, Lh4/o0$b;

    invoke-virtual {p1}, Lh4/o0$b;->f()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string v0, "Cancelling"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lh4/o0$b;->g()Z

    move-result p0

    if-eqz p0, :cond_5

    const-string v0, "Completing"

    goto :goto_0

    :cond_1
    instance-of p0, p1, Lh4/g0;

    if-eqz p0, :cond_3

    check-cast p1, Lh4/g0;

    invoke-interface {p1}, Lh4/g0;->a()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const-string v0, "New"

    goto :goto_0

    :cond_3
    instance-of p0, p1, Lh4/l;

    if-eqz p0, :cond_4

    const-string v0, "Cancelled"

    goto :goto_0

    :cond_4
    const-string v0, "Completed"

    :cond_5
    :goto_0
    return-object v0
.end method

.method public final G(Ljava/lang/Throwable;Ljava/lang/String;)Ljava/util/concurrent/CancellationException;
    .locals 1

    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/util/concurrent/CancellationException;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    new-instance v0, Lh4/l0;

    if-nez p2, :cond_1

    .line 1
    invoke-virtual {p0}, Lh4/o0;->q()Ljava/lang/String;

    move-result-object p2

    .line 2
    :cond_1
    invoke-direct {v0, p2, p1, p0}, Lh4/l0;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lh4/k0;)V

    :cond_2
    return-object v0
.end method

.method public final H(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p1, Lh4/g0;

    if-nez v0, :cond_0

    .line 1
    sget-object p0, Lh4/p0;->a:Lk1/k;

    return-object p0

    .line 2
    :cond_0
    instance-of v0, p1, Lh4/y;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    instance-of v0, p1, Lh4/n0;

    if-eqz v0, :cond_5

    :cond_1
    instance-of v0, p1, Lh4/g;

    if-nez v0, :cond_5

    instance-of v0, p2, Lh4/l;

    if-nez v0, :cond_5

    check-cast p1, Lh4/g0;

    .line 3
    sget-object v0, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 4
    instance-of v3, p2, Lh4/g0;

    if-eqz v3, :cond_2

    new-instance v3, Lh4/h0;

    move-object v4, p2

    check-cast v4, Lh4/g0;

    invoke-direct {v3, v4}, Lh4/h0;-><init>(Lh4/g0;)V

    goto :goto_0

    :cond_2
    move-object v3, p2

    .line 5
    :goto_0
    invoke-virtual {v0, p0, p1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    move v1, v2

    goto :goto_1

    :cond_3
    invoke-virtual {p0, p2}, Lh4/o0;->D(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Lh4/o0;->r(Lh4/g0;Ljava/lang/Object;)V

    :goto_1
    if-eqz v1, :cond_4

    return-object p2

    .line 6
    :cond_4
    sget-object p0, Lh4/p0;->c:Lk1/k;

    return-object p0

    .line 7
    :cond_5
    check-cast p1, Lh4/g0;

    .line 8
    invoke-virtual {p0, p1}, Lh4/o0;->u(Lh4/g0;)Lh4/r0;

    move-result-object v0

    if-nez v0, :cond_6

    .line 9
    sget-object p0, Lh4/p0;->c:Lk1/k;

    goto/16 :goto_a

    .line 10
    :cond_6
    instance-of v3, p1, Lh4/o0$b;

    const/4 v4, 0x0

    if-eqz v3, :cond_7

    move-object v3, p1

    check-cast v3, Lh4/o0$b;

    goto :goto_2

    :cond_7
    move-object v3, v4

    :goto_2
    if-nez v3, :cond_8

    new-instance v3, Lh4/o0$b;

    invoke-direct {v3, v0, v2, v4}, Lh4/o0$b;-><init>(Lh4/r0;ZLjava/lang/Throwable;)V

    :cond_8
    monitor-enter v3

    :try_start_0
    invoke-virtual {v3}, Lh4/o0$b;->g()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 11
    sget-object p0, Lh4/p0;->a:Lk1/k;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    :goto_3
    monitor-exit v3

    goto/16 :goto_a

    :cond_9
    :try_start_1
    invoke-virtual {v3, v1}, Lh4/o0$b;->j(Z)V

    if-eq v3, p1, :cond_a

    sget-object v2, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v2, p0, p1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 13
    sget-object p0, Lh4/p0;->c:Lk1/k;

    goto :goto_3

    .line 14
    :cond_a
    invoke-virtual {v3}, Lh4/o0$b;->f()Z

    move-result v2

    instance-of v5, p2, Lh4/l;

    if-eqz v5, :cond_b

    move-object v5, p2

    check-cast v5, Lh4/l;

    goto :goto_4

    :cond_b
    move-object v5, v4

    :goto_4
    if-nez v5, :cond_c

    goto :goto_5

    :cond_c
    iget-object v5, v5, Lh4/l;->a:Ljava/lang/Throwable;

    invoke-virtual {v3, v5}, Lh4/o0$b;->c(Ljava/lang/Throwable;)V

    :goto_5
    invoke-virtual {v3}, Lh4/o0$b;->e()Ljava/lang/Throwable;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    xor-int/2addr v1, v2

    if-eqz v1, :cond_d

    goto :goto_6

    :cond_d
    move-object v5, v4

    :goto_6
    monitor-exit v3

    if-nez v5, :cond_e

    goto :goto_7

    :cond_e
    invoke-virtual {p0, v0, v5}, Lh4/o0;->C(Lh4/r0;Ljava/lang/Throwable;)V

    .line 15
    :goto_7
    instance-of v0, p1, Lh4/g;

    if-eqz v0, :cond_f

    move-object v0, p1

    check-cast v0, Lh4/g;

    goto :goto_8

    :cond_f
    move-object v0, v4

    :goto_8
    if-nez v0, :cond_11

    invoke-interface {p1}, Lh4/g0;->b()Lh4/r0;

    move-result-object p1

    if-nez p1, :cond_10

    goto :goto_9

    :cond_10
    invoke-virtual {p0, p1}, Lh4/o0;->B(Lj4/h;)Lh4/g;

    move-result-object v4

    goto :goto_9

    :cond_11
    move-object v4, v0

    :goto_9
    if-eqz v4, :cond_12

    .line 16
    invoke-virtual {p0, v3, v4, p2}, Lh4/o0;->I(Lh4/o0$b;Lh4/g;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    sget-object p0, Lh4/p0;->b:Lk1/k;

    goto :goto_a

    :cond_12
    invoke-virtual {p0, v3, p2}, Lh4/o0;->t(Lh4/o0$b;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_a
    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v3

    throw p0
.end method

.method public final I(Lh4/o0$b;Lh4/g;Ljava/lang/Object;)Z
    .locals 6

    :cond_0
    iget-object v0, p2, Lh4/g;->h:Lh4/h;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lh4/o0$a;

    invoke-direct {v3, p0, p1, p2, p3}, Lh4/o0$a;-><init>(Lh4/o0;Lh4/o0$b;Lh4/g;Ljava/lang/Object;)V

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lh4/k0$a;->a(Lh4/k0;ZZLz3/l;ILjava/lang/Object;)Lh4/x;

    move-result-object v0

    sget-object v1, Lh4/s0;->d:Lh4/s0;

    if-eq v0, v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-virtual {p0, p2}, Lh4/o0;->B(Lj4/h;)Lh4/g;

    move-result-object p2

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return p0
.end method

.method public a()Z
    .locals 1

    invoke-virtual {p0}, Lh4/o0;->v()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lh4/g0;

    if-eqz v0, :cond_0

    check-cast p0, Lh4/g0;

    invoke-interface {p0}, Lh4/g0;->a()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public b()Ljava/util/concurrent/CancellationException;
    .locals 4

    invoke-virtual {p0}, Lh4/o0;->v()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lh4/o0$b;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lh4/o0$b;

    invoke-virtual {v1}, Lh4/o0$b;->e()Ljava/lang/Throwable;

    move-result-object v1

    goto :goto_0

    :cond_0
    instance-of v1, v0, Lh4/l;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Lh4/l;

    iget-object v1, v1, Lh4/l;->a:Ljava/lang/Throwable;

    goto :goto_0

    :cond_1
    instance-of v1, v0, Lh4/g0;

    if-nez v1, :cond_4

    move-object v1, v2

    :goto_0
    instance-of v3, v1, Ljava/util/concurrent/CancellationException;

    if-eqz v3, :cond_2

    move-object v2, v1

    check-cast v2, Ljava/util/concurrent/CancellationException;

    :cond_2
    if-nez v2, :cond_3

    new-instance v2, Lh4/l0;

    invoke-virtual {p0, v0}, Lh4/o0;->F(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "Parent job is "

    invoke-static {v3, v0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1, p0}, Lh4/l0;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lh4/k0;)V

    :cond_3
    return-object v2

    :cond_4
    const-string p0, "Cannot be cancelling child in this state: "

    invoke-static {p0, v0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c(Lh4/u0;)V
    .locals 0

    invoke-virtual {p0, p1}, Lh4/o0;->o(Ljava/lang/Object;)Z

    return-void
.end method

.method public final f()Ljava/util/concurrent/CancellationException;
    .locals 4

    invoke-virtual {p0}, Lh4/o0;->v()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lh4/o0$b;

    const-string v2, "Job is still new or active: "

    if-eqz v1, :cond_1

    check-cast v0, Lh4/o0$b;

    invoke-virtual {v0}, Lh4/o0$b;->e()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, " is cancelling"

    .line 2
    invoke-static {v1, v2}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lh4/o0;->G(Ljava/lang/Throwable;Ljava/lang/String;)Ljava/util/concurrent/CancellationException;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {v2, p0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    instance-of v1, v0, Lh4/g0;

    if-nez v1, :cond_3

    instance-of v1, v0, Lh4/l;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast v0, Lh4/l;

    iget-object v0, v0, Lh4/l;->a:Ljava/lang/Throwable;

    .line 3
    invoke-virtual {p0, v0, v2}, Lh4/o0;->G(Ljava/lang/Throwable;Ljava/lang/String;)Ljava/util/concurrent/CancellationException;

    move-result-object p0

    goto :goto_0

    .line 4
    :cond_2
    new-instance v0, Lh4/l0;

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v3, " has completed normally"

    .line 6
    invoke-static {v1, v3}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, p0}, Lh4/l0;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lh4/k0;)V

    move-object p0, v0

    :goto_0
    return-object p0

    :cond_3
    invoke-static {v2, p0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public fold(Ljava/lang/Object;Lz3/p;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Lz3/p<",
            "-TR;-",
            "Lt3/f$b;",
            "+TR;>;)TR;"
        }
    .end annotation

    .line 1
    invoke-static {p0, p1, p2}, Lt3/f$b$a;->a(Lt3/f$b;Ljava/lang/Object;Lz3/p;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public get(Lt3/f$c;)Lt3/f$b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lt3/f$b;",
            ">(",
            "Lt3/f$c<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 1
    invoke-static {p0, p1}, Lt3/f$b$a;->b(Lt3/f$b;Lt3/f$c;)Lt3/f$b;

    move-result-object p0

    return-object p0
.end method

.method public final getKey()Lt3/f$c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lt3/f$c<",
            "*>;"
        }
    .end annotation

    sget-object p0, Lh4/k0$b;->d:Lh4/k0$b;

    return-object p0
.end method

.method public final h(ZZLz3/l;)Lh4/x;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lz3/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lq3/e;",
            ">;)",
            "Lh4/x;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 1
    instance-of v1, p3, Lh4/m0;

    if-eqz v1, :cond_0

    move-object v1, p3

    check-cast v1, Lh4/m0;

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_4

    new-instance v1, Lh4/i0;

    invoke-direct {v1, p3}, Lh4/i0;-><init>(Lz3/l;)V

    goto :goto_2

    :cond_1
    instance-of v1, p3, Lh4/n0;

    if-eqz v1, :cond_2

    move-object v1, p3

    check-cast v1, Lh4/n0;

    goto :goto_1

    :cond_2
    move-object v1, v0

    :goto_1
    if-nez v1, :cond_3

    move-object v1, v0

    :cond_3
    if-nez v1, :cond_4

    new-instance v1, Lh4/j0;

    invoke-direct {v1, p3}, Lh4/j0;-><init>(Lz3/l;)V

    .line 2
    :cond_4
    :goto_2
    iput-object p0, v1, Lh4/n0;->g:Lh4/o0;

    .line 3
    :cond_5
    :goto_3
    invoke-virtual {p0}, Lh4/o0;->v()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lh4/y;

    if-eqz v3, :cond_8

    move-object v3, v2

    check-cast v3, Lh4/y;

    .line 4
    iget-boolean v4, v3, Lh4/y;->d:Z

    if-eqz v4, :cond_6

    .line 5
    sget-object v3, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v3, p0, v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    return-object v1

    .line 6
    :cond_6
    new-instance v2, Lh4/r0;

    invoke-direct {v2}, Lh4/r0;-><init>()V

    .line 7
    iget-boolean v4, v3, Lh4/y;->d:Z

    if-eqz v4, :cond_7

    goto :goto_4

    .line 8
    :cond_7
    new-instance v4, Lh4/f0;

    invoke-direct {v4, v2}, Lh4/f0;-><init>(Lh4/r0;)V

    move-object v2, v4

    :goto_4
    sget-object v4, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v4, p0, v3, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_3

    .line 9
    :cond_8
    instance-of v3, v2, Lh4/g0;

    if-eqz v3, :cond_11

    move-object v3, v2

    check-cast v3, Lh4/g0;

    invoke-interface {v3}, Lh4/g0;->b()Lh4/r0;

    move-result-object v3

    if-nez v3, :cond_9

    const-string v3, "null cannot be cast to non-null type kotlinx.coroutines.JobNode"

    invoke-static {v2, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v2, Lh4/n0;

    invoke-virtual {p0, v2}, Lh4/o0;->E(Lh4/n0;)V

    goto :goto_3

    :cond_9
    sget-object v4, Lh4/s0;->d:Lh4/s0;

    if-eqz p1, :cond_e

    instance-of v5, v2, Lh4/o0$b;

    if-eqz v5, :cond_e

    monitor-enter v2

    :try_start_0
    move-object v5, v2

    check-cast v5, Lh4/o0$b;

    invoke-virtual {v5}, Lh4/o0$b;->e()Ljava/lang/Throwable;

    move-result-object v5

    if-eqz v5, :cond_a

    instance-of v6, p3, Lh4/g;

    if-eqz v6, :cond_d

    move-object v6, v2

    check-cast v6, Lh4/o0$b;

    invoke-virtual {v6}, Lh4/o0$b;->g()Z

    move-result v6

    if-nez v6, :cond_d

    :cond_a
    invoke-virtual {p0, v2, v3, v1}, Lh4/o0;->m(Ljava/lang/Object;Lh4/r0;Lh4/n0;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_b

    monitor-exit v2

    goto :goto_3

    :cond_b
    if-nez v5, :cond_c

    monitor-exit v2

    return-object v1

    :cond_c
    move-object v4, v1

    :cond_d
    monitor-exit v2

    goto :goto_5

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0

    :cond_e
    move-object v5, v0

    :goto_5
    if-eqz v5, :cond_10

    if-eqz p2, :cond_f

    invoke-interface {p3, v5}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    return-object v4

    :cond_10
    invoke-virtual {p0, v2, v3, v1}, Lh4/o0;->m(Ljava/lang/Object;Lh4/r0;Lh4/n0;)Z

    move-result v2

    if-eqz v2, :cond_5

    return-object v1

    :cond_11
    if-eqz p2, :cond_14

    instance-of p0, v2, Lh4/l;

    if-eqz p0, :cond_12

    check-cast v2, Lh4/l;

    goto :goto_6

    :cond_12
    move-object v2, v0

    :goto_6
    if-nez v2, :cond_13

    goto :goto_7

    :cond_13
    iget-object v0, v2, Lh4/l;->a:Ljava/lang/Throwable;

    :goto_7
    invoke-interface {p3, v0}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    sget-object p0, Lh4/s0;->d:Lh4/s0;

    return-object p0
.end method

.method public final m(Ljava/lang/Object;Lh4/r0;Lh4/n0;)Z
    .locals 4

    new-instance v0, Lh4/o0$c;

    invoke-direct {v0, p3, p0, p1}, Lh4/o0$c;-><init>(Lj4/h;Lh4/o0;Ljava/lang/Object;)V

    :goto_0
    invoke-virtual {p2}, Lj4/h;->j()Lj4/h;

    move-result-object p0

    .line 1
    sget-object p1, Lj4/h;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lj4/h;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p3, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p2, v0, Lj4/h$a;->c:Lj4/h;

    invoke-virtual {p1, p0, p2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_0

    move p0, v2

    goto :goto_1

    :cond_0
    invoke-virtual {v0, p0}, Lj4/c;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    move p0, v3

    goto :goto_1

    :cond_1
    move p0, v1

    :goto_1
    if-eq p0, v3, :cond_2

    if-eq p0, v1, :cond_3

    goto :goto_0

    :cond_2
    move v2, v3

    :cond_3
    return v2
.end method

.method public minusKey(Lt3/f$c;)Lt3/f;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt3/f$c<",
            "*>;)",
            "Lt3/f;"
        }
    .end annotation

    .line 1
    invoke-static {p0, p1}, Lt3/f$b$a;->c(Lt3/f$b;Lt3/f$c;)Lt3/f;

    move-result-object p0

    return-object p0
.end method

.method public n(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public final o(Ljava/lang/Object;)Z
    .locals 8

    const/4 v0, 0x0

    move-object v1, v0

    .line 1
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lh4/o0;->v()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lh4/o0$b;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_7

    monitor-enter v2

    :try_start_0
    move-object v3, v2

    check-cast v3, Lh4/o0$b;

    invoke-virtual {v3}, Lh4/o0$b;->h()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2
    sget-object p1, Lh4/p0;->d:Lk1/k;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    monitor-exit v2

    goto/16 :goto_4

    :cond_1
    :try_start_1
    move-object v3, v2

    check-cast v3, Lh4/o0$b;

    invoke-virtual {v3}, Lh4/o0$b;->f()Z

    move-result v3

    if-nez p1, :cond_2

    if-nez v3, :cond_4

    :cond_2
    if-nez v1, :cond_3

    invoke-virtual {p0, p1}, Lh4/o0;->s(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    :cond_3
    move-object p1, v2

    check-cast p1, Lh4/o0$b;

    invoke-virtual {p1, v1}, Lh4/o0$b;->c(Ljava/lang/Throwable;)V

    :cond_4
    move-object p1, v2

    check-cast p1, Lh4/o0$b;

    invoke-virtual {p1}, Lh4/o0$b;->e()Ljava/lang/Throwable;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    xor-int/lit8 v1, v3, 0x1

    if-eqz v1, :cond_5

    move-object v0, p1

    :cond_5
    monitor-exit v2

    if-nez v0, :cond_6

    goto :goto_3

    :cond_6
    check-cast v2, Lh4/o0$b;

    .line 4
    iget-object p1, v2, Lh4/o0$b;->d:Lh4/r0;

    .line 5
    invoke-virtual {p0, p1, v0}, Lh4/o0;->C(Lh4/r0;Ljava/lang/Throwable;)V

    goto :goto_3

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0

    :cond_7
    instance-of v3, v2, Lh4/g0;

    if-eqz v3, :cond_e

    if-nez v1, :cond_8

    invoke-virtual {p0, p1}, Lh4/o0;->s(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    :cond_8
    move-object v3, v2

    check-cast v3, Lh4/g0;

    invoke-interface {v3}, Lh4/g0;->a()Z

    move-result v6

    if-eqz v6, :cond_b

    .line 6
    invoke-virtual {p0, v3}, Lh4/o0;->u(Lh4/g0;)Lh4/r0;

    move-result-object v2

    if-nez v2, :cond_9

    goto :goto_1

    :cond_9
    new-instance v6, Lh4/o0$b;

    invoke-direct {v6, v2, v4, v1}, Lh4/o0$b;-><init>(Lh4/r0;ZLjava/lang/Throwable;)V

    sget-object v7, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v7, p0, v3, v6}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    :goto_1
    move v2, v4

    goto :goto_2

    :cond_a
    invoke-virtual {p0, v2, v1}, Lh4/o0;->C(Lh4/r0;Ljava/lang/Throwable;)V

    move v2, v5

    :goto_2
    if-eqz v2, :cond_0

    .line 7
    :goto_3
    sget-object p1, Lh4/p0;->a:Lk1/k;

    goto :goto_4

    .line 8
    :cond_b
    new-instance v3, Lh4/l;

    const/4 v6, 0x2

    invoke-direct {v3, v1, v4, v6}, Lh4/l;-><init>(Ljava/lang/Throwable;ZI)V

    invoke-virtual {p0, v2, v3}, Lh4/o0;->H(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 9
    sget-object v6, Lh4/p0;->a:Lk1/k;

    if-eq v3, v6, :cond_d

    .line 10
    sget-object v2, Lh4/p0;->c:Lk1/k;

    if-ne v3, v2, :cond_c

    goto/16 :goto_0

    :cond_c
    move-object p1, v3

    goto :goto_4

    :cond_d
    const-string p0, "Cannot happen in "

    .line 11
    invoke-static {p0, v2}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 12
    :cond_e
    sget-object p1, Lh4/p0;->d:Lk1/k;

    .line 13
    :goto_4
    sget-object v0, Lh4/p0;->a:Lk1/k;

    if-ne p1, v0, :cond_f

    :goto_5
    move v4, v5

    goto :goto_6

    .line 14
    :cond_f
    sget-object v0, Lh4/p0;->b:Lk1/k;

    if-ne p1, v0, :cond_10

    goto :goto_5

    .line 15
    :cond_10
    sget-object v0, Lh4/p0;->d:Lk1/k;

    if-ne p1, v0, :cond_11

    goto :goto_6

    .line 16
    :cond_11
    invoke-virtual {p0, p1}, Lh4/o0;->n(Ljava/lang/Object;)V

    goto :goto_5

    :goto_6
    return v4
.end method

.method public final p(Ljava/lang/Throwable;)Z
    .locals 3

    invoke-virtual {p0}, Lh4/o0;->y()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    .line 1
    iget-object p0, p0, Lh4/o0;->_parentHandle:Ljava/lang/Object;

    check-cast p0, Lh4/f;

    if-eqz p0, :cond_4

    .line 2
    sget-object v2, Lh4/s0;->d:Lh4/s0;

    if-ne p0, v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p0, p1}, Lh4/f;->d(Ljava/lang/Throwable;)Z

    move-result p0

    if-nez p0, :cond_3

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_0
    return v1

    :cond_4
    :goto_1
    return v0
.end method

.method public q()Ljava/lang/String;
    .locals 0

    const-string p0, "Job was cancelled"

    return-object p0
.end method

.method public final r(Lh4/g0;Ljava/lang/Object;)V
    .locals 8

    .line 1
    iget-object v0, p0, Lh4/o0;->_parentHandle:Ljava/lang/Object;

    check-cast v0, Lh4/f;

    if-nez v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    invoke-interface {v0}, Lh4/x;->c()V

    sget-object v0, Lh4/s0;->d:Lh4/s0;

    .line 3
    iput-object v0, p0, Lh4/o0;->_parentHandle:Ljava/lang/Object;

    .line 4
    :goto_0
    instance-of v0, p2, Lh4/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p2, Lh4/l;

    goto :goto_1

    :cond_1
    move-object p2, v1

    :goto_1
    if-nez p2, :cond_2

    move-object p2, v1

    goto :goto_2

    :cond_2
    iget-object p2, p2, Lh4/l;->a:Ljava/lang/Throwable;

    :goto_2
    instance-of v0, p1, Lh4/n0;

    const-string v2, " for "

    const-string v3, "Exception in completion handler "

    if-eqz v0, :cond_3

    :try_start_0
    move-object v0, p1

    check-cast v0, Lh4/n0;

    invoke-virtual {v0, p2}, Lh4/n;->m(Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_6

    :catchall_0
    move-exception p2

    new-instance v0, Le1/c;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Le1/c;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v0}, Lh4/o0;->x(Ljava/lang/Throwable;)V

    goto :goto_6

    :cond_3
    invoke-interface {p1}, Lh4/g0;->b()Lh4/r0;

    move-result-object p1

    if-nez p1, :cond_4

    goto :goto_6

    .line 5
    :cond_4
    invoke-virtual {p1}, Lj4/h;->h()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj4/h;

    move-object v4, v1

    :goto_3
    invoke-static {v0, p1}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    instance-of v5, v0, Lh4/n0;

    if-eqz v5, :cond_6

    move-object v5, v0

    check-cast v5, Lh4/n0;

    :try_start_1
    invoke-virtual {v5, p2}, Lh4/n;->m(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v6

    if-nez v4, :cond_5

    move-object v7, v1

    goto :goto_4

    :cond_5
    invoke-static {v4, v6}, Le2/f;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    move-object v7, v4

    :goto_4
    if-nez v7, :cond_6

    new-instance v4, Le1/c;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v6}, Le1/c;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6
    :goto_5
    invoke-virtual {v0}, Lj4/h;->i()Lj4/h;

    move-result-object v0

    goto :goto_3

    :cond_7
    if-nez v4, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual {p0, v4}, Lh4/o0;->x(Ljava/lang/Throwable;)V

    :goto_6
    return-void
.end method

.method public final s(Ljava/lang/Object;)Ljava/lang/Throwable;
    .locals 2

    if-nez p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    instance-of v0, p1, Ljava/lang/Throwable;

    :goto_0
    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/Throwable;

    if-nez p1, :cond_2

    const/4 p1, 0x0

    new-instance v0, Lh4/l0;

    .line 1
    invoke-virtual {p0}, Lh4/o0;->q()Ljava/lang/String;

    move-result-object v1

    .line 2
    invoke-direct {v0, v1, p1, p0}, Lh4/l0;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lh4/k0;)V

    move-object p1, v0

    goto :goto_1

    :cond_1
    const-string p0, "null cannot be cast to non-null type kotlinx.coroutines.ParentJob"

    invoke-static {p1, p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Lh4/u0;

    invoke-interface {p1}, Lh4/u0;->b()Ljava/util/concurrent/CancellationException;

    move-result-object p1

    :cond_2
    :goto_1
    return-object p1
.end method

.method public final t(Lh4/o0$b;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p2, Lh4/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lh4/l;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_1

    :cond_1
    iget-object v0, v0, Lh4/l;->a:Ljava/lang/Throwable;

    :goto_1
    monitor-enter p1

    :try_start_0
    invoke-virtual {p1}, Lh4/o0$b;->f()Z

    invoke-virtual {p1, v0}, Lh4/o0$b;->i(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v2

    .line 1
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    invoke-virtual {p1}, Lh4/o0$b;->f()Z

    move-result v3

    if-eqz v3, :cond_6

    new-instance v3, Lh4/l0;

    .line 2
    invoke-virtual {p0}, Lh4/o0;->q()Ljava/lang/String;

    move-result-object v6

    .line 3
    invoke-direct {v3, v6, v1, p0}, Lh4/l0;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lh4/k0;)V

    move-object v1, v3

    goto :goto_2

    :cond_2
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/Throwable;

    instance-of v7, v7, Ljava/util/concurrent/CancellationException;

    xor-int/2addr v7, v5

    if-eqz v7, :cond_3

    move-object v1, v6

    :cond_4
    check-cast v1, Ljava/lang/Throwable;

    if-eqz v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Throwable;

    :cond_6
    :goto_2
    if-eqz v1, :cond_9

    .line 4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v5, :cond_7

    goto :goto_4

    :cond_7
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-instance v6, Ljava/util/IdentityHashMap;

    invoke-direct {v6, v3}, Ljava/util/IdentityHashMap;-><init>(I)V

    invoke-static {v6}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Throwable;

    if-eq v6, v1, :cond_8

    if-eq v6, v1, :cond_8

    instance-of v7, v6, Ljava/util/concurrent/CancellationException;

    if-nez v7, :cond_8

    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-static {v1, v6}, Le2/f;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 5
    :cond_9
    :goto_4
    monitor-exit p1

    if-nez v1, :cond_a

    goto :goto_5

    :cond_a
    if-ne v1, v0, :cond_b

    goto :goto_5

    :cond_b
    new-instance p2, Lh4/l;

    const/4 v0, 0x2

    invoke-direct {p2, v1, v4, v0}, Lh4/l;-><init>(Ljava/lang/Throwable;ZI)V

    :goto_5
    if-eqz v1, :cond_e

    invoke-virtual {p0, v1}, Lh4/o0;->p(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p0, v1}, Lh4/o0;->w(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_6

    :cond_c
    move v0, v4

    goto :goto_7

    :cond_d
    :goto_6
    move v0, v5

    :goto_7
    if-eqz v0, :cond_e

    const-string v0, "null cannot be cast to non-null type kotlinx.coroutines.CompletedExceptionally"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p2

    check-cast v0, Lh4/l;

    .line 6
    sget-object v1, Lh4/l;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, v0, v4, v5}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    .line 7
    :cond_e
    invoke-virtual {p0, p2}, Lh4/o0;->D(Ljava/lang/Object;)V

    sget-object v0, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 8
    instance-of v1, p2, Lh4/g0;

    if-eqz v1, :cond_f

    new-instance v1, Lh4/h0;

    move-object v2, p2

    check-cast v2, Lh4/g0;

    invoke-direct {v1, v2}, Lh4/h0;-><init>(Lh4/g0;)V

    goto :goto_8

    :cond_f
    move-object v1, p2

    .line 9
    :goto_8
    invoke-virtual {v0, p0, p1, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    invoke-virtual {p0, p1, p2}, Lh4/o0;->r(Lh4/g0;Ljava/lang/Object;)V

    return-object p2

    :catchall_0
    move-exception p0

    monitor-exit p1

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lh4/o0;->A()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x7b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lh4/o0;->v()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lh4/o0;->F(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x7d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Le2/f;->f(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u(Lh4/g0;)Lh4/r0;
    .locals 1

    invoke-interface {p1}, Lh4/g0;->b()Lh4/r0;

    move-result-object v0

    if-nez v0, :cond_2

    instance-of v0, p1, Lh4/y;

    if-eqz v0, :cond_0

    new-instance v0, Lh4/r0;

    invoke-direct {v0}, Lh4/r0;-><init>()V

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lh4/n0;

    if-eqz v0, :cond_1

    check-cast p1, Lh4/n0;

    invoke-virtual {p0, p1}, Lh4/o0;->E(Lh4/n0;)V

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const-string p0, "State should have list: "

    invoke-static {p0, p1}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    return-object v0
.end method

.method public final v()Ljava/lang/Object;
    .locals 2

    :goto_0
    iget-object v0, p0, Lh4/o0;->_state:Ljava/lang/Object;

    instance-of v1, v0, Lj4/l;

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    check-cast v0, Lj4/l;

    invoke-virtual {v0, p0}, Lj4/l;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public w(Ljava/lang/Throwable;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public x(Ljava/lang/Throwable;)V
    .locals 0

    throw p1
.end method

.method public y()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final z(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    :goto_0
    invoke-virtual {p0}, Lh4/o0;->v()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lh4/o0;->H(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1
    sget-object v1, Lh4/p0;->a:Lk1/k;

    if-ne v0, v1, :cond_2

    .line 2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Job "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is already complete or completing, but is being completed with "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3
    instance-of v1, p1, Lh4/l;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast p1, Lh4/l;

    goto :goto_1

    :cond_0
    move-object p1, v2

    :goto_1
    if-nez p1, :cond_1

    goto :goto_2

    :cond_1
    iget-object v2, p1, Lh4/l;->a:Ljava/lang/Throwable;

    .line 4
    :goto_2
    invoke-direct {v0, p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 5
    :cond_2
    sget-object v1, Lh4/p0;->c:Lk1/k;

    if-ne v0, v1, :cond_3

    goto :goto_0

    :cond_3
    return-object v0
.end method
