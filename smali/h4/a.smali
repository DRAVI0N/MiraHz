.class public abstract Lh4/a;
.super Lh4/o0;
.source ""

# interfaces
.implements Lt3/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lh4/o0;",
        "Lh4/k0;",
        "Lt3/d<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final e:Lt3/f;


# virtual methods
.method public A()Ljava/lang/String;
    .locals 1

    sget-boolean v0, Lh4/o;->a:Z

    invoke-super {p0}, Lh4/o0;->A()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final D(Ljava/lang/Object;)V
    .locals 0

    instance-of p0, p1, Lh4/l;

    if-eqz p0, :cond_0

    check-cast p1, Lh4/l;

    iget-object p0, p1, Lh4/l;->a:Ljava/lang/Throwable;

    invoke-virtual {p1}, Lh4/l;->a()Z

    :cond_0
    return-void
.end method

.method public J(Ljava/lang/Object;)V
    .locals 0

    invoke-virtual {p0, p1}, Lh4/o0;->n(Ljava/lang/Object;)V

    return-void
.end method

.method public a()Z
    .locals 0

    invoke-super {p0}, Lh4/o0;->a()Z

    move-result p0

    return p0
.end method

.method public final d()Lt3/f;
    .locals 0

    iget-object p0, p0, Lh4/a;->e:Lt3/f;

    return-object p0
.end method

.method public final k(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-static {p1, v0}, Le2/f;->u(Ljava/lang/Object;Lz3/l;)Ljava/lang/Object;

    move-result-object p1

    .line 2
    invoke-virtual {p0, p1}, Lh4/o0;->z(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lh4/p0;->b:Lk1/k;

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lh4/a;->J(Ljava/lang/Object;)V

    return-void
.end method

.method public q()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v0, " was cancelled"

    .line 2
    invoke-static {p0, v0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final x(Ljava/lang/Throwable;)V
    .locals 0

    iget-object p0, p0, Lh4/a;->e:Lt3/f;

    invoke-static {p0, p1}, Lm1/a;->g(Lt3/f;Ljava/lang/Throwable;)V

    return-void
.end method
