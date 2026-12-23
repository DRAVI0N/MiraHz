.class public Lw0/f;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/content/ComponentCallbacks;
.implements Landroid/view/View$OnCreateContextMenuListener;
.implements Lz0/h;
.implements Lz0/s;
.implements Ld1/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lw0/f$b;,
        Lw0/f$c;,
        Lw0/f$d;
    }
.end annotation


# static fields
.field public static final X:Ljava/lang/Object;


# instance fields
.field public A:I

.field public B:Ljava/lang/String;

.field public C:Z

.field public D:Z

.field public E:Z

.field public F:Z

.field public G:Z

.field public H:Landroid/view/ViewGroup;

.field public I:Landroid/view/View;

.field public J:Z

.field public K:Z

.field public L:Lw0/f$b;

.field public M:Z

.field public N:Landroid/view/LayoutInflater;

.field public O:Z

.field public P:Ljava/lang/String;

.field public Q:Landroidx/lifecycle/c$c;

.field public R:Landroidx/lifecycle/e;

.field public S:Lw0/c0;

.field public T:Lz0/k;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz0/k<",
            "Lz0/h;",
            ">;"
        }
    .end annotation
.end field

.field public U:Lz0/q$b;

.field public V:Ld1/a;

.field public final W:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lw0/f$d;",
            ">;"
        }
    .end annotation
.end field

.field public d:I

.field public e:Landroid/os/Bundle;

.field public f:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation
.end field

.field public g:Landroid/os/Bundle;

.field public h:Ljava/lang/Boolean;

.field public i:Ljava/lang/String;

.field public j:Landroid/os/Bundle;

.field public k:Lw0/f;

.field public l:Ljava/lang/String;

.field public m:I

.field public n:Ljava/lang/Boolean;

.field public o:Z

.field public p:Z

.field public q:Z

.field public r:Z

.field public s:Z

.field public t:Z

.field public u:I

.field public v:Lw0/q;

.field public w:Lw0/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lw0/n<",
            "*>;"
        }
    .end annotation
.end field

.field public x:Lw0/q;

.field public y:Lw0/f;

.field public z:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lw0/f;->X:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lw0/f;->d:I

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lw0/f;->i:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lw0/f;->l:Ljava/lang/String;

    iput-object v0, p0, Lw0/f;->n:Ljava/lang/Boolean;

    new-instance v1, Lw0/r;

    invoke-direct {v1}, Lw0/r;-><init>()V

    iput-object v1, p0, Lw0/f;->x:Lw0/q;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lw0/f;->F:Z

    iput-boolean v1, p0, Lw0/f;->K:Z

    sget-object v1, Landroidx/lifecycle/c$c;->h:Landroidx/lifecycle/c$c;

    iput-object v1, p0, Lw0/f;->Q:Landroidx/lifecycle/c$c;

    new-instance v1, Lz0/k;

    invoke-direct {v1}, Lz0/k;-><init>()V

    iput-object v1, p0, Lw0/f;->T:Lz0/k;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lw0/f;->W:Ljava/util/ArrayList;

    .line 1
    new-instance v1, Landroidx/lifecycle/e;

    invoke-direct {v1, p0}, Landroidx/lifecycle/e;-><init>(Lz0/h;)V

    iput-object v1, p0, Lw0/f;->R:Landroidx/lifecycle/e;

    .line 2
    new-instance v1, Ld1/a;

    invoke-direct {v1, p0}, Ld1/a;-><init>(Ld1/b;)V

    .line 3
    iput-object v1, p0, Lw0/f;->V:Ld1/a;

    iput-object v0, p0, Lw0/f;->U:Lz0/q$b;

    return-void
.end method


# virtual methods
.method public A(Landroid/os/Bundle;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 p1, 0x1

    iput-boolean p1, p0, Lw0/f;->G:Z

    return-void
.end method

.method public B(IILandroid/content/Intent;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x2

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Fragment "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " received the following in onActivityResult(): requestCode: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " resultCode: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " data: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FragmentManager"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public C(Landroid/content/Context;)V
    .locals 1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lw0/f;->G:Z

    iget-object v0, p0, Lw0/f;->w:Lw0/n;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 1
    :cond_0
    iget-object v0, v0, Lw0/n;->d:Landroid/app/Activity;

    :goto_0
    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lw0/f;->G:Z

    .line 3
    iput-boolean p1, p0, Lw0/f;->G:Z

    :cond_1
    return-void
.end method

.method public D(Landroid/os/Bundle;)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/f;->G:Z

    if-eqz p1, :cond_0

    const-string v1, "android:support:fragments"

    .line 1
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v1, p0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v1, p1}, Lw0/q;->W(Landroid/os/Parcelable;)V

    iget-object p1, p0, Lw0/f;->x:Lw0/q;

    invoke-virtual {p1}, Lw0/q;->j()V

    .line 2
    :cond_0
    iget-object p0, p0, Lw0/f;->x:Lw0/q;

    .line 3
    iget p1, p0, Lw0/q;->o:I

    if-lt p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 4
    invoke-virtual {p0}, Lw0/q;->j()V

    :cond_2
    return-void
.end method

.method public E(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public F()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/f;->G:Z

    return-void
.end method

.method public G()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/f;->G:Z

    return-void
.end method

.method public H(Landroid/os/Bundle;)Landroid/view/LayoutInflater;
    .locals 0

    .line 1
    iget-object p1, p0, Lw0/f;->w:Lw0/n;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lw0/n;->j()Landroid/view/LayoutInflater;

    move-result-object p1

    iget-object p0, p0, Lw0/f;->x:Lw0/q;

    .line 2
    iget-object p0, p0, Lw0/q;->f:Lw0/o;

    .line 3
    invoke-virtual {p1, p0}, Landroid/view/LayoutInflater;->setFactory2(Landroid/view/LayoutInflater$Factory2;)V

    return-object p1

    .line 4
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "onGetLayoutInflater() cannot be executed until the Fragment is attached to the FragmentManager."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public I(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/os/Bundle;)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lw0/f;->G:Z

    iget-object p2, p0, Lw0/f;->w:Lw0/n;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 1
    :cond_0
    iget-object p2, p2, Lw0/n;->d:Landroid/app/Activity;

    :goto_0
    if-eqz p2, :cond_1

    const/4 p2, 0x0

    .line 2
    iput-boolean p2, p0, Lw0/f;->G:Z

    .line 3
    iput-boolean p1, p0, Lw0/f;->G:Z

    :cond_1
    return-void
.end method

.method public J()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/f;->G:Z

    return-void
.end method

.method public K(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public L()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/f;->G:Z

    return-void
.end method

.method public M()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/f;->G:Z

    return-void
.end method

.method public N(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public O(Landroid/os/Bundle;)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lw0/f;->G:Z

    return-void
.end method

.method public P(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V
    .locals 3

    iget-object v0, p0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0}, Lw0/q;->Q()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/f;->t:Z

    new-instance v1, Lw0/c0;

    invoke-virtual {p0}, Lw0/f;->h()Lz0/r;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lw0/c0;-><init>(Lw0/f;Lz0/r;)V

    iput-object v1, p0, Lw0/f;->S:Lw0/c0;

    invoke-virtual {p0, p1, p2, p3}, Lw0/f;->E(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lw0/f;->I:Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lw0/f;->S:Lw0/c0;

    invoke-virtual {p1}, Lw0/c0;->e()V

    iget-object p1, p0, Lw0/f;->I:Landroid/view/View;

    iget-object p2, p0, Lw0/f;->S:Lw0/c0;

    const p3, 0x7f090200

    .line 1
    invoke-virtual {p1, p3, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lw0/f;->I:Landroid/view/View;

    iget-object p2, p0, Lw0/f;->S:Lw0/c0;

    const p3, 0x7f090202

    .line 3
    invoke-virtual {p1, p3, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 4
    iget-object p1, p0, Lw0/f;->I:Landroid/view/View;

    iget-object p2, p0, Lw0/f;->S:Lw0/c0;

    const p3, 0x7f090201

    .line 5
    invoke-virtual {p1, p3, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 6
    iget-object p1, p0, Lw0/f;->T:Lz0/k;

    iget-object p0, p0, Lw0/f;->S:Lw0/c0;

    invoke-virtual {p1, p0}, Lz0/k;->i(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    iget-object p1, p0, Lw0/f;->S:Lw0/c0;

    .line 7
    iget-object p1, p1, Lw0/c0;->e:Landroidx/lifecycle/e;

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    const/4 p1, 0x0

    .line 8
    iput-object p1, p0, Lw0/f;->S:Lw0/c0;

    :goto_1
    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Called getViewLifecycleOwner() but onCreateView() returned null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public Q(Landroid/os/Bundle;)Landroid/view/LayoutInflater;
    .locals 0

    invoke-virtual {p0, p1}, Lw0/f;->H(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lw0/f;->N:Landroid/view/LayoutInflater;

    return-object p1
.end method

.method public R()V
    .locals 0

    invoke-virtual {p0}, Lw0/f;->onLowMemory()V

    iget-object p0, p0, Lw0/f;->x:Lw0/q;

    invoke-virtual {p0}, Lw0/q;->m()V

    return-void
.end method

.method public S(Landroid/view/Menu;)Z
    .locals 2

    iget-boolean v0, p0, Lw0/f;->C:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object p0, p0, Lw0/f;->x:Lw0/q;

    invoke-virtual {p0, p1}, Lw0/q;->t(Landroid/view/Menu;)Z

    move-result p0

    or-int/2addr v1, p0

    :cond_0
    return v1
.end method

.method public final T()Lw0/i;
    .locals 3

    invoke-virtual {p0}, Lw0/f;->g()Lw0/i;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Fragment "

    const-string v2, " not attached to an activity."

    invoke-static {v1, p0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final U()Landroid/content/Context;
    .locals 3

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Fragment "

    const-string v2, " not attached to a context."

    invoke-static {v1, p0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final V()Landroid/view/View;
    .locals 3

    .line 1
    iget-object v0, p0, Lw0/f;->I:Landroid/view/View;

    if-eqz v0, :cond_0

    return-object v0

    .line 2
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Fragment "

    const-string v2, " did not return a View from onCreateView() or this was called before onCreateView()."

    invoke-static {v1, p0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public W(IIII)V
    .locals 1

    iget-object v0, p0, Lw0/f;->L:Lw0/f$b;

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    if-nez p4, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lw0/f;->f()Lw0/f$b;

    move-result-object v0

    iput p1, v0, Lw0/f$b;->b:I

    invoke-virtual {p0}, Lw0/f;->f()Lw0/f$b;

    move-result-object p1

    iput p2, p1, Lw0/f$b;->c:I

    invoke-virtual {p0}, Lw0/f;->f()Lw0/f$b;

    move-result-object p1

    iput p3, p1, Lw0/f$b;->d:I

    invoke-virtual {p0}, Lw0/f;->f()Lw0/f$b;

    move-result-object p0

    iput p4, p0, Lw0/f$b;->e:I

    return-void
.end method

.method public X(Landroid/os/Bundle;)V
    .locals 1

    iget-object v0, p0, Lw0/f;->v:Lw0/q;

    if-eqz v0, :cond_2

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 1
    :cond_0
    invoke-virtual {v0}, Lw0/q;->O()Z

    move-result v0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    .line 2
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Fragment already added and state has been saved"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    iput-object p1, p0, Lw0/f;->j:Landroid/os/Bundle;

    return-void
.end method

.method public Y(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lw0/f;->f()Lw0/f$b;

    move-result-object p0

    const/4 p1, 0x0

    iput-object p1, p0, Lw0/f$b;->m:Landroid/view/View;

    return-void
.end method

.method public Z(Z)V
    .locals 1

    iget-boolean v0, p0, Lw0/f;->F:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Lw0/f;->F:Z

    :cond_0
    return-void
.end method

.method public a()Landroidx/lifecycle/c;
    .locals 0

    iget-object p0, p0, Lw0/f;->R:Landroidx/lifecycle/e;

    return-object p0
.end method

.method public a0(Z)V
    .locals 1

    iget-object v0, p0, Lw0/f;->L:Lw0/f$b;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lw0/f;->f()Lw0/f$b;

    move-result-object p0

    iput-boolean p1, p0, Lw0/f$b;->a:Z

    return-void
.end method

.method public b0(Lw0/f;I)V
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lx0/b;->a:Lx0/b;

    .line 1
    new-instance v0, Lx0/e;

    invoke-direct {v0, p0, p1, p2}, Lx0/e;-><init>(Lw0/f;Lw0/f;I)V

    sget-object v1, Lx0/b;->a:Lx0/b;

    invoke-static {v0}, Lx0/b;->c(Lx0/h;)V

    invoke-static {p0}, Lx0/b;->a(Lw0/f;)Lx0/b$c;

    move-result-object v1

    .line 2
    iget-object v2, v1, Lx0/b$c;->a:Ljava/util/Set;

    .line 3
    sget-object v3, Lx0/b$a;->j:Lx0/b$a;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lx0/e;

    invoke-static {v1, v2, v3}, Lx0/b;->f(Lx0/b$c;Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1, v0}, Lx0/b;->b(Lx0/b$c;Lx0/h;)V

    .line 4
    :cond_0
    iget-object v0, p0, Lw0/f;->v:Lw0/q;

    const/4 v1, 0x0

    iget-object v2, p1, Lw0/f;->v:Lw0/q;

    if-eqz v0, :cond_2

    if-eqz v2, :cond_2

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p2, "Fragment "

    const-string v0, " must share the same FragmentManager to be set as a target fragment"

    invoke-static {p2, p1, v0}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    move-object v0, p1

    :goto_1
    if-eqz v0, :cond_4

    invoke-virtual {v0, p0}, Lw0/f;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lw0/f;->u(Z)Lw0/f;

    move-result-object v0

    goto :goto_1

    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Setting "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " as the target of "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " would create a target cycle"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_4
    iget-object v0, p0, Lw0/f;->v:Lw0/q;

    if-eqz v0, :cond_5

    iget-object v0, p1, Lw0/f;->v:Lw0/q;

    if-eqz v0, :cond_5

    iget-object p1, p1, Lw0/f;->i:Ljava/lang/String;

    iput-object p1, p0, Lw0/f;->l:Ljava/lang/String;

    iput-object v1, p0, Lw0/f;->k:Lw0/f;

    goto :goto_2

    :cond_5
    iput-object v1, p0, Lw0/f;->l:Ljava/lang/String;

    iput-object p1, p0, Lw0/f;->k:Lw0/f;

    :goto_2
    iput p2, p0, Lw0/f;->m:I

    return-void
.end method

.method public c0(Z)V
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lx0/b;->a:Lx0/b;

    const-string v0, "fragment"

    .line 1
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lx0/f;

    invoke-direct {v0, p0, p1}, Lx0/f;-><init>(Lw0/f;Z)V

    sget-object v1, Lx0/b;->a:Lx0/b;

    invoke-static {v0}, Lx0/b;->c(Lx0/h;)V

    invoke-static {p0}, Lx0/b;->a(Lw0/f;)Lx0/b$c;

    move-result-object v1

    .line 2
    iget-object v2, v1, Lx0/b$c;->a:Ljava/util/Set;

    .line 3
    sget-object v3, Lx0/b$a;->i:Lx0/b$a;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lx0/f;

    invoke-static {v1, v2, v3}, Lx0/b;->f(Lx0/b$c;Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1, v0}, Lx0/b;->b(Lx0/b$c;Lx0/h;)V

    .line 4
    :cond_0
    iget-boolean v0, p0, Lw0/f;->K:Z

    const/4 v1, 0x5

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    iget v0, p0, Lw0/f;->d:I

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lw0/f;->v:Lw0/q;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lw0/f;->x()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lw0/f;->O:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lw0/f;->v:Lw0/q;

    invoke-virtual {v0, p0}, Lw0/q;->f(Lw0/f;)Landroidx/fragment/app/k;

    move-result-object v2

    invoke-virtual {v0, v2}, Lw0/q;->R(Landroidx/fragment/app/k;)V

    :cond_1
    iput-boolean p1, p0, Lw0/f;->K:Z

    iget v0, p0, Lw0/f;->d:I

    if-ge v0, v1, :cond_2

    if-nez p1, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lw0/f;->J:Z

    iget-object v0, p0, Lw0/f;->e:Landroid/os/Bundle;

    if-eqz v0, :cond_3

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lw0/f;->h:Ljava/lang/Boolean;

    :cond_3
    return-void
.end method

.method public final d()Landroidx/savedstate/a;
    .locals 0

    iget-object p0, p0, Lw0/f;->V:Ld1/a;

    .line 1
    iget-object p0, p0, Ld1/a;->b:Landroidx/savedstate/a;

    return-object p0
.end method

.method public d0(Landroid/content/Intent;)V
    .locals 2
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/annotation/SuppressLint;
            value = {
                "UnknownNullness"
            }
        .end annotation
    .end param

    .line 1
    iget-object v0, p0, Lw0/f;->w:Lw0/n;

    if-eqz v0, :cond_0

    .line 2
    iget-object p0, v0, Lw0/n;->e:Landroid/content/Context;

    sget-object v0, Lc0/a;->a:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 3
    invoke-static {p0, p1, v0}, Lc0/a$a;->b(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void

    .line 4
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Fragment "

    const-string v1, " not attached to Activity"

    invoke-static {v0, p0, v1}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public e()Lw0/j;
    .locals 1

    new-instance v0, Lw0/f$a;

    invoke-direct {v0, p0}, Lw0/f$a;-><init>(Lw0/f;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final f()Lw0/f$b;
    .locals 1

    iget-object v0, p0, Lw0/f;->L:Lw0/f$b;

    if-nez v0, :cond_0

    new-instance v0, Lw0/f$b;

    invoke-direct {v0}, Lw0/f$b;-><init>()V

    iput-object v0, p0, Lw0/f;->L:Lw0/f$b;

    :cond_0
    iget-object p0, p0, Lw0/f;->L:Lw0/f$b;

    return-object p0
.end method

.method public final g()Lw0/i;
    .locals 0

    iget-object p0, p0, Lw0/f;->w:Lw0/n;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 1
    :cond_0
    iget-object p0, p0, Lw0/n;->d:Landroid/app/Activity;

    .line 2
    check-cast p0, Lw0/i;

    :goto_0
    return-object p0
.end method

.method public h()Lz0/r;
    .locals 3

    iget-object v0, p0, Lw0/f;->v:Lw0/q;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lw0/f;->o()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lw0/f;->v:Lw0/q;

    .line 1
    iget-object v0, v0, Lw0/q;->H:Lw0/t;

    .line 2
    iget-object v1, v0, Lw0/t;->e:Ljava/util/HashMap;

    iget-object v2, p0, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz0/r;

    if-nez v1, :cond_0

    new-instance v1, Lz0/r;

    invoke-direct {v1}, Lz0/r;-><init>()V

    iget-object v0, v0, Lw0/t;->e:Ljava/util/HashMap;

    iget-object p0, p0, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v1

    .line 3
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Calling getViewModelStore() before a Fragment reaches onCreate() when using setMaxLifecycle(INITIALIZED) is not supported"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Can\'t access ViewModels from detached fragment"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final hashCode()I
    .locals 0

    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public final i()Lw0/q;
    .locals 3

    iget-object v0, p0, Lw0/f;->w:Lw0/n;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lw0/f;->x:Lw0/q;

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Fragment "

    const-string v2, " has not been attached yet."

    invoke-static {v1, p0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public j()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lw0/f;->w:Lw0/n;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 1
    :cond_0
    iget-object p0, p0, Lw0/n;->e:Landroid/content/Context;

    :goto_0
    return-object p0
.end method

.method public k()I
    .locals 0

    iget-object p0, p0, Lw0/f;->L:Lw0/f$b;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget p0, p0, Lw0/f$b;->b:I

    return p0
.end method

.method public l()V
    .locals 0

    iget-object p0, p0, Lw0/f;->L:Lw0/f$b;

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public m()I
    .locals 0

    iget-object p0, p0, Lw0/f;->L:Lw0/f$b;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget p0, p0, Lw0/f$b;->c:I

    return p0
.end method

.method public final n()Landroid/view/LayoutInflater;
    .locals 1

    iget-object v0, p0, Lw0/f;->N:Landroid/view/LayoutInflater;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lw0/f;->Q(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public final o()I
    .locals 2

    iget-object v0, p0, Lw0/f;->Q:Landroidx/lifecycle/c$c;

    sget-object v1, Landroidx/lifecycle/c$c;->e:Landroidx/lifecycle/c$c;

    if-eq v0, v1, :cond_1

    iget-object v1, p0, Lw0/f;->y:Lw0/f;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    iget-object p0, p0, Lw0/f;->y:Lw0/f;

    invoke-virtual {p0}, Lw0/f;->o()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    return p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lw0/f;->G:Z

    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 0

    invoke-virtual {p0}, Lw0/f;->T()Lw0/i;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    return-void
.end method

.method public onLowMemory()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/f;->G:Z

    return-void
.end method

.method public final p()Lw0/q;
    .locals 3

    iget-object v0, p0, Lw0/f;->v:Lw0/q;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Fragment "

    const-string v2, " not associated with a fragment manager."

    invoke-static {v1, p0, v2}, Lw0/e;->a(Ljava/lang/String;Lw0/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public q()I
    .locals 0

    iget-object p0, p0, Lw0/f;->L:Lw0/f$b;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget p0, p0, Lw0/f$b;->d:I

    return p0
.end method

.method public r()I
    .locals 0

    iget-object p0, p0, Lw0/f;->L:Lw0/f$b;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget p0, p0, Lw0/f$b;->e:I

    return p0
.end method

.method public final s()Landroid/content/res/Resources;
    .locals 0

    invoke-virtual {p0}, Lw0/f;->U()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method

.method public final t(I)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lw0/f;->s()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lw0/f;->z:I

    if-eqz v1, :cond_0

    const-string v1, " id=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lw0/f;->z:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v1, p0, Lw0/f;->B:Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v1, " tag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lw0/f;->B:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u(Z)Lw0/f;
    .locals 3

    if-eqz p1, :cond_0

    sget-object p1, Lx0/b;->a:Lx0/b;

    const-string p1, "fragment"

    .line 1
    invoke-static {p0, p1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lx0/d;

    invoke-direct {p1, p0}, Lx0/d;-><init>(Lw0/f;)V

    sget-object v0, Lx0/b;->a:Lx0/b;

    invoke-static {p1}, Lx0/b;->c(Lx0/h;)V

    invoke-static {p0}, Lx0/b;->a(Lw0/f;)Lx0/b$c;

    move-result-object v0

    .line 2
    iget-object v1, v0, Lx0/b$c;->a:Ljava/util/Set;

    .line 3
    sget-object v2, Lx0/b$a;->j:Lx0/b$a;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lx0/d;

    invoke-static {v0, v1, v2}, Lx0/b;->f(Lx0/b$c;Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0, p1}, Lx0/b;->b(Lx0/b$c;Lx0/h;)V

    .line 4
    :cond_0
    iget-object p1, p0, Lw0/f;->k:Lw0/f;

    if-eqz p1, :cond_1

    return-object p1

    :cond_1
    iget-object p1, p0, Lw0/f;->v:Lw0/q;

    if-eqz p1, :cond_2

    iget-object p0, p0, Lw0/f;->l:Ljava/lang/String;

    if-eqz p0, :cond_2

    invoke-virtual {p1, p0}, Lw0/q;->D(Ljava/lang/String;)Lw0/f;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public v()Lz0/h;
    .locals 1

    iget-object p0, p0, Lw0/f;->S:Lw0/c0;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Can\'t access the Fragment View\'s LifecycleOwner when getView() is null i.e., before onCreateView() or after onDestroyView()"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public w()V
    .locals 3

    .line 1
    new-instance v0, Landroidx/lifecycle/e;

    invoke-direct {v0, p0}, Landroidx/lifecycle/e;-><init>(Lz0/h;)V

    iput-object v0, p0, Lw0/f;->R:Landroidx/lifecycle/e;

    .line 2
    new-instance v0, Ld1/a;

    invoke-direct {v0, p0}, Ld1/a;-><init>(Ld1/b;)V

    .line 3
    iput-object v0, p0, Lw0/f;->V:Ld1/a;

    const/4 v0, 0x0

    iput-object v0, p0, Lw0/f;->U:Lz0/q$b;

    .line 4
    iget-object v1, p0, Lw0/f;->i:Ljava/lang/String;

    iput-object v1, p0, Lw0/f;->P:Ljava/lang/String;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lw0/f;->i:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lw0/f;->o:Z

    iput-boolean v1, p0, Lw0/f;->p:Z

    iput-boolean v1, p0, Lw0/f;->q:Z

    iput-boolean v1, p0, Lw0/f;->r:Z

    iput-boolean v1, p0, Lw0/f;->s:Z

    iput v1, p0, Lw0/f;->u:I

    iput-object v0, p0, Lw0/f;->v:Lw0/q;

    new-instance v2, Lw0/r;

    invoke-direct {v2}, Lw0/r;-><init>()V

    iput-object v2, p0, Lw0/f;->x:Lw0/q;

    iput-object v0, p0, Lw0/f;->w:Lw0/n;

    iput v1, p0, Lw0/f;->z:I

    iput v1, p0, Lw0/f;->A:I

    iput-object v0, p0, Lw0/f;->B:Ljava/lang/String;

    iput-boolean v1, p0, Lw0/f;->C:Z

    iput-boolean v1, p0, Lw0/f;->D:Z

    return-void
.end method

.method public final x()Z
    .locals 1

    iget-object v0, p0, Lw0/f;->w:Lw0/n;

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lw0/f;->o:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final y()Z
    .locals 2

    iget-boolean v0, p0, Lw0/f;->C:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lw0/f;->v:Lw0/q;

    if-eqz v0, :cond_2

    iget-object p0, p0, Lw0/f;->y:Lw0/f;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p0, :cond_0

    move p0, v1

    goto :goto_0

    .line 1
    :cond_0
    invoke-virtual {p0}, Lw0/f;->y()Z

    move-result p0

    :goto_0
    if-eqz p0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public final z()Z
    .locals 0

    iget p0, p0, Lw0/f;->u:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
