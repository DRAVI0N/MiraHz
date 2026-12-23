.class public abstract Lh4/n0;
.super Lh4/n;
.source ""

# interfaces
.implements Lh4/x;
.implements Lh4/g0;


# instance fields
.field public g:Lh4/o0;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh4/n;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public b()Lh4/r0;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public c()V
    .locals 4

    invoke-virtual {p0}, Lh4/n0;->n()Lh4/o0;

    move-result-object v0

    .line 1
    :cond_0
    invoke-virtual {v0}, Lh4/o0;->v()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lh4/n0;

    if-eqz v2, :cond_2

    if-eq v1, p0, :cond_1

    goto :goto_0

    :cond_1
    sget-object v2, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v3, Lh4/p0;->g:Lh4/y;

    invoke-virtual {v2, v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_2
    instance-of v0, v1, Lh4/g0;

    if-eqz v0, :cond_3

    check-cast v1, Lh4/g0;

    invoke-interface {v1}, Lh4/g0;->b()Lh4/r0;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lj4/h;->l()Z

    :cond_3
    :goto_0
    return-void
.end method

.method public final n()Lh4/o0;
    .locals 0

    iget-object p0, p0, Lh4/n0;->g:Lh4/o0;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "job"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Le2/f;->f(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[job@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lh4/n0;->n()Lh4/o0;

    move-result-object p0

    invoke-static {p0}, Le2/f;->f(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
