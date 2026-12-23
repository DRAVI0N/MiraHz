.class public Lh/q;
.super Lh/a;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lh/q$d;,
        Lh/q$c;,
        Lh/q$e;
    }
.end annotation


# instance fields
.field public final a:Landroidx/appcompat/widget/h0;

.field public final b:Landroid/view/Window$Callback;

.field public final c:Lh/h$b;

.field public d:Z

.field public e:Z

.field public f:Z

.field public g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lh/a$b;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/Toolbar;Ljava/lang/CharSequence;Landroid/view/Window$Callback;)V
    .locals 3

    invoke-direct {p0}, Lh/a;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lh/q;->g:Ljava/util/ArrayList;

    new-instance v0, Lh/q$a;

    invoke-direct {v0, p0}, Lh/q$a;-><init>(Lh/q;)V

    iput-object v0, p0, Lh/q;->h:Ljava/lang/Runnable;

    new-instance v0, Lh/q$b;

    invoke-direct {v0, p0}, Lh/q$b;-><init>(Lh/q;)V

    .line 1
    new-instance v1, Landroidx/appcompat/widget/d1;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Landroidx/appcompat/widget/d1;-><init>(Landroidx/appcompat/widget/Toolbar;Z)V

    iput-object v1, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    .line 2
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    iput-object p3, p0, Lh/q;->b:Landroid/view/Window$Callback;

    .line 4
    iput-object p3, v1, Landroidx/appcompat/widget/d1;->l:Landroid/view/Window$Callback;

    .line 5
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setOnMenuItemClickListener(Landroidx/appcompat/widget/Toolbar$f;)V

    .line 6
    iget-boolean p1, v1, Landroidx/appcompat/widget/d1;->h:Z

    if-nez p1, :cond_0

    invoke-virtual {v1, p2}, Landroidx/appcompat/widget/d1;->y(Ljava/lang/CharSequence;)V

    .line 7
    :cond_0
    new-instance p1, Lh/q$e;

    invoke-direct {p1, p0}, Lh/q$e;-><init>(Lh/q;)V

    iput-object p1, p0, Lh/q;->c:Lh/h$b;

    return-void
.end method


# virtual methods
.method public a()Z
    .locals 0

    iget-object p0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {p0}, Landroidx/appcompat/widget/h0;->e()Z

    move-result p0

    return p0
.end method

.method public b()Z
    .locals 1

    iget-object v0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {v0}, Landroidx/appcompat/widget/h0;->u()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {p0}, Landroidx/appcompat/widget/h0;->collapseActionView()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public c(Z)V
    .locals 3

    iget-boolean v0, p0, Lh/q;->f:Z

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lh/q;->f:Z

    iget-object v0, p0, Lh/q;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lh/q;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh/a$b;

    invoke-interface {v2, p1}, Lh/a$b;->a(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public d()I
    .locals 0

    iget-object p0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {p0}, Landroidx/appcompat/widget/h0;->k()I

    move-result p0

    return p0
.end method

.method public e()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {p0}, Landroidx/appcompat/widget/h0;->d()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public f()Z
    .locals 2

    iget-object v0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {v0}, Landroidx/appcompat/widget/h0;->p()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Lh/q;->h:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {v0}, Landroidx/appcompat/widget/h0;->p()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object p0, p0, Lh/q;->h:Ljava/lang/Runnable;

    sget-object v1, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 1
    invoke-static {v0, p0}, Ll0/u$d;->m(Landroid/view/View;Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0
.end method

.method public g(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public h()V
    .locals 1

    iget-object v0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {v0}, Landroidx/appcompat/widget/h0;->p()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object p0, p0, Lh/q;->h:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public i(ILandroid/view/KeyEvent;)Z
    .locals 3

    invoke-virtual {p0}, Lh/q;->q()Landroid/view/Menu;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    invoke-static {v1}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    invoke-interface {p0, v2}, Landroid/view/Menu;->setQwertyMode(Z)V

    invoke-interface {p0, p1, p2, v0}, Landroid/view/Menu;->performShortcut(ILandroid/view/KeyEvent;I)Z

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public j(Landroid/view/KeyEvent;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1
    iget-object p0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {p0}, Landroidx/appcompat/widget/h0;->f()Z

    :cond_0
    return v0
.end method

.method public k()Z
    .locals 0

    iget-object p0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {p0}, Landroidx/appcompat/widget/h0;->f()Z

    move-result p0

    return p0
.end method

.method public l(Z)V
    .locals 0

    return-void
.end method

.method public m(Z)V
    .locals 2

    const/4 v0, 0x4

    if-eqz p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1
    :goto_0
    iget-object v1, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {v1}, Landroidx/appcompat/widget/h0;->k()I

    move-result v1

    iget-object p0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    and-int/2addr p1, v0

    const/4 v0, -0x5

    and-int/2addr v0, v1

    or-int/2addr p1, v0

    invoke-interface {p0, p1}, Landroidx/appcompat/widget/h0;->x(I)V

    return-void
.end method

.method public n(Z)V
    .locals 0

    return-void
.end method

.method public o(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {p0, p1}, Landroidx/appcompat/widget/h0;->setWindowTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final q()Landroid/view/Menu;
    .locals 3

    iget-boolean v0, p0, Lh/q;->e:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    new-instance v1, Lh/q$c;

    invoke-direct {v1, p0}, Lh/q$c;-><init>(Lh/q;)V

    new-instance v2, Lh/q$d;

    invoke-direct {v2, p0}, Lh/q$d;-><init>(Lh/q;)V

    invoke-interface {v0, v1, v2}, Landroidx/appcompat/widget/h0;->j(Landroidx/appcompat/view/menu/i$a;Landroidx/appcompat/view/menu/e$a;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lh/q;->e:Z

    :cond_0
    iget-object p0, p0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {p0}, Landroidx/appcompat/widget/h0;->m()Landroid/view/Menu;

    move-result-object p0

    return-object p0
.end method
