.class public Lz0/q;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lz0/q$b;,
        Lz0/q$e;,
        Lz0/q$c;,
        Lz0/q$d;,
        Lz0/q$a;
    }
.end annotation


# instance fields
.field public final a:Lz0/r;

.field public final b:Lz0/q$b;


# direct methods
.method public constructor <init>(Lz0/r;Lz0/q$b;)V
    .locals 1

    const-string v0, "store"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "factory"

    invoke-static {p2, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz0/q;->a:Lz0/r;

    iput-object p2, p0, Lz0/q;->b:Lz0/q$b;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Class;)Lz0/o;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lz0/o;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const-string v0, "modelClass"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    const-string v2, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    invoke-static {v2, v1}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "key"

    .line 1
    invoke-static {v1, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lz0/q;->a:Lz0/r;

    .line 2
    iget-object v0, v0, Lz0/r;->a:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz0/o;

    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "viewModel"

    if-eqz v2, :cond_2

    iget-object p0, p0, Lz0/q;->b:Lz0/q$b;

    instance-of p1, p0, Lz0/q$e;

    if-eqz p1, :cond_0

    check-cast p0, Lz0/q$e;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v0, v3}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lz0/q$e;->b(Lz0/o;)V

    :goto_1
    const-string p0, "null cannot be cast to non-null type T of androidx.lifecycle.ViewModelProvider.get"

    invoke-static {v0, p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_3

    :cond_2
    iget-object v0, p0, Lz0/q;->b:Lz0/q$b;

    instance-of v2, v0, Lz0/q$c;

    if-eqz v2, :cond_3

    check-cast v0, Lz0/q$c;

    invoke-virtual {v0, v1, p1}, Lz0/q$c;->c(Ljava/lang/String;Ljava/lang/Class;)Lz0/o;

    move-result-object p1

    goto :goto_2

    :cond_3
    invoke-interface {v0, p1}, Lz0/q$b;->a(Ljava/lang/Class;)Lz0/o;

    move-result-object p1

    :goto_2
    move-object v0, p1

    iget-object p0, p0, Lz0/q;->a:Lz0/r;

    .line 4
    iget-object p0, p0, Lz0/r;->a:Ljava/util/HashMap;

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lz0/o;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lz0/o;->a()V

    .line 5
    :cond_4
    invoke-static {v0, v3}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_3
    return-object v0

    .line 6
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Local and anonymous classes can not be ViewModels"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
