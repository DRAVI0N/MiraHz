.class public Ll/e;
.super Landroid/view/ActionMode;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ll/e$a;
    }
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ll/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ll/a;)V
    .locals 0

    invoke-direct {p0}, Landroid/view/ActionMode;-><init>()V

    iput-object p1, p0, Ll/e;->a:Landroid/content/Context;

    iput-object p2, p0, Ll/e;->b:Ll/a;

    return-void
.end method


# virtual methods
.method public finish()V
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0}, Ll/a;->c()V

    return-void
.end method

.method public getCustomView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0}, Ll/a;->d()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getMenu()Landroid/view/Menu;
    .locals 2

    new-instance v0, Lm/e;

    iget-object v1, p0, Ll/e;->a:Landroid/content/Context;

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0}, Ll/a;->e()Landroid/view/Menu;

    move-result-object p0

    check-cast p0, Lg0/a;

    invoke-direct {v0, v1, p0}, Lm/e;-><init>(Landroid/content/Context;Lg0/a;)V

    return-object v0
.end method

.method public getMenuInflater()Landroid/view/MenuInflater;
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0}, Ll/a;->f()Landroid/view/MenuInflater;

    move-result-object p0

    return-object p0
.end method

.method public getSubtitle()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0}, Ll/a;->g()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    .line 1
    iget-object p0, p0, Ll/a;->d:Ljava/lang/Object;

    return-object p0
.end method

.method public getTitle()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0}, Ll/a;->h()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public getTitleOptionalHint()Z
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    .line 1
    iget-boolean p0, p0, Ll/a;->e:Z

    return p0
.end method

.method public invalidate()V
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0}, Ll/a;->i()V

    return-void
.end method

.method public isTitleOptional()Z
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0}, Ll/a;->j()Z

    move-result p0

    return p0
.end method

.method public setCustomView(Landroid/view/View;)V
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0, p1}, Ll/a;->k(Landroid/view/View;)V

    return-void
.end method

.method public setSubtitle(I)V
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0, p1}, Ll/a;->l(I)V

    return-void
.end method

.method public setSubtitle(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0, p1}, Ll/a;->m(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    .line 1
    iput-object p1, p0, Ll/a;->d:Ljava/lang/Object;

    return-void
.end method

.method public setTitle(I)V
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0, p1}, Ll/a;->n(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0, p1}, Ll/a;->o(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitleOptionalHint(Z)V
    .locals 0

    iget-object p0, p0, Ll/e;->b:Ll/a;

    invoke-virtual {p0, p1}, Ll/a;->p(Z)V

    return-void
.end method
