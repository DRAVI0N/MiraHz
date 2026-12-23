.class public Lw0/p;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lw0/p$a;
    }
.end annotation


# instance fields
.field public final a:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lw0/p$a;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lw0/q;


# direct methods
.method public constructor <init>(Lw0/q;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-object p1, p0, Lw0/p;->b:Lw0/q;

    return-void
.end method


# virtual methods
.method public a(Lw0/f;Landroid/os/Bundle;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, p2, v1}, Lw0/p;->a(Lw0/f;Landroid/os/Bundle;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public b(Lw0/f;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v1, v0, Lw0/q;->p:Lw0/n;

    .line 2
    iget-object v1, v1, Lw0/n;->e:Landroid/content/Context;

    .line 3
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 5
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 6
    invoke-virtual {v0, p1, v1}, Lw0/p;->b(Lw0/f;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public c(Lw0/f;Landroid/os/Bundle;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, p2, v1}, Lw0/p;->c(Lw0/f;Landroid/os/Bundle;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public d(Lw0/f;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, v1}, Lw0/p;->d(Lw0/f;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public e(Lw0/f;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, v1}, Lw0/p;->e(Lw0/f;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public f(Lw0/f;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, v1}, Lw0/p;->f(Lw0/f;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public g(Lw0/f;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v1, v0, Lw0/q;->p:Lw0/n;

    .line 2
    iget-object v1, v1, Lw0/n;->e:Landroid/content/Context;

    .line 3
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 5
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 6
    invoke-virtual {v0, p1, v1}, Lw0/p;->g(Lw0/f;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public h(Lw0/f;Landroid/os/Bundle;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, p2, v1}, Lw0/p;->h(Lw0/f;Landroid/os/Bundle;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public i(Lw0/f;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, v1}, Lw0/p;->i(Lw0/f;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public j(Lw0/f;Landroid/os/Bundle;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, p2, v1}, Lw0/p;->j(Lw0/f;Landroid/os/Bundle;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public k(Lw0/f;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, v1}, Lw0/p;->k(Lw0/f;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public l(Lw0/f;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, v1}, Lw0/p;->l(Lw0/f;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public m(Lw0/f;Landroid/view/View;Landroid/os/Bundle;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, p2, p3, v1}, Lw0/p;->m(Lw0/f;Landroid/view/View;Landroid/os/Bundle;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p4, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public n(Lw0/f;Z)V
    .locals 2

    iget-object v0, p0, Lw0/p;->b:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lw0/q;->m:Lw0/p;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, v1}, Lw0/p;->n(Lw0/f;Z)V

    :cond_0
    iget-object p0, p0, Lw0/p;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/p$a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method
