.class public final Ld1/a;
.super Ljava/lang/Object;
.source ""


# instance fields
.field public final a:Ld1/b;

.field public final b:Landroidx/savedstate/a;


# direct methods
.method public constructor <init>(Ld1/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld1/a;->a:Ld1/b;

    new-instance p1, Landroidx/savedstate/a;

    invoke-direct {p1}, Landroidx/savedstate/a;-><init>()V

    iput-object p1, p0, Ld1/a;->b:Landroidx/savedstate/a;

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Bundle;)V
    .locals 3

    iget-object v0, p0, Ld1/a;->a:Ld1/b;

    invoke-interface {v0}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroidx/lifecycle/e;

    .line 1
    iget-object v1, v1, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 2
    sget-object v2, Landroidx/lifecycle/c$c;->e:Landroidx/lifecycle/c$c;

    if-ne v1, v2, :cond_2

    new-instance v1, Landroidx/savedstate/Recreator;

    iget-object v2, p0, Ld1/a;->a:Ld1/b;

    invoke-direct {v1, v2}, Landroidx/savedstate/Recreator;-><init>(Ld1/b;)V

    invoke-virtual {v0, v1}, Landroidx/lifecycle/c;->a(Lz0/g;)V

    iget-object p0, p0, Ld1/a;->b:Landroidx/savedstate/a;

    .line 3
    iget-boolean v1, p0, Landroidx/savedstate/a;->c:Z

    if-nez v1, :cond_1

    if-eqz p1, :cond_0

    const-string v1, "androidx.lifecycle.BundlableSavedStateRegistry.key"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, p0, Landroidx/savedstate/a;->b:Landroid/os/Bundle;

    :cond_0
    new-instance p1, Landroidx/savedstate/SavedStateRegistry$1;

    invoke-direct {p1, p0}, Landroidx/savedstate/SavedStateRegistry$1;-><init>(Landroidx/savedstate/a;)V

    invoke-virtual {v0, p1}, Landroidx/lifecycle/c;->a(Lz0/g;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/savedstate/a;->c:Z

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "SavedStateRegistry was already restored."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 4
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Restarter must be created only during owner\'s initialization stage"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public b(Landroid/os/Bundle;)V
    .locals 3

    iget-object p0, p0, Ld1/a;->b:Landroidx/savedstate/a;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iget-object v1, p0, Landroidx/savedstate/a;->b:Landroid/os/Bundle;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_0
    iget-object p0, p0, Landroidx/savedstate/a;->a:Lo/b;

    invoke-virtual {p0}, Lo/b;->b()Lo/b$d;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Lo/b$d;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lo/b$d;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/savedstate/a$b;

    invoke-interface {v1}, Landroidx/savedstate/a$b;->a()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_0

    :cond_1
    const-string p0, "androidx.lifecycle.BundlableSavedStateRegistry.key"

    invoke-virtual {p1, p0, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method
