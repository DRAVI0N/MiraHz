.class public Lh4/d;
.super Lh4/v;
.source ""

# interfaces
.implements Lt3/d;
.implements Lv3/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lh4/v<",
        "TT;>;",
        "Lv3/d;"
    }
.end annotation


# static fields
.field public static final synthetic h:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

.field public static final synthetic i:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _decision:I

.field private volatile synthetic _state:Ljava/lang/Object;

.field public g:Lh4/x;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const-class v0, Lh4/d;

    const-string v1, "_decision"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Lh4/d;->h:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const-class v0, Lh4/d;

    const-class v1, Ljava/lang/Object;

    const-string v2, "_state"

    invoke-static {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lh4/d;->i:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 9

    :cond_0
    iget-object p1, p0, Lh4/d;->_state:Ljava/lang/Object;

    instance-of v0, p1, Lh4/t0;

    if-nez v0, :cond_7

    instance-of v0, p1, Lh4/l;

    if-eqz v0, :cond_1

    return-void

    :cond_1
    instance-of v0, p1, Lh4/k;

    if-eqz v0, :cond_6

    move-object v0, p1

    check-cast v0, Lh4/k;

    .line 1
    iget-object v1, v0, Lh4/k;->e:Ljava/lang/Throwable;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    xor-int/2addr v1, v2

    if-eqz v1, :cond_5

    .line 2
    iget-object v3, v0, Lh4/k;->a:Ljava/lang/Object;

    iget-object v4, v0, Lh4/k;->b:Lh4/c;

    iget-object v5, v0, Lh4/k;->c:Lz3/l;

    iget-object v6, v0, Lh4/k;->d:Ljava/lang/Object;

    .line 3
    new-instance v1, Lh4/k;

    move-object v2, v1

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Lh4/k;-><init>(Ljava/lang/Object;Lh4/c;Lz3/l;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 4
    sget-object v2, Lh4/d;->i:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v2, p0, p1, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5
    iget-object p1, v0, Lh4/k;->b:Lh4/c;

    if-nez p1, :cond_3

    goto :goto_1

    .line 6
    :cond_3
    :try_start_0
    invoke-virtual {p1, p2}, Lh4/c;->a(Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const/4 v1, 0x0

    new-instance v2, Le1/c;

    const-string v3, "Exception in invokeOnCancellation handler for "

    invoke-static {v3, p0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Le1/c;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v1, v2}, Lm1/a;->g(Lt3/f;Ljava/lang/Throwable;)V

    .line 7
    :goto_1
    iget-object p1, v0, Lh4/k;->c:Lz3/l;

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p0, p1, p2}, Lh4/d;->i(Lz3/l;Ljava/lang/Throwable;)V

    :goto_2
    return-void

    .line 8
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Must be called at most once"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    sget-object v7, Lh4/d;->i:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    new-instance v8, Lh4/k;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v6, 0xe

    move-object v0, v8

    move-object v1, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Lh4/k;-><init>(Ljava/lang/Object;Lh4/c;Lz3/l;Ljava/lang/Object;Ljava/lang/Throwable;I)V

    invoke-virtual {v7, p0, p1, v8}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Not completed"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final b()Lt3/d;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lt3/d<",
            "TT;>;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public c(Ljava/lang/Object;)Ljava/lang/Throwable;
    .locals 0

    invoke-super {p0, p1}, Lh4/v;->c(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0
.end method

.method public d()Lt3/f;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    instance-of p0, p1, Lh4/k;

    if-eqz p0, :cond_0

    check-cast p1, Lh4/k;

    iget-object p1, p1, Lh4/k;->a:Ljava/lang/Object;

    :cond_0
    return-object p1
.end method

.method public g()Lv3/d;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public h()Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lh4/d;->_state:Ljava/lang/Object;

    return-object p0
.end method

.method public final i(Lz3/l;Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz3/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lq3/e;",
            ">;",
            "Ljava/lang/Throwable;",
            ")V"
        }
    .end annotation

    :try_start_0
    invoke-interface {p1, p2}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const/4 p2, 0x0

    new-instance v0, Le1/c;

    const-string v1, "Exception in resume onCancellation handler for "

    invoke-static {v1, p0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Le1/c;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p2, v0}, Lm1/a;->g(Lt3/f;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public k(Ljava/lang/Object;)V
    .locals 17

    move-object/from16 v0, p0

    .line 1
    invoke-static/range {p1 .. p1}, Lq3/c;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v1, :cond_0

    move-object/from16 v4, p1

    goto :goto_0

    :cond_0
    new-instance v4, Lh4/l;

    invoke-direct {v4, v1, v3, v2}, Lh4/l;-><init>(Ljava/lang/Throwable;ZI)V

    .line 2
    :goto_0
    iget v1, v0, Lh4/v;->f:I

    const/4 v12, 0x4

    const/4 v13, 0x0

    :goto_1
    const/4 v8, 0x0

    .line 3
    iget-object v14, v0, Lh4/d;->_state:Ljava/lang/Object;

    instance-of v5, v14, Lh4/t0;

    const/4 v15, 0x1

    if-eqz v5, :cond_c

    move-object v5, v14

    check-cast v5, Lh4/t0;

    .line 4
    instance-of v6, v4, Lh4/l;

    if-eqz v6, :cond_1

    goto :goto_3

    :cond_1
    invoke-static {v1}, Lm1/a;->h(I)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_3

    :cond_2
    instance-of v6, v5, Lh4/c;

    if-eqz v6, :cond_4

    new-instance v16, Lh4/k;

    instance-of v6, v5, Lh4/c;

    if-eqz v6, :cond_3

    check-cast v5, Lh4/c;

    move-object v7, v5

    goto :goto_2

    :cond_3
    move-object v7, v13

    :goto_2
    const/4 v10, 0x0

    const/16 v11, 0x10

    const/4 v9, 0x0

    move-object/from16 v5, v16

    move-object v6, v4

    invoke-direct/range {v5 .. v11}, Lh4/k;-><init>(Ljava/lang/Object;Lh4/c;Lz3/l;Ljava/lang/Object;Ljava/lang/Throwable;I)V

    goto :goto_4

    :cond_4
    :goto_3
    move-object v5, v4

    .line 5
    :goto_4
    sget-object v6, Lh4/d;->i:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v6, v0, v14, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_1

    .line 6
    :cond_5
    iget-object v4, v0, Lh4/d;->g:Lh4/x;

    if-nez v4, :cond_6

    goto :goto_5

    :cond_6
    invoke-interface {v4}, Lh4/x;->c()V

    sget-object v4, Lh4/s0;->d:Lh4/s0;

    iput-object v4, v0, Lh4/d;->g:Lh4/x;

    .line 7
    :cond_7
    :goto_5
    iget v4, v0, Lh4/d;->_decision:I

    if-eqz v4, :cond_9

    if-ne v4, v15, :cond_8

    move v2, v3

    goto :goto_6

    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already resumed"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    sget-object v4, Lh4/d;->h:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v4, v0, v3, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v4

    if-eqz v4, :cond_7

    move v2, v15

    :goto_6
    if-eqz v2, :cond_a

    goto :goto_7

    :cond_a
    if-ne v1, v12, :cond_b

    move v3, v15

    .line 8
    :cond_b
    invoke-static {v0, v13, v3}, Lm1/a;->m(Lh4/v;Lt3/d;Z)V

    goto :goto_7

    .line 9
    :cond_c
    instance-of v0, v14, Lh4/e;

    if-eqz v0, :cond_d

    check-cast v14, Lh4/e;

    invoke-static {v14}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    sget-object v0, Lh4/e;->c:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, v14, v3, v15}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_d

    :goto_7
    return-void

    :cond_d
    const-string v0, "Already resumed, but proposed with update "

    .line 11
    invoke-static {v0, v4}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CancellableContinuation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-static {v1}, Le2/f;->t(Lt3/d;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "){"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1
    iget-object v1, p0, Lh4/d;->_state:Ljava/lang/Object;

    .line 2
    instance-of v2, v1, Lh4/t0;

    if-eqz v2, :cond_0

    const-string v1, "Active"

    goto :goto_0

    :cond_0
    instance-of v1, v1, Lh4/e;

    if-eqz v1, :cond_1

    const-string v1, "Cancelled"

    goto :goto_0

    :cond_1
    const-string v1, "Completed"

    .line 3
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Le2/f;->f(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
