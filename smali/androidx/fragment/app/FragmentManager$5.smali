.class public Landroidx/fragment/app/FragmentManager$5;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroidx/lifecycle/d;


# virtual methods
.method public f(Lz0/h;Landroidx/lifecycle/c$b;)V
    .locals 0

    sget-object p0, Landroidx/lifecycle/c$b;->ON_START:Landroidx/lifecycle/c$b;

    const/4 p1, 0x0

    if-eq p2, p0, :cond_1

    sget-object p0, Landroidx/lifecycle/c$b;->ON_DESTROY:Landroidx/lifecycle/c$b;

    if-eq p2, p0, :cond_0

    return-void

    :cond_0
    throw p1

    .line 1
    :cond_1
    throw p1
.end method
