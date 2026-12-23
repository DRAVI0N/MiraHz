.class public Lh/t$d;
.super Ll/a;
.source ""

# interfaces
.implements Landroidx/appcompat/view/menu/e$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final f:Landroid/content/Context;

.field public final g:Landroidx/appcompat/view/menu/e;

.field public h:Ll/a$a;

.field public i:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic j:Lh/t;


# direct methods
.method public constructor <init>(Lh/t;Landroid/content/Context;Ll/a$a;)V
    .locals 0

    iput-object p1, p0, Lh/t$d;->j:Lh/t;

    invoke-direct {p0}, Ll/a;-><init>()V

    iput-object p2, p0, Lh/t$d;->f:Landroid/content/Context;

    iput-object p3, p0, Lh/t$d;->h:Ll/a$a;

    new-instance p1, Landroidx/appcompat/view/menu/e;

    invoke-direct {p1, p2}, Landroidx/appcompat/view/menu/e;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x1

    .line 1
    iput p2, p1, Landroidx/appcompat/view/menu/e;->l:I

    .line 2
    iput-object p1, p0, Lh/t$d;->g:Landroidx/appcompat/view/menu/e;

    .line 3
    iput-object p0, p1, Landroidx/appcompat/view/menu/e;->e:Landroidx/appcompat/view/menu/e$a;

    return-void
.end method


# virtual methods
.method public a(Landroidx/appcompat/view/menu/e;Landroid/view/MenuItem;)Z
    .locals 0

    iget-object p1, p0, Lh/t$d;->h:Ll/a$a;

    if-eqz p1, :cond_0

    invoke-interface {p1, p0, p2}, Ll/a$a;->b(Ll/a;Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public b(Landroidx/appcompat/view/menu/e;)V
    .locals 0

    iget-object p1, p0, Lh/t$d;->h:Ll/a$a;

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lh/t$d;->i()V

    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iget-object p0, p0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    .line 1
    iget-object p0, p0, Landroidx/appcompat/widget/a;->g:Landroidx/appcompat/widget/c;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/appcompat/widget/c;->n()Z

    :cond_1
    return-void
.end method

.method public c()V
    .locals 3

    iget-object v0, p0, Lh/t$d;->j:Lh/t;

    iget-object v1, v0, Lh/t;->i:Lh/t$d;

    if-eq v1, p0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, v0, Lh/t;->q:Z

    const/4 v2, 0x0

    xor-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_1

    iput-object p0, v0, Lh/t;->j:Ll/a;

    iget-object v1, p0, Lh/t$d;->h:Ll/a$a;

    iput-object v1, v0, Lh/t;->k:Ll/a$a;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lh/t$d;->h:Ll/a$a;

    invoke-interface {v0, p0}, Ll/a$a;->c(Ll/a;)V

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lh/t$d;->h:Ll/a$a;

    iget-object v1, p0, Lh/t$d;->j:Lh/t;

    invoke-virtual {v1, v2}, Lh/t;->q(Z)V

    iget-object v1, p0, Lh/t$d;->j:Lh/t;

    iget-object v1, v1, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    .line 1
    iget-object v2, v1, Landroidx/appcompat/widget/ActionBarContextView;->n:Landroid/view/View;

    if-nez v2, :cond_2

    invoke-virtual {v1}, Landroidx/appcompat/widget/ActionBarContextView;->h()V

    .line 2
    :cond_2
    iget-object v1, p0, Lh/t$d;->j:Lh/t;

    iget-object v2, v1, Lh/t;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    iget-boolean v1, v1, Lh/t;->v:Z

    invoke-virtual {v2, v1}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iput-object v0, p0, Lh/t;->i:Lh/t$d;

    return-void
.end method

.method public d()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lh/t$d;->i:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public e()Landroid/view/Menu;
    .locals 0

    iget-object p0, p0, Lh/t$d;->g:Landroidx/appcompat/view/menu/e;

    return-object p0
.end method

.method public f()Landroid/view/MenuInflater;
    .locals 1

    new-instance v0, Ll/g;

    iget-object p0, p0, Lh/t$d;->f:Landroid/content/Context;

    invoke-direct {v0, p0}, Ll/g;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public g()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iget-object p0, p0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarContextView;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public h()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iget-object p0, p0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarContextView;->getTitle()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public i()V
    .locals 2

    iget-object v0, p0, Lh/t$d;->j:Lh/t;

    iget-object v0, v0, Lh/t;->i:Lh/t$d;

    if-eq v0, p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lh/t$d;->g:Landroidx/appcompat/view/menu/e;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/e;->y()V

    :try_start_0
    iget-object v0, p0, Lh/t$d;->h:Ll/a$a;

    iget-object v1, p0, Lh/t$d;->g:Landroidx/appcompat/view/menu/e;

    invoke-interface {v0, p0, v1}, Ll/a$a;->d(Ll/a;Landroid/view/Menu;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lh/t$d;->g:Landroidx/appcompat/view/menu/e;

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/e;->x()V

    return-void

    :catchall_0
    move-exception v0

    iget-object p0, p0, Lh/t$d;->g:Landroidx/appcompat/view/menu/e;

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/e;->x()V

    throw v0
.end method

.method public j()Z
    .locals 0

    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iget-object p0, p0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    .line 1
    iget-boolean p0, p0, Landroidx/appcompat/widget/ActionBarContextView;->v:Z

    return p0
.end method

.method public k(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lh/t$d;->j:Lh/t;

    iget-object v0, v0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setCustomView(Landroid/view/View;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lh/t$d;->i:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public l(I)V
    .locals 1

    iget-object v0, p0, Lh/t$d;->j:Lh/t;

    iget-object v0, v0, Lh/t;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1
    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iget-object p0, p0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setSubtitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public m(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iget-object p0, p0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setSubtitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public n(I)V
    .locals 1

    iget-object v0, p0, Lh/t$d;->j:Lh/t;

    iget-object v0, v0, Lh/t;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1
    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iget-object p0, p0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public o(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iget-object p0, p0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public p(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Ll/a;->e:Z

    .line 2
    iget-object p0, p0, Lh/t$d;->j:Lh/t;

    iget-object p0, p0, Lh/t;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setTitleOptional(Z)V

    return-void
.end method
