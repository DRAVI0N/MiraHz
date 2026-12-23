.class public Lw0/i;
.super Landroidx/activity/ComponentActivity;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lw0/i$a;
    }
.end annotation


# instance fields
.field public final l:Lw0/l;

.field public final m:Landroidx/lifecycle/e;

.field public n:Z

.field public o:Z

.field public p:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    new-instance v0, Lw0/i$a;

    invoke-direct {v0, p0}, Lw0/i$a;-><init>(Lw0/i;)V

    .line 1
    new-instance v1, Lw0/l;

    const-string v2, "callbacks == null"

    invoke-static {v0, v2}, Lg/b;->d(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v1, v0}, Lw0/l;-><init>(Lw0/n;)V

    .line 2
    iput-object v1, p0, Lw0/i;->l:Lw0/l;

    new-instance v0, Landroidx/lifecycle/e;

    invoke-direct {v0, p0}, Landroidx/lifecycle/e;-><init>(Lz0/h;)V

    iput-object v0, p0, Lw0/i;->m:Landroidx/lifecycle/e;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/i;->p:Z

    .line 3
    iget-object v0, p0, Landroidx/activity/ComponentActivity;->g:Ld1/a;

    .line 4
    iget-object v0, v0, Ld1/a;->b:Landroidx/savedstate/a;

    .line 5
    new-instance v1, Lw0/g;

    invoke-direct {v1, p0}, Lw0/g;-><init>(Lw0/i;)V

    const-string v2, "android:support:lifecycle"

    invoke-virtual {v0, v2, v1}, Landroidx/savedstate/a;->b(Ljava/lang/String;Landroidx/savedstate/a$b;)V

    new-instance v0, Lw0/h;

    invoke-direct {v0, p0}, Lw0/h;-><init>(Lw0/i;)V

    invoke-virtual {p0, v0}, Landroidx/activity/ComponentActivity;->k(Ld/b;)V

    return-void
.end method

.method public static p(Lw0/q;Landroidx/lifecycle/c$c;)Z
    .locals 7

    sget-object v0, Landroidx/lifecycle/c$c;->g:Landroidx/lifecycle/c$c;

    .line 1
    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->l()Ljava/util/List;

    move-result-object p0

    .line 2
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lw0/f;

    if-nez v3, :cond_1

    goto :goto_0

    .line 3
    :cond_1
    iget-object v4, v3, Lw0/f;->w:Lw0/n;

    if-nez v4, :cond_2

    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    invoke-virtual {v4}, Lw0/n;->i()Ljava/lang/Object;

    move-result-object v4

    :goto_1
    if-eqz v4, :cond_3

    .line 4
    invoke-virtual {v3}, Lw0/f;->i()Lw0/q;

    move-result-object v4

    invoke-static {v4, p1}, Lw0/i;->p(Lw0/q;Landroidx/lifecycle/c$c;)Z

    move-result v4

    or-int/2addr v2, v4

    :cond_3
    iget-object v4, v3, Lw0/f;->S:Lw0/c0;

    const-string v5, "setCurrentState"

    const/4 v6, 0x1

    if-eqz v4, :cond_5

    .line 5
    invoke-virtual {v4}, Lw0/c0;->e()V

    iget-object v4, v4, Lw0/c0;->e:Landroidx/lifecycle/e;

    .line 6
    iget-object v4, v4, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 7
    invoke-virtual {v4, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v4

    if-ltz v4, :cond_4

    move v4, v6

    goto :goto_2

    :cond_4
    move v4, v1

    :goto_2
    if-eqz v4, :cond_5

    .line 8
    iget-object v2, v3, Lw0/f;->S:Lw0/c0;

    .line 9
    iget-object v2, v2, Lw0/c0;->e:Landroidx/lifecycle/e;

    .line 10
    invoke-virtual {v2, v5}, Landroidx/lifecycle/e;->c(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Landroidx/lifecycle/e;->f(Landroidx/lifecycle/c$c;)V

    move v2, v6

    .line 11
    :cond_5
    iget-object v4, v3, Lw0/f;->R:Landroidx/lifecycle/e;

    .line 12
    iget-object v4, v4, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 13
    invoke-virtual {v4, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v4

    if-ltz v4, :cond_6

    move v4, v6

    goto :goto_3

    :cond_6
    move v4, v1

    :goto_3
    if-eqz v4, :cond_0

    .line 14
    iget-object v2, v3, Lw0/f;->R:Landroidx/lifecycle/e;

    .line 15
    invoke-virtual {v2, v5}, Landroidx/lifecycle/e;->c(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Landroidx/lifecycle/e;->f(Landroidx/lifecycle/c$c;)V

    move v2, v6

    goto :goto_0

    :cond_7
    return v2
.end method


# virtual methods
.method public dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 2

    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "Local FragmentActivity "

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, " State:"

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mCreated="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Lw0/i;->n:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    const-string v1, " mResumed="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Lw0/i;->o:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    const-string v1, " mStopped="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Lw0/i;->p:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {p0}, La1/a;->b(Lz0/h;)La1/a;

    move-result-object v1

    invoke-virtual {v1, v0, p2, p3, p4}, La1/a;->a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    :cond_0
    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    .line 2
    invoke-virtual {p0, p1, p2, p3, p4}, Lw0/q;->w(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public o()Lw0/q;
    .locals 0

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    return-object p0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    invoke-virtual {v0}, Lw0/l;->a()V

    invoke-super {p0, p1, p2, p3}, Landroidx/activity/ComponentActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    invoke-virtual {v0}, Lw0/l;->a()V

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0, p1}, Lw0/q;->h(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    iget-object p1, p0, Lw0/i;->m:Landroidx/lifecycle/e;

    sget-object v0, Landroidx/lifecycle/c$b;->ON_CREATE:Landroidx/lifecycle/c$b;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0}, Lw0/q;->j()V

    return-void
.end method

.method public onCreatePanelMenu(ILandroid/view/Menu;)Z
    .locals 1

    if-nez p1, :cond_0

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result p1

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    invoke-virtual {p0}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p0

    .line 1
    iget-object v0, v0, Lw0/l;->a:Lw0/n;

    iget-object v0, v0, Lw0/n;->g:Lw0/q;

    invoke-virtual {v0, p2, p0}, Lw0/q;->k(Landroid/view/Menu;Landroid/view/MenuInflater;)Z

    move-result p0

    or-int/2addr p0, p1

    return p0

    .line 2
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    .line 2
    iget-object v0, v0, Lw0/l;->a:Lw0/n;

    iget-object v0, v0, Lw0/n;->g:Lw0/q;

    .line 3
    iget-object v0, v0, Lw0/q;->f:Lw0/o;

    .line 4
    invoke-virtual {v0, p1, p2, p3, p4}, Lw0/o;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    .line 5
    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 2

    .line 6
    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    .line 7
    iget-object v0, v0, Lw0/l;->a:Lw0/n;

    iget-object v0, v0, Lw0/n;->g:Lw0/q;

    .line 8
    iget-object v0, v0, Lw0/q;->f:Lw0/o;

    const/4 v1, 0x0

    .line 9
    invoke-virtual {v0, v1, p1, p2, p3}, Lw0/o;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    .line 10
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object v0, v0, Lw0/l;->a:Lw0/n;

    iget-object v0, v0, Lw0/n;->g:Lw0/q;

    invoke-virtual {v0}, Lw0/q;->l()V

    .line 2
    iget-object p0, p0, Lw0/i;->m:Landroidx/lifecycle/e;

    sget-object v0, Landroidx/lifecycle/c$b;->ON_DESTROY:Landroidx/lifecycle/c$b;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onLowMemory()V

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0}, Lw0/q;->m()V

    return-void
.end method

.method public onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 1

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_2

    const/4 v0, 0x6

    if-eq p1, v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0, p2}, Lw0/q;->i(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    .line 2
    :cond_2
    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 3
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0, p2}, Lw0/q;->p(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public onMultiWindowModeChanged(Z)V
    .locals 0

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0, p1}, Lw0/q;->n(Z)V

    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/annotation/SuppressLint;
            value = {
                "UnknownNullness"
            }
        .end annotation
    .end param

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    invoke-virtual {v0}, Lw0/l;->a()V

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    return-void
.end method

.method public onPanelClosed(ILandroid/view/Menu;)V
    .locals 1

    if-nez p1, :cond_0

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object v0, v0, Lw0/l;->a:Lw0/n;

    iget-object v0, v0, Lw0/n;->g:Lw0/q;

    invoke-virtual {v0, p2}, Lw0/q;->q(Landroid/view/Menu;)V

    .line 2
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onPanelClosed(ILandroid/view/Menu;)V

    return-void
.end method

.method public onPause()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lw0/i;->o:Z

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object v0, v0, Lw0/l;->a:Lw0/n;

    iget-object v0, v0, Lw0/n;->g:Lw0/q;

    const/4 v1, 0x5

    .line 2
    invoke-virtual {v0, v1}, Lw0/q;->u(I)V

    .line 3
    iget-object p0, p0, Lw0/i;->m:Landroidx/lifecycle/e;

    sget-object v0, Landroidx/lifecycle/c$b;->ON_PAUSE:Landroidx/lifecycle/c$b;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    return-void
.end method

.method public onPictureInPictureModeChanged(Z)V
    .locals 0

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0, p1}, Lw0/q;->s(Z)V

    return-void
.end method

.method public onPostResume()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onPostResume()V

    .line 1
    iget-object v0, p0, Lw0/i;->m:Landroidx/lifecycle/e;

    sget-object v1, Landroidx/lifecycle/c$b;->ON_RESUME:Landroidx/lifecycle/c$b;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 2
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lw0/q;->A:Z

    iput-boolean v0, p0, Lw0/q;->B:Z

    iget-object v1, p0, Lw0/q;->H:Lw0/t;

    .line 4
    iput-boolean v0, v1, Lw0/t;->h:Z

    const/4 v0, 0x7

    .line 5
    invoke-virtual {p0, v0}, Lw0/q;->u(I)V

    return-void
.end method

.method public onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result p1

    .line 2
    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 3
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0, p3}, Lw0/q;->t(Landroid/view/Menu;)Z

    move-result p0

    or-int/2addr p0, p1

    return p0

    .line 4
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    invoke-virtual {v0}, Lw0/l;->a()V

    invoke-super {p0, p1, p2, p3}, Landroidx/activity/ComponentActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void
.end method

.method public onResume()V
    .locals 1

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    invoke-virtual {v0}, Lw0/l;->a()V

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/i;->o:Z

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0, v0}, Lw0/q;->A(Z)Z

    return-void
.end method

.method public onStart()V
    .locals 4

    iget-object v0, p0, Lw0/i;->l:Lw0/l;

    invoke-virtual {v0}, Lw0/l;->a()V

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lw0/i;->p:Z

    iget-boolean v1, p0, Lw0/i;->n:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    iput-boolean v2, p0, Lw0/i;->n:Z

    iget-object v1, p0, Lw0/i;->l:Lw0/l;

    .line 1
    iget-object v1, v1, Lw0/l;->a:Lw0/n;

    iget-object v1, v1, Lw0/n;->g:Lw0/q;

    .line 2
    iput-boolean v0, v1, Lw0/q;->A:Z

    iput-boolean v0, v1, Lw0/q;->B:Z

    iget-object v3, v1, Lw0/q;->H:Lw0/t;

    .line 3
    iput-boolean v0, v3, Lw0/t;->h:Z

    const/4 v3, 0x4

    .line 4
    invoke-virtual {v1, v3}, Lw0/q;->u(I)V

    .line 5
    :cond_0
    iget-object v1, p0, Lw0/i;->l:Lw0/l;

    .line 6
    iget-object v1, v1, Lw0/l;->a:Lw0/n;

    iget-object v1, v1, Lw0/n;->g:Lw0/q;

    invoke-virtual {v1, v2}, Lw0/q;->A(Z)Z

    .line 7
    iget-object v1, p0, Lw0/i;->m:Landroidx/lifecycle/e;

    sget-object v2, Landroidx/lifecycle/c$b;->ON_START:Landroidx/lifecycle/c$b;

    invoke-virtual {v1, v2}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 8
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    .line 9
    iput-boolean v0, p0, Lw0/q;->A:Z

    iput-boolean v0, p0, Lw0/q;->B:Z

    iget-object v1, p0, Lw0/q;->H:Lw0/t;

    .line 10
    iput-boolean v0, v1, Lw0/t;->h:Z

    const/4 v0, 0x5

    .line 11
    invoke-virtual {p0, v0}, Lw0/q;->u(I)V

    return-void
.end method

.method public onStateNotSaved()V
    .locals 0

    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    invoke-virtual {p0}, Lw0/l;->a()V

    return-void
.end method

.method public onStop()V
    .locals 3

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/i;->p:Z

    .line 1
    :cond_0
    invoke-virtual {p0}, Lw0/i;->o()Lw0/q;

    move-result-object v1

    sget-object v2, Landroidx/lifecycle/c$c;->f:Landroidx/lifecycle/c$c;

    invoke-static {v1, v2}, Lw0/i;->p(Lw0/q;Landroidx/lifecycle/c$c;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2
    iget-object v1, p0, Lw0/i;->l:Lw0/l;

    .line 3
    iget-object v1, v1, Lw0/l;->a:Lw0/n;

    iget-object v1, v1, Lw0/n;->g:Lw0/q;

    .line 4
    iput-boolean v0, v1, Lw0/q;->B:Z

    iget-object v2, v1, Lw0/q;->H:Lw0/t;

    .line 5
    iput-boolean v0, v2, Lw0/t;->h:Z

    const/4 v0, 0x4

    .line 6
    invoke-virtual {v1, v0}, Lw0/q;->u(I)V

    .line 7
    iget-object p0, p0, Lw0/i;->m:Landroidx/lifecycle/e;

    sget-object v0, Landroidx/lifecycle/c$b;->ON_STOP:Landroidx/lifecycle/c$b;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    return-void
.end method

.method public q()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Landroid/app/Activity;->invalidateOptionsMenu()V

    return-void
.end method
