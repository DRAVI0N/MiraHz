.class public Lh/m;
.super Landroid/app/Dialog;
.source ""

# interfaces
.implements Lh/f;


# instance fields
.field public d:Lh/g;

.field public final e:Ll0/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4

    const/4 v0, 0x1

    const v1, 0x7f040134

    if-nez p2, :cond_0

    .line 1
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-virtual {v3, v1, v2, v0}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    goto :goto_0

    :cond_0
    move v2, p2

    .line 2
    :goto_0
    invoke-direct {p0, p1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    new-instance v2, Lh/m$a;

    invoke-direct {v2, p0}, Lh/m$a;-><init>(Lh/m;)V

    iput-object v2, p0, Lh/m;->e:Ll0/e;

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    if-nez p2, :cond_1

    .line 3
    new-instance p2, Landroid/util/TypedValue;

    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    invoke-virtual {p1, v1, p2, v0}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget p2, p2, Landroid/util/TypedValue;->resourceId:I

    .line 4
    :cond_1
    invoke-virtual {p0, p2}, Lh/g;->y(I)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lh/g;->l(Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public a()Lh/g;
    .locals 3

    iget-object v0, p0, Lh/m;->d:Lh/g;

    if-nez v0, :cond_0

    sget-object v0, Lh/g;->d:Lr/c;

    .line 1
    new-instance v0, Lh/h;

    .line 2
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-direct {v0, v1, v2, p0, p0}, Lh/h;-><init>(Landroid/content/Context;Landroid/view/Window;Lh/f;Ljava/lang/Object;)V

    .line 3
    iput-object v0, p0, Lh/m;->d:Lh/g;

    :cond_0
    iget-object p0, p0, Lh/m;->d:Lh/g;

    return-object p0
.end method

.method public addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lh/g;->c(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public b(Ll/a$a;)Ll/a;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public c(Landroid/view/KeyEvent;)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public d(I)Z
    .locals 0

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0, p1}, Lh/g;->t(I)Z

    move-result p0

    return p0
.end method

.method public dismiss()V
    .locals 0

    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0}, Lh/g;->m()V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    iget-object p0, p0, Lh/m;->e:Ll0/e;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 1
    :cond_0
    invoke-interface {p0, p1}, Ll0/e;->f(Landroid/view/KeyEvent;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public findViewById(I)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0, p1}, Lh/g;->e(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public g(Ll/a;)V
    .locals 0

    return-void
.end method

.method public i(Ll/a;)V
    .locals 0

    return-void
.end method

.method public invalidateOptionsMenu()V
    .locals 0

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0}, Lh/g;->j()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object v0

    invoke-virtual {v0}, Lh/g;->i()V

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0, p1}, Lh/g;->l(Landroid/os/Bundle;)V

    return-void
.end method

.method public onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0}, Lh/g;->r()V

    return-void
.end method

.method public setContentView(I)V
    .locals 0

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0, p1}, Lh/g;->u(I)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0, p1}, Lh/g;->v(Landroid/view/View;)V

    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lh/g;->w(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTitle(I)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Dialog;->setTitle(I)V

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lh/g;->z(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lh/m;->a()Lh/g;

    move-result-object p0

    invoke-virtual {p0, p1}, Lh/g;->z(Ljava/lang/CharSequence;)V

    return-void
.end method
