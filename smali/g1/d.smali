.class public Lg1/d;
.super Lw0/b0;
.source ""


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "RestrictedApi"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lw0/b0;-><init>()V

    return-void
.end method

.method public static t(Lg1/h;)Z
    .locals 1

    .line 1
    iget-object p0, p0, Lg1/h;->h:Ljava/util/ArrayList;

    .line 2
    invoke-static {p0}, Lw0/b0;->i(Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    invoke-static {p0}, Lw0/b0;->i(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lw0/b0;->i(Ljava/util/List;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public a(Ljava/lang/Object;Landroid/view/View;)V
    .locals 0

    check-cast p1, Lg1/h;

    invoke-virtual {p1, p2}, Lg1/h;->b(Landroid/view/View;)Lg1/h;

    return-void
.end method

.method public b(Ljava/lang/Object;Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    check-cast p1, Lg1/h;

    if-nez p1, :cond_0

    return-void

    :cond_0
    instance-of v0, p1, Lg1/m;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p1, Lg1/m;

    .line 1
    iget-object v0, p1, Lg1/m;->A:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 2
    invoke-virtual {p1, v1}, Lg1/m;->I(I)Lg1/h;

    move-result-object v2

    invoke-virtual {p0, v2, p2}, Lg1/d;->b(Ljava/lang/Object;Ljava/util/ArrayList;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lg1/d;->t(Lg1/h;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 3
    iget-object p0, p1, Lg1/h;->i:Ljava/util/ArrayList;

    .line 4
    invoke-static {p0}, Lw0/b0;->i(Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p0

    :goto_1
    if-ge v1, p0, :cond_2

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {p1, v0}, Lg1/h;->b(Landroid/view/View;)Lg1/h;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public c(Landroid/view/ViewGroup;Ljava/lang/Object;)V
    .locals 2

    check-cast p2, Lg1/h;

    .line 1
    sget-object p0, Lg1/l;->c:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    sget-object p0, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 2
    invoke-static {p1}, Ll0/u$g;->c(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 3
    sget-object p0, Lg1/l;->c:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Lg1/h;->j()Lg1/h;

    move-result-object p0

    .line 4
    invoke-static {}, Lg1/l;->a()Lr/a;

    move-result-object p2

    const/4 v0, 0x0

    .line 5
    invoke-virtual {p2, p1, v0}, Lr/h;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 6
    check-cast p2, Ljava/util/ArrayList;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg1/h;

    invoke-virtual {v1, p1}, Lg1/h;->u(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lg1/h;->h(Landroid/view/ViewGroup;Z)V

    :cond_1
    const p2, 0x7f0901f0

    .line 7
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg1/g;

    if-nez v1, :cond_2

    .line 8
    invoke-virtual {p1, p2, v0}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    if-eqz p0, :cond_3

    .line 9
    new-instance p2, Lg1/l$a;

    invoke-direct {p2, p0, p1}, Lg1/l$a;-><init>(Lg1/h;Landroid/view/ViewGroup;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    goto :goto_1

    .line 10
    :cond_2
    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public e(Ljava/lang/Object;)Z
    .locals 0

    instance-of p0, p1, Lg1/h;

    return p0
.end method

.method public f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    if-eqz p1, :cond_0

    check-cast p1, Lg1/h;

    invoke-virtual {p1}, Lg1/h;->j()Lg1/h;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public j(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lg1/h;

    check-cast p2, Lg1/h;

    check-cast p3, Lg1/h;

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    new-instance p0, Lg1/m;

    invoke-direct {p0}, Lg1/m;-><init>()V

    invoke-virtual {p0, p1}, Lg1/m;->H(Lg1/h;)Lg1/m;

    invoke-virtual {p0, p2}, Lg1/m;->H(Lg1/h;)Lg1/m;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lg1/m;->J(I)Lg1/m;

    move-object p1, p0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    move-object p1, p2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p3, :cond_4

    new-instance p0, Lg1/m;

    invoke-direct {p0}, Lg1/m;-><init>()V

    if-eqz p1, :cond_3

    invoke-virtual {p0, p1}, Lg1/m;->H(Lg1/h;)Lg1/m;

    :cond_3
    invoke-virtual {p0, p3}, Lg1/m;->H(Lg1/h;)Lg1/m;

    return-object p0

    :cond_4
    return-object p1
.end method

.method public k(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    new-instance p0, Lg1/m;

    invoke-direct {p0}, Lg1/m;-><init>()V

    if-eqz p1, :cond_0

    check-cast p1, Lg1/h;

    invoke-virtual {p0, p1}, Lg1/m;->H(Lg1/h;)Lg1/m;

    :cond_0
    check-cast p2, Lg1/h;

    invoke-virtual {p0, p2}, Lg1/m;->H(Lg1/h;)Lg1/m;

    return-object p0
.end method

.method public l(Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Landroid/view/View;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    check-cast p1, Lg1/h;

    new-instance v0, Lg1/d$b;

    invoke-direct {v0, p0, p2, p3}, Lg1/d$b;-><init>(Lg1/d;Landroid/view/View;Ljava/util/ArrayList;)V

    invoke-virtual {p1, v0}, Lg1/h;->a(Lg1/h$d;)Lg1/h;

    return-void
.end method

.method public m(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    check-cast p1, Lg1/h;

    new-instance p4, Lg1/d$c;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p4

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v6, p6

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lg1/d$c;-><init>(Lg1/d;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V

    invoke-virtual {p1, p4}, Lg1/h;->a(Lg1/h$d;)Lg1/h;

    return-void
.end method

.method public n(Ljava/lang/Object;Landroid/graphics/Rect;)V
    .locals 1

    check-cast p1, Lg1/h;

    new-instance v0, Lg1/d$d;

    invoke-direct {v0, p0, p2}, Lg1/d$d;-><init>(Lg1/d;Landroid/graphics/Rect;)V

    invoke-virtual {p1, v0}, Lg1/h;->A(Lg1/h$c;)V

    return-void
.end method

.method public o(Ljava/lang/Object;Landroid/view/View;)V
    .locals 1

    if-eqz p2, :cond_0

    check-cast p1, Lg1/h;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, p2, v0}, Lw0/b0;->h(Landroid/view/View;Landroid/graphics/Rect;)V

    new-instance p2, Lg1/d$a;

    invoke-direct {p2, p0, v0}, Lg1/d$a;-><init>(Lg1/d;Landroid/graphics/Rect;)V

    invoke-virtual {p1, p2}, Lg1/h;->A(Lg1/h$c;)V

    :cond_0
    return-void
.end method

.method public q(Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Landroid/view/View;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    check-cast p1, Lg1/m;

    .line 1
    iget-object v0, p1, Lg1/h;->i:Ljava/util/ArrayList;

    .line 2
    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-static {v0, v3}, Lw0/b0;->d(Ljava/util/List;Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, p1, p3}, Lg1/d;->b(Ljava/lang/Object;Ljava/util/ArrayList;)V

    return-void
.end method

.method public r(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    check-cast p1, Lg1/m;

    if-eqz p1, :cond_0

    .line 1
    iget-object v0, p1, Lg1/h;->i:Ljava/util/ArrayList;

    .line 2
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 3
    iget-object v0, p1, Lg1/h;->i:Ljava/util/ArrayList;

    .line 4
    invoke-interface {v0, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0, p1, p2, p3}, Lg1/d;->u(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_0
    return-void
.end method

.method public s(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p0, Lg1/m;

    invoke-direct {p0}, Lg1/m;-><init>()V

    check-cast p1, Lg1/h;

    invoke-virtual {p0, p1}, Lg1/m;->H(Lg1/h;)Lg1/m;

    return-object p0
.end method

.method public u(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    check-cast p1, Lg1/h;

    instance-of v0, p1, Lg1/m;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Lg1/m;

    .line 1
    iget-object v0, p1, Lg1/m;->A:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 2
    invoke-virtual {p1, v1}, Lg1/m;->I(I)Lg1/h;

    move-result-object v2

    invoke-virtual {p0, v2, p2, p3}, Lg1/d;->u(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lg1/d;->t(Lg1/h;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 3
    iget-object p0, p1, Lg1/h;->i:Ljava/util/ArrayList;

    .line 4
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v0, v2, :cond_3

    invoke-interface {p0, p2}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_3

    if-nez p3, :cond_1

    move p0, v1

    goto :goto_1

    :cond_1
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p0

    :goto_1
    if-ge v1, p0, :cond_2

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {p1, v0}, Lg1/h;->b(Landroid/view/View;)Lg1/h;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p0

    :goto_2
    add-int/lit8 p0, p0, -0x1

    if-ltz p0, :cond_3

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Lg1/h;->w(Landroid/view/View;)Lg1/h;

    goto :goto_2

    :cond_3
    return-void
.end method
