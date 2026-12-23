.class public Landroidx/fragment/app/k;
.super Ljava/lang/Object;
.source ""


# instance fields
.field public final a:Lw0/p;

.field public final b:Ls/e;

.field public final c:Lw0/f;

.field public d:Z

.field public e:I


# direct methods
.method public constructor <init>(Lw0/p;Ls/e;Ljava/lang/ClassLoader;Lw0/m;Lw0/w;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/k;->d:Z

    const/4 v0, -0x1

    iput v0, p0, Landroidx/fragment/app/k;->e:I

    iput-object p1, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iput-object p2, p0, Landroidx/fragment/app/k;->b:Ls/e;

    .line 1
    iget-object p1, p5, Lw0/w;->d:Ljava/lang/String;

    invoke-virtual {p4, p3, p1}, Lw0/m;->a(Ljava/lang/ClassLoader;Ljava/lang/String;)Lw0/f;

    move-result-object p1

    iget-object p2, p5, Lw0/w;->m:Landroid/os/Bundle;

    if-eqz p2, :cond_0

    invoke-virtual {p2, p3}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    :cond_0
    iget-object p2, p5, Lw0/w;->m:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Lw0/f;->X(Landroid/os/Bundle;)V

    iget-object p2, p5, Lw0/w;->e:Ljava/lang/String;

    iput-object p2, p1, Lw0/f;->i:Ljava/lang/String;

    iget-boolean p2, p5, Lw0/w;->f:Z

    iput-boolean p2, p1, Lw0/f;->q:Z

    const/4 p2, 0x1

    iput-boolean p2, p1, Lw0/f;->s:Z

    iget p2, p5, Lw0/w;->g:I

    iput p2, p1, Lw0/f;->z:I

    iget p2, p5, Lw0/w;->h:I

    iput p2, p1, Lw0/f;->A:I

    iget-object p2, p5, Lw0/w;->i:Ljava/lang/String;

    iput-object p2, p1, Lw0/f;->B:Ljava/lang/String;

    iget-boolean p2, p5, Lw0/w;->j:Z

    iput-boolean p2, p1, Lw0/f;->E:Z

    iget-boolean p2, p5, Lw0/w;->k:Z

    iput-boolean p2, p1, Lw0/f;->p:Z

    iget-boolean p2, p5, Lw0/w;->l:Z

    iput-boolean p2, p1, Lw0/f;->D:Z

    iget-boolean p2, p5, Lw0/w;->n:Z

    iput-boolean p2, p1, Lw0/f;->C:Z

    invoke-static {}, Landroidx/lifecycle/c$c;->values()[Landroidx/lifecycle/c$c;

    move-result-object p2

    iget p3, p5, Lw0/w;->o:I

    aget-object p2, p2, p3

    iput-object p2, p1, Lw0/f;->Q:Landroidx/lifecycle/c$c;

    iget-object p2, p5, Lw0/w;->p:Landroid/os/Bundle;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    :goto_0
    iput-object p2, p1, Lw0/f;->e:Landroid/os/Bundle;

    .line 2
    iput-object p1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    const/4 p0, 0x2

    invoke-static {p0}, Lw0/q;->K(I)Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Instantiated fragment "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FragmentManager"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void
.end method

.method public constructor <init>(Lw0/p;Ls/e;Lw0/f;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/k;->d:Z

    const/4 v0, -0x1

    iput v0, p0, Landroidx/fragment/app/k;->e:I

    iput-object p1, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iput-object p2, p0, Landroidx/fragment/app/k;->b:Ls/e;

    iput-object p3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    return-void
.end method

.method public constructor <init>(Lw0/p;Ls/e;Lw0/f;Lw0/w;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/k;->d:Z

    const/4 v1, -0x1

    iput v1, p0, Landroidx/fragment/app/k;->e:I

    iput-object p1, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iput-object p2, p0, Landroidx/fragment/app/k;->b:Ls/e;

    iput-object p3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    const/4 p0, 0x0

    iput-object p0, p3, Lw0/f;->f:Landroid/util/SparseArray;

    iput-object p0, p3, Lw0/f;->g:Landroid/os/Bundle;

    iput v0, p3, Lw0/f;->u:I

    iput-boolean v0, p3, Lw0/f;->r:Z

    iput-boolean v0, p3, Lw0/f;->o:Z

    iget-object p1, p3, Lw0/f;->k:Lw0/f;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lw0/f;->i:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object p1, p0

    :goto_0
    iput-object p1, p3, Lw0/f;->l:Ljava/lang/String;

    iput-object p0, p3, Lw0/f;->k:Lw0/f;

    iget-object p0, p4, Lw0/w;->p:Landroid/os/Bundle;

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    :goto_1
    iput-object p0, p3, Lw0/f;->e:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 7

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v1

    const-string v2, "FragmentManager"

    if-eqz v1, :cond_0

    const-string v1, "moveto ACTIVITY_CREATED: "

    invoke-static {v1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v3, v1, Lw0/f;->e:Landroid/os/Bundle;

    .line 1
    iget-object v4, v1, Lw0/f;->x:Lw0/q;

    invoke-virtual {v4}, Lw0/q;->Q()V

    iput v0, v1, Lw0/f;->d:I

    const/4 v4, 0x0

    iput-boolean v4, v1, Lw0/f;->G:Z

    invoke-virtual {v1, v3}, Lw0/f;->A(Landroid/os/Bundle;)V

    iget-boolean v3, v1, Lw0/f;->G:Z

    const-string v5, "Fragment "

    if-eqz v3, :cond_6

    .line 2
    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "moveto RESTORE_VIEW_STATE: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, v1, Lw0/f;->I:Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    iget-object v3, v1, Lw0/f;->e:Landroid/os/Bundle;

    .line 3
    iget-object v6, v1, Lw0/f;->f:Landroid/util/SparseArray;

    if-eqz v6, :cond_2

    invoke-virtual {v0, v6}, Landroid/view/View;->restoreHierarchyState(Landroid/util/SparseArray;)V

    iput-object v2, v1, Lw0/f;->f:Landroid/util/SparseArray;

    :cond_2
    iget-object v0, v1, Lw0/f;->I:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-object v0, v1, Lw0/f;->S:Lw0/c0;

    iget-object v6, v1, Lw0/f;->g:Landroid/os/Bundle;

    .line 4
    iget-object v0, v0, Lw0/c0;->f:Ld1/a;

    invoke-virtual {v0, v6}, Ld1/a;->a(Landroid/os/Bundle;)V

    .line 5
    iput-object v2, v1, Lw0/f;->g:Landroid/os/Bundle;

    :cond_3
    iput-boolean v4, v1, Lw0/f;->G:Z

    invoke-virtual {v1, v3}, Lw0/f;->O(Landroid/os/Bundle;)V

    iget-boolean v0, v1, Lw0/f;->G:Z

    if-eqz v0, :cond_4

    iget-object v0, v1, Lw0/f;->I:Landroid/view/View;

    if-eqz v0, :cond_5

    iget-object v0, v1, Lw0/f;->S:Lw0/c0;

    sget-object v3, Landroidx/lifecycle/c$b;->ON_CREATE:Landroidx/lifecycle/c$b;

    invoke-virtual {v0, v3}, Lw0/c0;->b(Landroidx/lifecycle/c$b;)V

    goto :goto_0

    :cond_4
    new-instance p0, Lw0/g0;

    const-string v0, " did not call through to super.onViewStateRestored()"

    invoke-static {v5, v1, v0}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lw0/g0;-><init>(Ljava/lang/String;)V

    throw p0

    .line 6
    :cond_5
    :goto_0
    iput-object v2, v1, Lw0/f;->e:Landroid/os/Bundle;

    .line 7
    iget-object v0, v1, Lw0/f;->x:Lw0/q;

    .line 8
    iput-boolean v4, v0, Lw0/q;->A:Z

    iput-boolean v4, v0, Lw0/q;->B:Z

    iget-object v1, v0, Lw0/q;->H:Lw0/t;

    .line 9
    iput-boolean v4, v1, Lw0/t;->h:Z

    const/4 v1, 0x4

    .line 10
    invoke-virtual {v0, v1}, Lw0/q;->u(I)V

    .line 11
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, p0, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v0, p0, v1, v4}, Lw0/p;->a(Lw0/f;Landroid/os/Bundle;Z)V

    return-void

    .line 12
    :cond_6
    new-instance p0, Lw0/g0;

    const-string v0, " did not call through to super.onActivityCreated()"

    invoke-static {v5, v1, v0}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lw0/g0;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public b()V
    .locals 7

    iget-object v0, p0, Landroidx/fragment/app/k;->b:Ls/e;

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1
    iget-object v2, v1, Lw0/f;->H:Landroid/view/ViewGroup;

    const/4 v3, -0x1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v4, v0, Ls/e;->a:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    add-int/lit8 v4, v1, -0x1

    :goto_0
    if-ltz v4, :cond_2

    iget-object v5, v0, Ls/e;->a:Ljava/lang/Object;

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lw0/f;

    iget-object v6, v5, Lw0/f;->H:Landroid/view/ViewGroup;

    if-ne v6, v2, :cond_1

    iget-object v5, v5, Lw0/f;->I:Landroid/view/View;

    if-eqz v5, :cond_1

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    add-int/lit8 v3, v0, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    iget-object v4, v0, Ls/e;->a:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_3

    iget-object v4, v0, Ls/e;->a:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw0/f;

    iget-object v5, v4, Lw0/f;->H:Landroid/view/ViewGroup;

    if-ne v5, v2, :cond_2

    iget-object v4, v4, Lw0/f;->I:Landroid/view/View;

    if-eqz v4, :cond_2

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    .line 2
    :cond_3
    :goto_1
    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, p0, Lw0/f;->H:Landroid/view/ViewGroup;

    iget-object p0, p0, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v0, p0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public c()V
    .locals 6

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "moveto ATTACHED: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v0, Lw0/f;->k:Lw0/f;

    const-string v2, " that does not belong to this FragmentManager!"

    const-string v3, " declared target fragment "

    const/4 v4, 0x0

    const-string v5, "Fragment "

    if-eqz v1, :cond_2

    iget-object v0, p0, Landroidx/fragment/app/k;->b:Ls/e;

    iget-object v1, v1, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ls/e;->k(Ljava/lang/String;)Landroidx/fragment/app/k;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v1, Lw0/f;->k:Lw0/f;

    iget-object v2, v2, Lw0/f;->i:Ljava/lang/String;

    iput-object v2, v1, Lw0/f;->l:Ljava/lang/String;

    iput-object v4, v1, Lw0/f;->k:Lw0/f;

    move-object v4, v0

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {v5}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object p0, p0, Lw0/f;->k:Lw0/f;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v0, Lw0/f;->l:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v1, p0, Landroidx/fragment/app/k;->b:Ls/e;

    invoke-virtual {v1, v0}, Ls/e;->k(Ljava/lang/String;)Landroidx/fragment/app/k;

    move-result-object v4

    if-eqz v4, :cond_3

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {v5}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object p0, p0, Lw0/f;->l:Ljava/lang/String;

    invoke-static {v1, p0, v2}, Ls/b;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    :goto_0
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroidx/fragment/app/k;->k()V

    :cond_5
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v0, Lw0/f;->v:Lw0/q;

    .line 1
    iget-object v2, v1, Lw0/q;->p:Lw0/n;

    .line 2
    iput-object v2, v0, Lw0/f;->w:Lw0/n;

    .line 3
    iget-object v1, v1, Lw0/q;->r:Lw0/f;

    .line 4
    iput-object v1, v0, Lw0/f;->y:Lw0/f;

    iget-object v1, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lw0/p;->g(Lw0/f;Z)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 5
    iget-object v1, v0, Lw0/f;->W:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lw0/f$d;

    invoke-virtual {v3}, Lw0/f$d;->a()V

    goto :goto_1

    :cond_6
    iget-object v1, v0, Lw0/f;->W:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v0, Lw0/f;->x:Lw0/q;

    iget-object v3, v0, Lw0/f;->w:Lw0/n;

    invoke-virtual {v0}, Lw0/f;->e()Lw0/j;

    move-result-object v4

    invoke-virtual {v1, v3, v4, v0}, Lw0/q;->b(Lw0/n;Lw0/j;Lw0/f;)V

    iput v2, v0, Lw0/f;->d:I

    iput-boolean v2, v0, Lw0/f;->G:Z

    iget-object v1, v0, Lw0/f;->w:Lw0/n;

    .line 6
    iget-object v1, v1, Lw0/n;->e:Landroid/content/Context;

    .line 7
    invoke-virtual {v0, v1}, Lw0/f;->C(Landroid/content/Context;)V

    iget-boolean v1, v0, Lw0/f;->G:Z

    if-eqz v1, :cond_8

    iget-object v1, v0, Lw0/f;->v:Lw0/q;

    .line 8
    iget-object v3, v1, Lw0/q;->n:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw0/u;

    invoke-interface {v4, v1, v0}, Lw0/u;->b(Lw0/q;Lw0/f;)V

    goto :goto_2

    .line 9
    :cond_7
    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    .line 10
    iput-boolean v2, v0, Lw0/q;->A:Z

    iput-boolean v2, v0, Lw0/q;->B:Z

    iget-object v1, v0, Lw0/q;->H:Lw0/t;

    .line 11
    iput-boolean v2, v1, Lw0/t;->h:Z

    .line 12
    invoke-virtual {v0, v2}, Lw0/q;->u(I)V

    .line 13
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, p0, v2}, Lw0/p;->b(Lw0/f;Z)V

    return-void

    .line 14
    :cond_8
    new-instance p0, Lw0/g0;

    const-string v1, " did not call through to super.onAttach()"

    invoke-static {v5, v0, v1}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lw0/g0;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public d()I
    .locals 13

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v0, Lw0/f;->v:Lw0/q;

    if-nez v1, :cond_0

    iget p0, v0, Lw0/f;->d:I

    return p0

    :cond_0
    iget v1, p0, Landroidx/fragment/app/k;->e:I

    iget-object v0, v0, Lw0/f;->Q:Landroidx/lifecycle/c$c;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x5

    const/4 v4, 0x3

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v0, v7, :cond_3

    if-eq v0, v6, :cond_2

    if-eq v0, v4, :cond_1

    if-eq v0, v5, :cond_4

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_2
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_4
    :goto_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v8, v0, Lw0/f;->q:Z

    if-eqz v8, :cond_7

    iget-boolean v8, v0, Lw0/f;->r:Z

    if-eqz v8, :cond_5

    iget v0, p0, Landroidx/fragment/app/k;->e:I

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_7

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_1

    :cond_5
    iget v8, p0, Landroidx/fragment/app/k;->e:I

    if-ge v8, v5, :cond_6

    iget v0, v0, Lw0/f;->d:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_1

    :cond_6
    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_7
    :goto_1
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v0, v0, Lw0/f;->o:Z

    if-nez v0, :cond_8

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_8
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v8, v0, Lw0/f;->H:Landroid/view/ViewGroup;

    const/4 v9, 0x0

    if-eqz v8, :cond_e

    invoke-virtual {v0}, Lw0/f;->p()Lw0/q;

    move-result-object v0

    .line 1
    invoke-virtual {v0}, Lw0/q;->I()Lw0/f0;

    move-result-object v0

    invoke-static {v8, v0}, Landroidx/fragment/app/l;->g(Landroid/view/ViewGroup;Lw0/f0;)Landroidx/fragment/app/l;

    move-result-object v0

    .line 2
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    iget-object v8, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 4
    invoke-virtual {v0, v8}, Landroidx/fragment/app/l;->d(Lw0/f;)Landroidx/fragment/app/l$d;

    move-result-object v8

    if-eqz v8, :cond_9

    .line 5
    iget-object v8, v8, Landroidx/fragment/app/l$d;->b:Landroidx/fragment/app/l$d$b;

    goto :goto_2

    :cond_9
    move-object v8, v9

    .line 6
    :goto_2
    iget-object v10, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 7
    iget-object v0, v0, Landroidx/fragment/app/l;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/fragment/app/l$d;

    .line 8
    iget-object v12, v11, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 9
    invoke-virtual {v12, v10}, Lw0/f;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 10
    iget-boolean v12, v11, Landroidx/fragment/app/l$d;->f:Z

    if-nez v12, :cond_a

    move-object v9, v11

    :cond_b
    if-eqz v9, :cond_d

    if-eqz v8, :cond_c

    .line 11
    sget-object v0, Landroidx/fragment/app/l$d$b;->d:Landroidx/fragment/app/l$d$b;

    if-ne v8, v0, :cond_d

    .line 12
    :cond_c
    iget-object v0, v9, Landroidx/fragment/app/l$d;->b:Landroidx/fragment/app/l$d$b;

    move-object v9, v0

    goto :goto_3

    :cond_d
    move-object v9, v8

    .line 13
    :cond_e
    :goto_3
    sget-object v0, Landroidx/fragment/app/l$d$b;->e:Landroidx/fragment/app/l$d$b;

    if-ne v9, v0, :cond_f

    const/4 v0, 0x6

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_4

    :cond_f
    sget-object v0, Landroidx/fragment/app/l$d$b;->f:Landroidx/fragment/app/l$d$b;

    if-ne v9, v0, :cond_10

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_4

    :cond_10
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v4, v0, Lw0/f;->p:Z

    if-eqz v4, :cond_12

    invoke-virtual {v0}, Lw0/f;->z()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_4

    :cond_11
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_12
    :goto_4
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v2, v0, Lw0/f;->J:Z

    if-eqz v2, :cond_13

    iget v0, v0, Lw0/f;->d:I

    if-ge v0, v3, :cond_13

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_13
    invoke-static {v6}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "computeExpectedState() of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FragmentManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_14
    return v1
.end method

.method public e()V
    .locals 6

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "moveto CREATED: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v1, v0, Lw0/f;->O:Z

    const/4 v2, 0x1

    if-nez v1, :cond_2

    iget-object v1, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object v3, v0, Lw0/f;->e:Landroid/os/Bundle;

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v3, v4}, Lw0/p;->h(Lw0/f;Landroid/os/Bundle;Z)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v0, Lw0/f;->e:Landroid/os/Bundle;

    .line 1
    iget-object v3, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v3}, Lw0/q;->Q()V

    iput v2, v0, Lw0/f;->d:I

    iput-boolean v4, v0, Lw0/f;->G:Z

    iget-object v3, v0, Lw0/f;->R:Landroidx/lifecycle/e;

    new-instance v5, Landroidx/fragment/app/Fragment$5;

    invoke-direct {v5, v0}, Landroidx/fragment/app/Fragment$5;-><init>(Lw0/f;)V

    invoke-virtual {v3, v5}, Landroidx/lifecycle/e;->a(Lz0/g;)V

    iget-object v3, v0, Lw0/f;->V:Ld1/a;

    invoke-virtual {v3, v1}, Ld1/a;->a(Landroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Lw0/f;->D(Landroid/os/Bundle;)V

    iput-boolean v2, v0, Lw0/f;->O:Z

    iget-boolean v1, v0, Lw0/f;->G:Z

    if-eqz v1, :cond_1

    iget-object v0, v0, Lw0/f;->R:Landroidx/lifecycle/e;

    sget-object v1, Landroidx/lifecycle/c$b;->ON_CREATE:Landroidx/lifecycle/c$b;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    .line 2
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, p0, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v0, p0, v1, v4}, Lw0/p;->c(Lw0/f;Landroid/os/Bundle;Z)V

    goto :goto_0

    .line 3
    :cond_1
    new-instance p0, Lw0/g0;

    const-string v1, "Fragment "

    const-string v2, " did not call through to super.onCreate()"

    invoke-static {v1, v0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lw0/g0;-><init>(Ljava/lang/String;)V

    throw p0

    .line 4
    :cond_2
    iget-object v1, v0, Lw0/f;->e:Landroid/os/Bundle;

    if-eqz v1, :cond_3

    const-string v3, "android:support:fragments"

    .line 5
    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v3, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v3, v1}, Lw0/q;->W(Landroid/os/Parcelable;)V

    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0}, Lw0/q;->j()V

    .line 6
    :cond_3
    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput v2, p0, Lw0/f;->d:I

    :goto_0
    return-void
.end method

.method public f()V
    .locals 8

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v0, v0, Lw0/f;->q:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    const-string v1, "FragmentManager"

    if-eqz v0, :cond_1

    const-string v0, "moveto CREATE_VIEW: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v0, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v0, v2}, Lw0/f;->Q(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v4, v3, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v4, :cond_2

    move-object v2, v4

    goto/16 :goto_1

    :cond_2
    iget v4, v3, Lw0/f;->A:I

    if-eqz v4, :cond_6

    const/4 v2, -0x1

    if-eq v4, v2, :cond_5

    iget-object v2, v3, Lw0/f;->v:Lw0/q;

    .line 1
    iget-object v2, v2, Lw0/q;->q:Lw0/j;

    .line 2
    invoke-virtual {v2, v4}, Lw0/j;->f(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_4

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v4, v3, Lw0/f;->s:Z

    if-eqz v4, :cond_3

    goto/16 :goto_1

    :cond_3
    :try_start_0
    invoke-virtual {v3}, Lw0/f;->s()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget v1, v1, Lw0/f;->A:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "unknown"

    :goto_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "No view found for id 0x"

    invoke-static {v2}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget v3, v3, Lw0/f;->A:I

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") for fragment "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    instance-of v3, v2, Lw0/k;

    if-nez v3, :cond_6

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    sget-object v4, Lx0/b;->a:Lx0/b;

    const-string v4, "fragment"

    .line 3
    invoke-static {v3, v4}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Lx0/c;

    const/4 v5, 0x1

    invoke-direct {v4, v3, v2, v5}, Lx0/c;-><init>(Lw0/f;Landroid/view/ViewGroup;I)V

    sget-object v5, Lx0/b;->a:Lx0/b;

    invoke-static {v4}, Lx0/b;->c(Lx0/h;)V

    invoke-static {v3}, Lx0/b;->a(Lw0/f;)Lx0/b$c;

    move-result-object v5

    .line 4
    iget-object v6, v5, Lx0/b$c;->a:Ljava/util/Set;

    .line 5
    sget-object v7, Lx0/b$a;->k:Lx0/b$a;

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-class v6, Lx0/c;

    invoke-static {v5, v3, v6}, Lx0/b;->f(Lx0/b$c;Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-static {v5, v4}, Lx0/b;->b(Lx0/b$c;Lx0/h;)V

    goto :goto_1

    .line 6
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Cannot create fragment "

    invoke-static {v1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " for a container view with no id"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_1
    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput-object v2, v3, Lw0/f;->H:Landroid/view/ViewGroup;

    iget-object v4, v3, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v3, v0, v2, v4}, Lw0/f;->P(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    const/4 v3, 0x2

    if-eqz v0, :cond_b

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v5, v0, Lw0/f;->I:Landroid/view/View;

    const v6, 0x7f0900d3

    invoke-virtual {v5, v6, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    if-eqz v2, :cond_7

    invoke-virtual {p0}, Landroidx/fragment/app/k;->b()V

    :cond_7
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v2, v0, Lw0/f;->C:Z

    if-eqz v2, :cond_8

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_8
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    sget-object v2, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 7
    invoke-static {v0}, Ll0/u$g;->b(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 8
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    .line 9
    invoke-static {v0}, Ll0/u$h;->c(Landroid/view/View;)V

    goto :goto_2

    .line 10
    :cond_9
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    new-instance v2, Landroidx/fragment/app/k$a;

    invoke-direct {v2, p0, v0}, Landroidx/fragment/app/k$a;-><init>(Landroidx/fragment/app/k;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :goto_2
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 11
    iget-object v2, v0, Lw0/f;->I:Landroid/view/View;

    iget-object v5, v0, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v0, v2, v5}, Lw0/f;->N(Landroid/view/View;Landroid/os/Bundle;)V

    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    .line 12
    invoke-virtual {v0, v3}, Lw0/q;->u(I)V

    .line 13
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v5, v2, Lw0/f;->I:Landroid/view/View;

    iget-object v6, v2, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v0, v2, v5, v6, v4}, Lw0/p;->m(Lw0/f;Landroid/view/View;Landroid/os/Bundle;Z)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v2, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v2

    iget-object v4, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 14
    invoke-virtual {v4}, Lw0/f;->f()Lw0/f$b;

    move-result-object v4

    iput v2, v4, Lw0/f$b;->l:F

    .line 15
    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v4, v2, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v4, :cond_b

    if-nez v0, :cond_b

    iget-object v0, v2, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 16
    invoke-virtual {v2}, Lw0/f;->f()Lw0/f$b;

    move-result-object v2

    iput-object v0, v2, Lw0/f$b;->m:Landroid/view/View;

    .line 17
    invoke-static {v3}, Lw0/q;->K(I)Z

    move-result v2

    if-eqz v2, :cond_a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "requestFocus: Saved focused view "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for Fragment "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_b
    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput v3, p0, Lw0/f;->d:I

    return-void
.end method

.method public g()V
    .locals 6

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "movefrom CREATED: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v1, v0, Lw0/f;->p:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lw0/f;->z()Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v4, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, p0, Landroidx/fragment/app/k;->b:Ls/e;

    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v5, v5, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v4, v5, v1}, Ls/e;->q(Ljava/lang/String;Lw0/w;)Lw0/w;

    :cond_2
    if-nez v0, :cond_4

    iget-object v4, p0, Landroidx/fragment/app/k;->b:Ls/e;

    .line 1
    iget-object v4, v4, Ls/e;->d:Ljava/lang/Object;

    check-cast v4, Lw0/t;

    .line 2
    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v4, v5}, Lw0/t;->f(Lw0/f;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    move v4, v3

    goto :goto_2

    :cond_4
    :goto_1
    move v4, v2

    :goto_2
    if-eqz v4, :cond_c

    iget-object v4, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v4, v4, Lw0/f;->w:Lw0/n;

    instance-of v5, v4, Lz0/s;

    if-eqz v5, :cond_5

    iget-object v4, p0, Landroidx/fragment/app/k;->b:Ls/e;

    .line 3
    iget-object v4, v4, Ls/e;->d:Ljava/lang/Object;

    check-cast v4, Lw0/t;

    .line 4
    iget-boolean v4, v4, Lw0/t;->g:Z

    goto :goto_3

    .line 5
    :cond_5
    iget-object v4, v4, Lw0/n;->e:Landroid/content/Context;

    .line 6
    instance-of v5, v4, Landroid/app/Activity;

    if-eqz v5, :cond_6

    check-cast v4, Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v4

    xor-int/2addr v4, v2

    goto :goto_3

    :cond_6
    move v4, v2

    :goto_3
    if-eqz v0, :cond_7

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_7
    if-eqz v4, :cond_8

    :goto_4
    iget-object v0, p0, Landroidx/fragment/app/k;->b:Ls/e;

    .line 7
    iget-object v0, v0, Ls/e;->d:Ljava/lang/Object;

    check-cast v0, Lw0/t;

    .line 8
    iget-object v4, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v4}, Lw0/t;->c(Lw0/f;)V

    :cond_8
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 9
    iget-object v4, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v4}, Lw0/q;->l()V

    iget-object v4, v0, Lw0/f;->R:Landroidx/lifecycle/e;

    sget-object v5, Landroidx/lifecycle/c$b;->ON_DESTROY:Landroidx/lifecycle/c$b;

    invoke-virtual {v4, v5}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    iput v3, v0, Lw0/f;->d:I

    iput-boolean v3, v0, Lw0/f;->G:Z

    iput-boolean v3, v0, Lw0/f;->O:Z

    .line 10
    iput-boolean v2, v0, Lw0/f;->G:Z

    .line 11
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v2, v3}, Lw0/p;->d(Lw0/f;Z)V

    iget-object v0, p0, Landroidx/fragment/app/k;->b:Ls/e;

    invoke-virtual {v0}, Ls/e;->h()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/k;

    if-eqz v2, :cond_9

    .line 12
    iget-object v2, v2, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 13
    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v3, v3, Lw0/f;->i:Ljava/lang/String;

    iget-object v4, v2, Lw0/f;->l:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput-object v3, v2, Lw0/f;->k:Lw0/f;

    iput-object v1, v2, Lw0/f;->l:Ljava/lang/String;

    goto :goto_5

    :cond_a
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v0, Lw0/f;->l:Ljava/lang/String;

    if-eqz v1, :cond_b

    iget-object v2, p0, Landroidx/fragment/app/k;->b:Ls/e;

    invoke-virtual {v2, v1}, Ls/e;->f(Ljava/lang/String;)Lw0/f;

    move-result-object v1

    iput-object v1, v0, Lw0/f;->k:Lw0/f;

    :cond_b
    iget-object v0, p0, Landroidx/fragment/app/k;->b:Ls/e;

    invoke-virtual {v0, p0}, Ls/e;->n(Landroidx/fragment/app/k;)V

    goto :goto_6

    :cond_c
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->l:Ljava/lang/String;

    if-eqz v0, :cond_d

    iget-object v1, p0, Landroidx/fragment/app/k;->b:Ls/e;

    invoke-virtual {v1, v0}, Ls/e;->f(Ljava/lang/String;)Lw0/f;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-boolean v1, v0, Lw0/f;->E:Z

    if-eqz v1, :cond_d

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput-object v0, v1, Lw0/f;->k:Lw0/f;

    :cond_d
    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput v3, p0, Lw0/f;->d:I

    :goto_6
    return-void
.end method

.method public h()V
    .locals 6

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "movefrom CREATE_VIEW: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v0, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 1
    iget-object v1, v0, Lw0/f;->x:Lw0/q;

    const/4 v2, 0x1

    .line 2
    invoke-virtual {v1, v2}, Lw0/q;->u(I)V

    .line 3
    iget-object v1, v0, Lw0/f;->I:Landroid/view/View;

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    iget-object v1, v0, Lw0/f;->S:Lw0/c0;

    .line 4
    invoke-virtual {v1}, Lw0/c0;->e()V

    iget-object v1, v1, Lw0/c0;->e:Landroidx/lifecycle/e;

    .line 5
    iget-object v1, v1, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 6
    sget-object v4, Landroidx/lifecycle/c$c;->f:Landroidx/lifecycle/c$c;

    .line 7
    invoke-virtual {v1, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-ltz v1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    if-eqz v1, :cond_3

    .line 8
    iget-object v1, v0, Lw0/f;->S:Lw0/c0;

    sget-object v4, Landroidx/lifecycle/c$b;->ON_DESTROY:Landroidx/lifecycle/c$b;

    invoke-virtual {v1, v4}, Lw0/c0;->b(Landroidx/lifecycle/c$b;)V

    :cond_3
    iput v2, v0, Lw0/f;->d:I

    iput-boolean v3, v0, Lw0/f;->G:Z

    invoke-virtual {v0}, Lw0/f;->F()V

    iget-boolean v1, v0, Lw0/f;->G:Z

    if-eqz v1, :cond_5

    invoke-static {v0}, La1/a;->b(Lz0/h;)La1/a;

    move-result-object v1

    check-cast v1, La1/b;

    .line 9
    iget-object v1, v1, La1/b;->b:La1/b$b;

    .line 10
    iget-object v2, v1, La1/b$b;->c:Lr/i;

    invoke-virtual {v2}, Lr/i;->g()I

    move-result v2

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_4

    iget-object v5, v1, La1/b$b;->c:Lr/i;

    invoke-virtual {v5, v4}, Lr/i;->h(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La1/b$a;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 11
    :cond_4
    iput-boolean v3, v0, Lw0/f;->t:Z

    .line 12
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1, v3}, Lw0/p;->n(Lw0/f;Z)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    const/4 v1, 0x0

    iput-object v1, v0, Lw0/f;->H:Landroid/view/ViewGroup;

    iput-object v1, v0, Lw0/f;->I:Landroid/view/View;

    iput-object v1, v0, Lw0/f;->S:Lw0/c0;

    iget-object v0, v0, Lw0/f;->T:Lz0/k;

    invoke-virtual {v0, v1}, Lz0/k;->i(Ljava/lang/Object;)V

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput-boolean v3, p0, Lw0/f;->r:Z

    return-void

    .line 13
    :cond_5
    new-instance p0, Lw0/g0;

    const-string v1, "Fragment "

    const-string v2, " did not call through to super.onDestroyView()"

    invoke-static {v1, v0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lw0/g0;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public i()V
    .locals 8

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v1

    const-string v2, "FragmentManager"

    if-eqz v1, :cond_0

    const-string v1, "movefrom ATTACHED: "

    invoke-static {v1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    const/4 v3, -0x1

    .line 1
    iput v3, v1, Lw0/f;->d:I

    const/4 v4, 0x0

    iput-boolean v4, v1, Lw0/f;->G:Z

    invoke-virtual {v1}, Lw0/f;->G()V

    const/4 v5, 0x0

    iput-object v5, v1, Lw0/f;->N:Landroid/view/LayoutInflater;

    iget-boolean v6, v1, Lw0/f;->G:Z

    if-eqz v6, :cond_6

    iget-object v6, v1, Lw0/f;->x:Lw0/q;

    .line 2
    iget-boolean v7, v6, Lw0/q;->C:Z

    if-nez v7, :cond_1

    .line 3
    invoke-virtual {v6}, Lw0/q;->l()V

    new-instance v6, Lw0/r;

    invoke-direct {v6}, Lw0/r;-><init>()V

    iput-object v6, v1, Lw0/f;->x:Lw0/q;

    .line 4
    :cond_1
    iget-object v1, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v1, v6, v4}, Lw0/p;->e(Lw0/f;Z)V

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput v3, v1, Lw0/f;->d:I

    iput-object v5, v1, Lw0/f;->w:Lw0/n;

    iput-object v5, v1, Lw0/f;->y:Lw0/f;

    iput-object v5, v1, Lw0/f;->v:Lw0/q;

    iget-boolean v3, v1, Lw0/f;->p:Z

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Lw0/f;->z()Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v4, 0x1

    :cond_2
    if-nez v4, :cond_3

    iget-object v1, p0, Landroidx/fragment/app/k;->b:Ls/e;

    .line 5
    iget-object v1, v1, Ls/e;->d:Ljava/lang/Object;

    check-cast v1, Lw0/t;

    .line 6
    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v1, v3}, Lw0/t;->f(Lw0/f;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_3
    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "initState called for fragment: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {p0}, Lw0/f;->w()V

    :cond_5
    return-void

    .line 7
    :cond_6
    new-instance p0, Lw0/g0;

    const-string v0, "Fragment "

    const-string v2, " did not call through to super.onDetach()"

    invoke-static {v0, v1, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lw0/g0;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public j()V
    .locals 6

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v1, v0, Lw0/f;->q:Z

    if-eqz v1, :cond_2

    iget-boolean v1, v0, Lw0/f;->r:Z

    if-eqz v1, :cond_2

    iget-boolean v0, v0, Lw0/f;->t:Z

    if-nez v0, :cond_2

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "moveto CREATE_VIEW: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v0, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Lw0/f;->Q(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v3, v3, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v0, v1, v2, v3}, Lw0/f;->P(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v0, Lw0/f;->I:Landroid/view/View;

    const v3, 0x7f0900d3

    invoke-virtual {v2, v3, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v2, v0, Lw0/f;->C:Z

    if-eqz v2, :cond_1

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 1
    iget-object v2, v0, Lw0/f;->I:Landroid/view/View;

    iget-object v3, v0, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v0, v2, v3}, Lw0/f;->N(Landroid/view/View;Landroid/os/Bundle;)V

    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    const/4 v2, 0x2

    .line 2
    invoke-virtual {v0, v2}, Lw0/q;->u(I)V

    .line 3
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v4, v3, Lw0/f;->I:Landroid/view/View;

    iget-object v5, v3, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v0, v3, v4, v5, v1}, Lw0/p;->m(Lw0/f;Landroid/view/View;Landroid/os/Bundle;Z)V

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput v2, p0, Lw0/f;->d:I

    :cond_2
    return-void
.end method

.method public k()V
    .locals 10

    sget-object v0, Landroidx/fragment/app/l$d$b;->d:Landroidx/fragment/app/l$d$b;

    iget-boolean v1, p0, Landroidx/fragment/app/k;->d:Z

    const/4 v2, 0x2

    const-string v3, "FragmentManager"

    if-eqz v1, :cond_1

    invoke-static {v2}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Ignoring re-entrant call to moveToExpectedState() for "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1
    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 2
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    const/4 v1, 0x0

    const/4 v4, 0x1

    :try_start_0
    iput-boolean v4, p0, Landroidx/fragment/app/k;->d:Z

    move v5, v1

    :goto_0
    invoke-virtual {p0}, Landroidx/fragment/app/k;->d()I

    move-result v6

    iget-object v7, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget v8, v7, Lw0/f;->d:I

    const/4 v9, 0x3

    if-eq v6, v8, :cond_9

    if-le v6, v8, :cond_4

    add-int/lit8 v8, v8, 0x1

    packed-switch v8, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    invoke-virtual {p0}, Landroidx/fragment/app/k;->n()V

    goto/16 :goto_1

    :pswitch_1
    const/4 v5, 0x6

    iput v5, v7, Lw0/f;->d:I

    goto/16 :goto_1

    :pswitch_2
    invoke-virtual {p0}, Landroidx/fragment/app/k;->q()V

    goto/16 :goto_1

    :pswitch_3
    iget-object v5, v7, Lw0/f;->I:Landroid/view/View;

    if-eqz v5, :cond_3

    iget-object v5, v7, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v5, :cond_3

    invoke-virtual {v7}, Lw0/f;->p()Lw0/q;

    move-result-object v6

    .line 3
    invoke-virtual {v6}, Lw0/q;->I()Lw0/f0;

    move-result-object v6

    invoke-static {v5, v6}, Landroidx/fragment/app/l;->g(Landroid/view/ViewGroup;Lw0/f0;)Landroidx/fragment/app/l;

    move-result-object v5

    .line 4
    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v6, v6, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v6

    invoke-static {v6}, Landroidx/fragment/app/l$d$c;->b(I)Landroidx/fragment/app/l$d$c;

    move-result-object v6

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    invoke-static {v2}, Lw0/q;->K(I)Z

    move-result v7

    if-eqz v7, :cond_2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SpecialEffectsController: Enqueuing add operation for fragment "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    iget-object v8, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 7
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-object v7, Landroidx/fragment/app/l$d$b;->e:Landroidx/fragment/app/l$d$b;

    invoke-virtual {v5, v6, v7, p0}, Landroidx/fragment/app/l;->a(Landroidx/fragment/app/l$d$c;Landroidx/fragment/app/l$d$b;Landroidx/fragment/app/k;)V

    .line 8
    :cond_3
    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    const/4 v6, 0x4

    iput v6, v5, Lw0/f;->d:I

    goto/16 :goto_1

    :pswitch_4
    invoke-virtual {p0}, Landroidx/fragment/app/k;->a()V

    goto/16 :goto_1

    :pswitch_5
    invoke-virtual {p0}, Landroidx/fragment/app/k;->j()V

    invoke-virtual {p0}, Landroidx/fragment/app/k;->f()V

    goto/16 :goto_1

    :pswitch_6
    invoke-virtual {p0}, Landroidx/fragment/app/k;->e()V

    goto/16 :goto_1

    :pswitch_7
    invoke-virtual {p0}, Landroidx/fragment/app/k;->c()V

    goto/16 :goto_1

    :cond_4
    add-int/lit8 v8, v8, -0x1

    packed-switch v8, :pswitch_data_1

    goto/16 :goto_1

    :pswitch_8
    invoke-virtual {p0}, Landroidx/fragment/app/k;->l()V

    goto/16 :goto_1

    :pswitch_9
    const/4 v5, 0x5

    iput v5, v7, Lw0/f;->d:I

    goto/16 :goto_1

    :pswitch_a
    invoke-virtual {p0}, Landroidx/fragment/app/k;->r()V

    goto/16 :goto_1

    :pswitch_b
    invoke-static {v9}, Lw0/q;->K(I)Z

    move-result v5

    if-eqz v5, :cond_5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "movefrom ACTIVITY_CREATED: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v6, v5, Lw0/f;->I:Landroid/view/View;

    if-eqz v6, :cond_6

    iget-object v5, v5, Lw0/f;->f:Landroid/util/SparseArray;

    if-nez v5, :cond_6

    invoke-virtual {p0}, Landroidx/fragment/app/k;->p()V

    :cond_6
    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v6, v5, Lw0/f;->I:Landroid/view/View;

    if-eqz v6, :cond_8

    iget-object v6, v5, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v6, :cond_8

    invoke-virtual {v5}, Lw0/f;->p()Lw0/q;

    move-result-object v5

    .line 9
    invoke-virtual {v5}, Lw0/q;->I()Lw0/f0;

    move-result-object v5

    invoke-static {v6, v5}, Landroidx/fragment/app/l;->g(Landroid/view/ViewGroup;Lw0/f0;)Landroidx/fragment/app/l;

    move-result-object v5

    .line 10
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    invoke-static {v2}, Lw0/q;->K(I)Z

    move-result v6

    if-eqz v6, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SpecialEffectsController: Enqueuing remove operation for fragment "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    iget-object v7, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 13
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    sget-object v6, Landroidx/fragment/app/l$d$c;->d:Landroidx/fragment/app/l$d$c;

    sget-object v7, Landroidx/fragment/app/l$d$b;->f:Landroidx/fragment/app/l$d$b;

    invoke-virtual {v5, v6, v7, p0}, Landroidx/fragment/app/l;->a(Landroidx/fragment/app/l$d$c;Landroidx/fragment/app/l$d$b;Landroidx/fragment/app/k;)V

    .line 14
    :cond_8
    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput v9, v5, Lw0/f;->d:I

    goto :goto_1

    :pswitch_c
    iput-boolean v1, v7, Lw0/f;->r:Z

    iput v2, v7, Lw0/f;->d:I

    goto :goto_1

    :pswitch_d
    invoke-virtual {p0}, Landroidx/fragment/app/k;->h()V

    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput v4, v5, Lw0/f;->d:I

    goto :goto_1

    :pswitch_e
    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Landroidx/fragment/app/k;->g()V

    goto :goto_1

    :pswitch_f
    invoke-virtual {p0}, Landroidx/fragment/app/k;->i()V

    :goto_1
    move v5, v4

    goto/16 :goto_0

    :cond_9
    if-nez v5, :cond_c

    const/4 v5, -0x1

    if-ne v8, v5, :cond_c

    iget-boolean v5, v7, Lw0/f;->p:Z

    if-eqz v5, :cond_c

    invoke-virtual {v7}, Lw0/f;->z()Z

    move-result v5

    if-nez v5, :cond_c

    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v9}, Lw0/q;->K(I)Z

    move-result v5

    if-eqz v5, :cond_a

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Cleaning up state of never attached fragment: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    iget-object v5, p0, Landroidx/fragment/app/k;->b:Ls/e;

    .line 15
    iget-object v5, v5, Ls/e;->d:Ljava/lang/Object;

    check-cast v5, Lw0/t;

    .line 16
    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v5, v6}, Lw0/t;->c(Lw0/f;)V

    iget-object v5, p0, Landroidx/fragment/app/k;->b:Ls/e;

    invoke-virtual {v5, p0}, Ls/e;->n(Landroidx/fragment/app/k;)V

    invoke-static {v9}, Lw0/q;->K(I)Z

    move-result v5

    if-eqz v5, :cond_b

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "initState called for fragment: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v5}, Lw0/f;->w()V

    :cond_c
    iget-object v5, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v6, v5, Lw0/f;->M:Z

    if-eqz v6, :cond_12

    iget-object v6, v5, Lw0/f;->I:Landroid/view/View;

    if-eqz v6, :cond_10

    iget-object v6, v5, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v6, :cond_10

    invoke-virtual {v5}, Lw0/f;->p()Lw0/q;

    move-result-object v5

    .line 17
    invoke-virtual {v5}, Lw0/q;->I()Lw0/f0;

    move-result-object v5

    invoke-static {v6, v5}, Landroidx/fragment/app/l;->g(Landroid/view/ViewGroup;Lw0/f0;)Landroidx/fragment/app/l;

    move-result-object v5

    .line 18
    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v6, v6, Lw0/f;->C:Z

    if-eqz v6, :cond_e

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    invoke-static {v2}, Lw0/q;->K(I)Z

    move-result v2

    if-eqz v2, :cond_d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SpecialEffectsController: Enqueuing hide operation for fragment "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 21
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    sget-object v2, Landroidx/fragment/app/l$d$c;->f:Landroidx/fragment/app/l$d$c;

    invoke-virtual {v5, v2, v0, p0}, Landroidx/fragment/app/l;->a(Landroidx/fragment/app/l$d$c;Landroidx/fragment/app/l$d$b;Landroidx/fragment/app/k;)V

    goto :goto_2

    .line 22
    :cond_e
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    invoke-static {v2}, Lw0/q;->K(I)Z

    move-result v2

    if-eqz v2, :cond_f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SpecialEffectsController: Enqueuing show operation for fragment "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 25
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    sget-object v2, Landroidx/fragment/app/l$d$c;->e:Landroidx/fragment/app/l$d$c;

    invoke-virtual {v5, v2, v0, p0}, Landroidx/fragment/app/l;->a(Landroidx/fragment/app/l$d$c;Landroidx/fragment/app/l$d$b;Landroidx/fragment/app/k;)V

    .line 26
    :cond_10
    :goto_2
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v0, Lw0/f;->v:Lw0/q;

    if-eqz v2, :cond_11

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    iget-boolean v3, v0, Lw0/f;->o:Z

    if-eqz v3, :cond_11

    invoke-virtual {v2, v0}, Lw0/q;->L(Lw0/f;)Z

    move-result v0

    if-eqz v0, :cond_11

    iput-boolean v4, v2, Lw0/q;->z:Z

    .line 28
    :cond_11
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput-boolean v1, v0, Lw0/f;->M:Z

    iget-boolean v2, v0, Lw0/f;->C:Z

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0}, Lw0/q;->o()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_12
    iput-boolean v1, p0, Landroidx/fragment/app/k;->d:Z

    return-void

    :catchall_0
    move-exception v0

    iput-boolean v1, p0, Landroidx/fragment/app/k;->d:Z

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch -0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method

.method public l()V
    .locals 3

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "movefrom RESUMED: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 1
    iget-object v1, v0, Lw0/f;->x:Lw0/q;

    const/4 v2, 0x5

    .line 2
    invoke-virtual {v1, v2}, Lw0/q;->u(I)V

    .line 3
    iget-object v1, v0, Lw0/f;->I:Landroid/view/View;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lw0/f;->S:Lw0/c0;

    sget-object v2, Landroidx/lifecycle/c$b;->ON_PAUSE:Landroidx/lifecycle/c$b;

    invoke-virtual {v1, v2}, Lw0/c0;->b(Landroidx/lifecycle/c$b;)V

    :cond_1
    iget-object v1, v0, Lw0/f;->R:Landroidx/lifecycle/e;

    sget-object v2, Landroidx/lifecycle/c$b;->ON_PAUSE:Landroidx/lifecycle/c$b;

    invoke-virtual {v1, v2}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    const/4 v1, 0x6

    iput v1, v0, Lw0/f;->d:I

    const/4 v1, 0x0

    iput-boolean v1, v0, Lw0/f;->G:Z

    const/4 v2, 0x1

    .line 4
    iput-boolean v2, v0, Lw0/f;->G:Z

    .line 5
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, p0, v1}, Lw0/p;->f(Lw0/f;Z)V

    return-void
.end method

.method public m(Ljava/lang/ClassLoader;)V
    .locals 3

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->e:Landroid/os/Bundle;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    iget-object p1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, p1, Lw0/f;->e:Landroid/os/Bundle;

    const-string v1, "android:view_state"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v0

    iput-object v0, p1, Lw0/f;->f:Landroid/util/SparseArray;

    iget-object p1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, p1, Lw0/f;->e:Landroid/os/Bundle;

    const-string v1, "android:view_registry_state"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    iput-object v0, p1, Lw0/f;->g:Landroid/os/Bundle;

    iget-object p1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, p1, Lw0/f;->e:Landroid/os/Bundle;

    const-string v1, "android:target_state"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lw0/f;->l:Ljava/lang/String;

    iget-object p1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, p1, Lw0/f;->l:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lw0/f;->e:Landroid/os/Bundle;

    const/4 v1, 0x0

    const-string v2, "android:target_req_state"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p1, Lw0/f;->m:I

    :cond_1
    iget-object p1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, p1, Lw0/f;->h:Ljava/lang/Boolean;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p1, Lw0/f;->K:Z

    iget-object p1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    const/4 v0, 0x0

    iput-object v0, p1, Lw0/f;->h:Ljava/lang/Boolean;

    goto :goto_0

    :cond_2
    iget-object v0, p1, Lw0/f;->e:Landroid/os/Bundle;

    const-string v2, "android:user_visible_hint"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p1, Lw0/f;->K:Z

    :goto_0
    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean p1, p0, Lw0/f;->K:Z

    if-nez p1, :cond_3

    iput-boolean v1, p0, Lw0/f;->J:Z

    :cond_3
    return-void
.end method

.method public n()V
    .locals 8

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    const-string v1, "FragmentManager"

    if-eqz v0, :cond_0

    const-string v0, "moveto RESUMED: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 1
    iget-object v2, v0, Lw0/f;->L:Lw0/f$b;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    move-object v2, v3

    goto :goto_0

    :cond_1
    iget-object v2, v2, Lw0/f$b;->m:Landroid/view/View;

    :goto_0
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_6

    .line 2
    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    if-ne v2, v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_4

    iget-object v6, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v6, v6, Lw0/f;->I:Landroid/view/View;

    if-ne v0, v6, :cond_3

    :goto_2
    move v0, v4

    goto :goto_3

    :cond_3
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_1

    :cond_4
    move v0, v5

    :goto_3
    if-eqz v0, :cond_6

    .line 3
    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    move-result v0

    const/4 v6, 0x2

    invoke-static {v6}, Lw0/q;->K(I)Z

    move-result v6

    if-eqz v6, :cond_6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "requestFocus: Restoring focused view "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_5

    const-string v0, "succeeded"

    goto :goto_4

    :cond_5
    const-string v0, "failed"

    :goto_4
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " on Fragment "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " resulting in focused view "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v3}, Lw0/f;->Y(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 4
    iget-object v1, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v1}, Lw0/q;->Q()V

    iget-object v1, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v1, v4}, Lw0/q;->A(Z)Z

    const/4 v1, 0x7

    iput v1, v0, Lw0/f;->d:I

    iput-boolean v5, v0, Lw0/f;->G:Z

    invoke-virtual {v0}, Lw0/f;->J()V

    iget-boolean v2, v0, Lw0/f;->G:Z

    if-eqz v2, :cond_8

    iget-object v2, v0, Lw0/f;->R:Landroidx/lifecycle/e;

    sget-object v4, Landroidx/lifecycle/c$b;->ON_RESUME:Landroidx/lifecycle/c$b;

    invoke-virtual {v2, v4}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    iget-object v2, v0, Lw0/f;->I:Landroid/view/View;

    if-eqz v2, :cond_7

    iget-object v2, v0, Lw0/f;->S:Lw0/c0;

    invoke-virtual {v2, v4}, Lw0/c0;->b(Landroidx/lifecycle/c$b;)V

    :cond_7
    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    .line 5
    iput-boolean v5, v0, Lw0/q;->A:Z

    iput-boolean v5, v0, Lw0/q;->B:Z

    iget-object v2, v0, Lw0/q;->H:Lw0/t;

    .line 6
    iput-boolean v5, v2, Lw0/t;->h:Z

    .line 7
    invoke-virtual {v0, v1}, Lw0/q;->u(I)V

    .line 8
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1, v5}, Lw0/p;->i(Lw0/f;Z)V

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput-object v3, p0, Lw0/f;->e:Landroid/os/Bundle;

    iput-object v3, p0, Lw0/f;->f:Landroid/util/SparseArray;

    iput-object v3, p0, Lw0/f;->g:Landroid/os/Bundle;

    return-void

    .line 9
    :cond_8
    new-instance p0, Lw0/g0;

    const-string v1, "Fragment "

    const-string v2, " did not call through to super.onResume()"

    invoke-static {v1, v0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lw0/g0;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public o()V
    .locals 5

    new-instance v0, Lw0/w;

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-direct {v0, v1}, Lw0/w;-><init>(Lw0/f;)V

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget v2, v1, Lw0/f;->d:I

    const/4 v3, -0x1

    if-le v2, v3, :cond_a

    iget-object v2, v0, Lw0/w;->p:Landroid/os/Bundle;

    if-nez v2, :cond_a

    .line 1
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 2
    invoke-virtual {v2, v1}, Lw0/f;->K(Landroid/os/Bundle;)V

    iget-object v3, v2, Lw0/f;->V:Ld1/a;

    invoke-virtual {v3, v1}, Ld1/a;->b(Landroid/os/Bundle;)V

    iget-object v2, v2, Lw0/f;->x:Lw0/q;

    invoke-virtual {v2}, Lw0/q;->X()Landroid/os/Parcelable;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v3, "android:support:fragments"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 3
    :cond_0
    iget-object v2, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object v3, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v1, v4}, Lw0/p;->j(Lw0/f;Landroid/os/Bundle;Z)V

    invoke-virtual {v1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x0

    :cond_1
    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v2, Lw0/f;->I:Landroid/view/View;

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/k;->p()V

    :cond_2
    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v2, Lw0/f;->f:Landroid/util/SparseArray;

    if-eqz v2, :cond_4

    if-nez v1, :cond_3

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    :cond_3
    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v2, Lw0/f;->f:Landroid/util/SparseArray;

    const-string v3, "android:view_state"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    :cond_4
    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v2, Lw0/f;->g:Landroid/os/Bundle;

    if-eqz v2, :cond_6

    if-nez v1, :cond_5

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    :cond_5
    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v2, Lw0/f;->g:Landroid/os/Bundle;

    const-string v3, "android:view_registry_state"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_6
    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v2, v2, Lw0/f;->K:Z

    if-nez v2, :cond_8

    if-nez v1, :cond_7

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    :cond_7
    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-boolean v2, v2, Lw0/f;->K:Z

    const-string v3, "android:user_visible_hint"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 4
    :cond_8
    iput-object v1, v0, Lw0/w;->p:Landroid/os/Bundle;

    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v2, Lw0/f;->l:Ljava/lang/String;

    if-eqz v2, :cond_b

    if-nez v1, :cond_9

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iput-object v1, v0, Lw0/w;->p:Landroid/os/Bundle;

    :cond_9
    iget-object v1, v0, Lw0/w;->p:Landroid/os/Bundle;

    iget-object v2, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v2, v2, Lw0/f;->l:Ljava/lang/String;

    const-string v3, "android:target_state"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget v1, v1, Lw0/f;->m:I

    if-eqz v1, :cond_b

    iget-object v2, v0, Lw0/w;->p:Landroid/os/Bundle;

    const-string v3, "android:target_req_state"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_0

    :cond_a
    iget-object v1, v1, Lw0/f;->e:Landroid/os/Bundle;

    iput-object v1, v0, Lw0/w;->p:Landroid/os/Bundle;

    :cond_b
    :goto_0
    iget-object v1, p0, Landroidx/fragment/app/k;->b:Ls/e;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object p0, p0, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v1, p0, v0}, Ls/e;->q(Ljava/lang/String;Lw0/w;)Lw0/w;

    return-void
.end method

.method public p()V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Saving view state for fragment "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " with view "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v1, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v1, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->saveHierarchyState(Landroid/util/SparseArray;)V

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-lez v1, :cond_2

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput-object v0, v1, Lw0/f;->f:Landroid/util/SparseArray;

    :cond_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iget-object v1, v1, Lw0/f;->S:Lw0/c0;

    .line 1
    iget-object v1, v1, Lw0/c0;->f:Ld1/a;

    invoke-virtual {v1, v0}, Ld1/a;->b(Landroid/os/Bundle;)V

    .line 2
    invoke-virtual {v0}, Landroid/os/Bundle;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    iput-object v0, p0, Lw0/f;->g:Landroid/os/Bundle;

    :cond_3
    return-void
.end method

.method public q()V
    .locals 5

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "moveto STARTED: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 1
    iget-object v1, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v1}, Lw0/q;->Q()V

    iget-object v1, v0, Lw0/f;->x:Lw0/q;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lw0/q;->A(Z)Z

    const/4 v1, 0x5

    iput v1, v0, Lw0/f;->d:I

    const/4 v2, 0x0

    iput-boolean v2, v0, Lw0/f;->G:Z

    invoke-virtual {v0}, Lw0/f;->L()V

    iget-boolean v3, v0, Lw0/f;->G:Z

    if-eqz v3, :cond_2

    iget-object v3, v0, Lw0/f;->R:Landroidx/lifecycle/e;

    sget-object v4, Landroidx/lifecycle/c$b;->ON_START:Landroidx/lifecycle/c$b;

    invoke-virtual {v3, v4}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    iget-object v3, v0, Lw0/f;->I:Landroid/view/View;

    if-eqz v3, :cond_1

    iget-object v3, v0, Lw0/f;->S:Lw0/c0;

    invoke-virtual {v3, v4}, Lw0/c0;->b(Landroidx/lifecycle/c$b;)V

    :cond_1
    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    .line 2
    iput-boolean v2, v0, Lw0/q;->A:Z

    iput-boolean v2, v0, Lw0/q;->B:Z

    iget-object v3, v0, Lw0/q;->H:Lw0/t;

    .line 3
    iput-boolean v2, v3, Lw0/t;->h:Z

    .line 4
    invoke-virtual {v0, v1}, Lw0/q;->u(I)V

    .line 5
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, p0, v2}, Lw0/p;->k(Lw0/f;Z)V

    return-void

    .line 6
    :cond_2
    new-instance p0, Lw0/g0;

    const-string v1, "Fragment "

    const-string v2, " did not call through to super.onStart()"

    invoke-static {v1, v0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lw0/g0;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public r()V
    .locals 4

    const/4 v0, 0x3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "movefrom STARTED: "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 1
    iget-object v1, v0, Lw0/f;->x:Lw0/q;

    const/4 v2, 0x1

    .line 2
    iput-boolean v2, v1, Lw0/q;->B:Z

    iget-object v3, v1, Lw0/q;->H:Lw0/t;

    .line 3
    iput-boolean v2, v3, Lw0/t;->h:Z

    const/4 v2, 0x4

    .line 4
    invoke-virtual {v1, v2}, Lw0/q;->u(I)V

    .line 5
    iget-object v1, v0, Lw0/f;->I:Landroid/view/View;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lw0/f;->S:Lw0/c0;

    sget-object v3, Landroidx/lifecycle/c$b;->ON_STOP:Landroidx/lifecycle/c$b;

    invoke-virtual {v1, v3}, Lw0/c0;->b(Landroidx/lifecycle/c$b;)V

    :cond_1
    iget-object v1, v0, Lw0/f;->R:Landroidx/lifecycle/e;

    sget-object v3, Landroidx/lifecycle/c$b;->ON_STOP:Landroidx/lifecycle/c$b;

    invoke-virtual {v1, v3}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    iput v2, v0, Lw0/f;->d:I

    const/4 v1, 0x0

    iput-boolean v1, v0, Lw0/f;->G:Z

    invoke-virtual {v0}, Lw0/f;->M()V

    iget-boolean v2, v0, Lw0/f;->G:Z

    if-eqz v2, :cond_2

    .line 6
    iget-object v0, p0, Landroidx/fragment/app/k;->a:Lw0/p;

    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    invoke-virtual {v0, p0, v1}, Lw0/p;->l(Lw0/f;Z)V

    return-void

    .line 7
    :cond_2
    new-instance p0, Lw0/g0;

    const-string v1, "Fragment "

    const-string v2, " did not call through to super.onStop()"

    invoke-static {v1, v0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lw0/g0;-><init>(Ljava/lang/String;)V

    throw p0
.end method
