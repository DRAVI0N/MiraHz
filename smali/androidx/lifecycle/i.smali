.class public Landroidx/lifecycle/i;
.super Landroid/app/Fragment;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/lifecycle/i$b;,
        Landroidx/lifecycle/i$a;
    }
.end annotation


# instance fields
.field public d:Landroidx/lifecycle/i$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method

.method public static a(Landroid/app/Activity;Landroidx/lifecycle/c$b;)V
    .locals 2

    instance-of v0, p0, Lz0/i;

    const-string v1, "handleLifecycleEvent"

    if-eqz v0, :cond_0

    check-cast p0, Lz0/i;

    invoke-interface {p0}, Lz0/i;->a()Landroidx/lifecycle/e;

    move-result-object p0

    .line 1
    invoke-virtual {p0, v1}, Landroidx/lifecycle/e;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/lifecycle/c$b;->a()Landroidx/lifecycle/c$c;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/e;->f(Landroidx/lifecycle/c$c;)V

    return-void

    .line 2
    :cond_0
    instance-of v0, p0, Lz0/h;

    if-eqz v0, :cond_1

    check-cast p0, Lz0/h;

    invoke-interface {p0}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object p0

    instance-of v0, p0, Landroidx/lifecycle/e;

    if-eqz v0, :cond_1

    check-cast p0, Landroidx/lifecycle/e;

    .line 3
    invoke-virtual {p0, v1}, Landroidx/lifecycle/e;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/lifecycle/c$b;->a()Landroidx/lifecycle/c$c;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/e;->f(Landroidx/lifecycle/c$c;)V

    :cond_1
    return-void
.end method

.method public static b(Landroid/app/Activity;)V
    .locals 3

    invoke-static {p0}, Landroidx/lifecycle/i$b;->registerIn(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    const-string v0, "androidx.lifecycle.LifecycleDispatcher.report_fragment_tag"

    invoke-virtual {p0, v0}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    new-instance v2, Landroidx/lifecycle/i;

    invoke-direct {v2}, Landroidx/lifecycle/i;-><init>()V

    invoke-virtual {v1, v2, v0}, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    invoke-virtual {p0}, Landroid/app/FragmentManager;->executePendingTransactions()Z

    :cond_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Fragment;->onDestroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/lifecycle/i;->d:Landroidx/lifecycle/i$a;

    return-void
.end method

.method public onPause()V
    .locals 0

    invoke-super {p0}, Landroid/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    iget-object p0, p0, Landroidx/lifecycle/i;->d:Landroidx/lifecycle/i$a;

    if-eqz p0, :cond_0

    .line 1
    check-cast p0, Landroidx/lifecycle/g$b;

    .line 2
    iget-object p0, p0, Landroidx/lifecycle/g$b;->a:Landroidx/lifecycle/g;

    invoke-virtual {p0}, Landroidx/lifecycle/g;->b()V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Fragment;->onStart()V

    iget-object p0, p0, Landroidx/lifecycle/i;->d:Landroidx/lifecycle/i$a;

    if-eqz p0, :cond_0

    .line 1
    check-cast p0, Landroidx/lifecycle/g$b;

    .line 2
    iget-object p0, p0, Landroidx/lifecycle/g$b;->a:Landroidx/lifecycle/g;

    invoke-virtual {p0}, Landroidx/lifecycle/g;->e()V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Fragment;->onStop()V

    return-void
.end method
