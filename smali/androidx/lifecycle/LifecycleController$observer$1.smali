.class public final Landroidx/lifecycle/LifecycleController$observer$1;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroidx/lifecycle/d;


# virtual methods
.method public final f(Lz0/h;Landroidx/lifecycle/c$b;)V
    .locals 1

    const-string p0, "source"

    invoke-static {p1, p0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "$noName_1"

    invoke-static {p2, p0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object p0

    check-cast p0, Landroidx/lifecycle/e;

    .line 1
    iget-object p0, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 2
    sget-object p2, Landroidx/lifecycle/c$c;->d:Landroidx/lifecycle/c$c;

    const/4 v0, 0x0

    if-ne p0, p2, :cond_0

    .line 3
    throw v0

    .line 4
    :cond_0
    invoke-interface {p1}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object p0

    check-cast p0, Landroidx/lifecycle/e;

    .line 5
    iget-object p0, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 6
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    throw v0
.end method
