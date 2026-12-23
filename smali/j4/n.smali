.class public Lj4/n;
.super Lh4/a;
.source ""

# interfaces
.implements Lv3/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lh4/a<",
        "TT;>;",
        "Lv3/d;"
    }
.end annotation


# instance fields
.field public final f:Lt3/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt3/d<",
            "TT;>;"
        }
    .end annotation
.end field


# virtual methods
.method public J(Ljava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Lj4/n;->f:Lt3/d;

    invoke-static {p1, p0}, Le2/f;->o(Ljava/lang/Object;Lt3/d;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, p1}, Lt3/d;->k(Ljava/lang/Object;)V

    return-void
.end method

.method public final g()Lv3/d;
    .locals 1

    iget-object p0, p0, Lj4/n;->f:Lt3/d;

    instance-of v0, p0, Lv3/d;

    if-eqz v0, :cond_0

    check-cast p0, Lv3/d;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public n(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lj4/n;->f:Lt3/d;

    invoke-static {v0}, Le2/f;->i(Lt3/d;)Lt3/d;

    move-result-object v0

    iget-object p0, p0, Lj4/n;->f:Lt3/d;

    invoke-static {p1, p0}, Le2/f;->o(Ljava/lang/Object;Lt3/d;)Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const/4 v1, 0x2

    invoke-static {v0, p0, p1, v1}, Lj4/e;->b(Lt3/d;Ljava/lang/Object;Lz3/l;I)V

    return-void
.end method

.method public final y()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
