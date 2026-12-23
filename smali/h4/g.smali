.class public final Lh4/g;
.super Lh4/m0;
.source ""

# interfaces
.implements Lh4/f;


# instance fields
.field public final h:Lh4/h;


# virtual methods
.method public d(Ljava/lang/Throwable;)Z
    .locals 2

    invoke-virtual {p0}, Lh4/n0;->n()Lh4/o0;

    move-result-object p0

    .line 1
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lh4/o0;->o(Ljava/lang/Object;)Z

    move-result v1

    :goto_0
    return v1
.end method

.method public bridge synthetic e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lh4/g;->m(Ljava/lang/Throwable;)V

    sget-object p0, Lq3/e;->a:Lq3/e;

    return-object p0
.end method

.method public m(Ljava/lang/Throwable;)V
    .locals 0

    iget-object p1, p0, Lh4/g;->h:Lh4/h;

    invoke-virtual {p0}, Lh4/n0;->n()Lh4/o0;

    move-result-object p0

    invoke-interface {p1, p0}, Lh4/h;->c(Lh4/u0;)V

    return-void
.end method
