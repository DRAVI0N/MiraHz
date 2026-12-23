.class public Landroidx/lifecycle/e;
.super Landroidx/lifecycle/c;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/lifecycle/e$a;
    }
.end annotation


# instance fields
.field public a:Lo/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lo/a<",
            "Lz0/g;",
            "Landroidx/lifecycle/e$a;",
            ">;"
        }
    .end annotation
.end field

.field public b:Landroidx/lifecycle/c$c;

.field public final c:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lz0/h;",
            ">;"
        }
    .end annotation
.end field

.field public d:I

.field public e:Z

.field public f:Z

.field public g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/lifecycle/c$c;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Z


# direct methods
.method public constructor <init>(Lz0/h;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/lifecycle/c;-><init>()V

    new-instance v0, Lo/a;

    invoke-direct {v0}, Lo/a;-><init>()V

    iput-object v0, p0, Landroidx/lifecycle/e;->a:Lo/a;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/lifecycle/e;->d:I

    iput-boolean v0, p0, Landroidx/lifecycle/e;->e:Z

    iput-boolean v0, p0, Landroidx/lifecycle/e;->f:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/lifecycle/e;->g:Ljava/util/ArrayList;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/lifecycle/e;->c:Ljava/lang/ref/WeakReference;

    sget-object p1, Landroidx/lifecycle/c$c;->e:Landroidx/lifecycle/c$c;

    iput-object p1, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/lifecycle/e;->h:Z

    return-void
.end method

.method public static e(Landroidx/lifecycle/c$c;Landroidx/lifecycle/c$c;)Landroidx/lifecycle/c$c;
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-gez v0, :cond_0

    move-object p0, p1

    :cond_0
    return-object p0
.end method


# virtual methods
.method public a(Lz0/g;)V
    .locals 6

    const-string v0, "addObserver"

    invoke-virtual {p0, v0}, Landroidx/lifecycle/e;->c(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    sget-object v1, Landroidx/lifecycle/c$c;->d:Landroidx/lifecycle/c$c;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v1, Landroidx/lifecycle/c$c;->e:Landroidx/lifecycle/c$c;

    :goto_0
    new-instance v0, Landroidx/lifecycle/e$a;

    invoke-direct {v0, p1, v1}, Landroidx/lifecycle/e$a;-><init>(Lz0/g;Landroidx/lifecycle/c$c;)V

    iget-object v1, p0, Landroidx/lifecycle/e;->a:Lo/a;

    invoke-virtual {v1, p1, v0}, Lo/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/e$a;

    if-eqz v1, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Landroidx/lifecycle/e;->c:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz0/h;

    if-nez v1, :cond_2

    return-void

    :cond_2
    iget v2, p0, Landroidx/lifecycle/e;->d:I

    const/4 v3, 0x1

    if-nez v2, :cond_4

    iget-boolean v2, p0, Landroidx/lifecycle/e;->e:Z

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    move v2, v3

    :goto_2
    invoke-virtual {p0, p1}, Landroidx/lifecycle/e;->b(Lz0/g;)Landroidx/lifecycle/c$c;

    move-result-object v4

    iget v5, p0, Landroidx/lifecycle/e;->d:I

    add-int/2addr v5, v3

    iput v5, p0, Landroidx/lifecycle/e;->d:I

    :goto_3
    iget-object v5, v0, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    invoke-virtual {v5, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v4

    if-gez v4, :cond_6

    iget-object v4, p0, Landroidx/lifecycle/e;->a:Lo/a;

    .line 1
    iget-object v4, v4, Lo/a;->h:Ljava/util/HashMap;

    invoke-virtual {v4, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 2
    iget-object v4, v0, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    .line 3
    iget-object v5, p0, Landroidx/lifecycle/e;->g:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4
    iget-object v4, v0, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    invoke-static {v4}, Landroidx/lifecycle/c$b;->b(Landroidx/lifecycle/c$c;)Landroidx/lifecycle/c$b;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v0, v1, v4}, Landroidx/lifecycle/e$a;->a(Lz0/h;Landroidx/lifecycle/c$b;)V

    invoke-virtual {p0}, Landroidx/lifecycle/e;->g()V

    invoke-virtual {p0, p1}, Landroidx/lifecycle/e;->b(Lz0/g;)Landroidx/lifecycle/c$c;

    move-result-object v4

    goto :goto_3

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "no event up from "

    invoke-static {p1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, v0, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    if-nez v2, :cond_7

    invoke-virtual {p0}, Landroidx/lifecycle/e;->h()V

    :cond_7
    iget p1, p0, Landroidx/lifecycle/e;->d:I

    sub-int/2addr p1, v3

    iput p1, p0, Landroidx/lifecycle/e;->d:I

    return-void
.end method

.method public final b(Lz0/g;)Landroidx/lifecycle/c$c;
    .locals 3

    iget-object v0, p0, Landroidx/lifecycle/e;->a:Lo/a;

    .line 1
    iget-object v1, v0, Lo/a;->h:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 2
    iget-object v0, v0, Lo/a;->h:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo/b$c;

    iget-object p1, p1, Lo/b$c;->g:Lo/b$c;

    goto :goto_0

    :cond_0
    move-object p1, v2

    :goto_0
    if-eqz p1, :cond_1

    .line 3
    iget-object p1, p1, Lo/b$c;->e:Ljava/lang/Object;

    .line 4
    check-cast p1, Landroidx/lifecycle/e$a;

    iget-object p1, p1, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    goto :goto_1

    :cond_1
    move-object p1, v2

    :goto_1
    iget-object v0, p0, Landroidx/lifecycle/e;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Landroidx/lifecycle/e;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroidx/lifecycle/c$c;

    :cond_2
    iget-object p0, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    invoke-static {p0, p1}, Landroidx/lifecycle/e;->e(Landroidx/lifecycle/c$c;Landroidx/lifecycle/c$c;)Landroidx/lifecycle/c$c;

    move-result-object p0

    invoke-static {p0, v2}, Landroidx/lifecycle/e;->e(Landroidx/lifecycle/c$c;Landroidx/lifecycle/c$c;)Landroidx/lifecycle/c$c;

    move-result-object p0

    return-object p0
.end method

.method public final c(Ljava/lang/String;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "RestrictedApi"
        }
    .end annotation

    iget-boolean p0, p0, Landroidx/lifecycle/e;->h:Z

    if-eqz p0, :cond_1

    invoke-static {}, Ln/a;->e()Ln/a;

    move-result-object p0

    invoke-virtual {p0}, Ln/a;->a()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Method "

    const-string v1, " must be called on the main thread"

    invoke-static {v0, p1, v1}, Ls/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public d(Landroidx/lifecycle/c$b;)V
    .locals 1

    const-string v0, "handleLifecycleEvent"

    invoke-virtual {p0, v0}, Landroidx/lifecycle/e;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/lifecycle/c$b;->a()Landroidx/lifecycle/c$c;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/e;->f(Landroidx/lifecycle/c$c;)V

    return-void
.end method

.method public final f(Landroidx/lifecycle/c$c;)V
    .locals 1

    iget-object v0, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    iget-boolean p1, p0, Landroidx/lifecycle/e;->e:Z

    const/4 v0, 0x1

    if-nez p1, :cond_2

    iget p1, p0, Landroidx/lifecycle/e;->d:I

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    iput-boolean v0, p0, Landroidx/lifecycle/e;->e:Z

    invoke-virtual {p0}, Landroidx/lifecycle/e;->h()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/lifecycle/e;->e:Z

    return-void

    :cond_2
    :goto_0
    iput-boolean v0, p0, Landroidx/lifecycle/e;->f:Z

    return-void
.end method

.method public final g()V
    .locals 1

    iget-object p0, p0, Landroidx/lifecycle/e;->g:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public final h()V
    .locals 7

    iget-object v0, p0, Landroidx/lifecycle/e;->c:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz0/h;

    if-eqz v0, :cond_c

    .line 1
    :cond_0
    iget-object v1, p0, Landroidx/lifecycle/e;->a:Lo/a;

    .line 2
    iget v2, v1, Lo/b;->g:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_1

    goto :goto_0

    .line 3
    :cond_1
    iget-object v2, v1, Lo/b;->d:Lo/b$c;

    .line 4
    iget-object v2, v2, Lo/b$c;->e:Ljava/lang/Object;

    .line 5
    check-cast v2, Landroidx/lifecycle/e$a;

    iget-object v2, v2, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    .line 6
    iget-object v5, v1, Lo/b;->e:Lo/b$c;

    .line 7
    iget-object v5, v5, Lo/b$c;->e:Ljava/lang/Object;

    .line 8
    check-cast v5, Landroidx/lifecycle/e$a;

    iget-object v5, v5, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    if-ne v2, v5, :cond_2

    iget-object v2, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    if-ne v2, v5, :cond_2

    goto :goto_0

    :cond_2
    move v3, v4

    .line 9
    :goto_0
    iput-boolean v4, p0, Landroidx/lifecycle/e;->f:Z

    if-nez v3, :cond_b

    iget-object v2, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 10
    iget-object v1, v1, Lo/b;->d:Lo/b$c;

    .line 11
    iget-object v1, v1, Lo/b$c;->e:Ljava/lang/Object;

    .line 12
    check-cast v1, Landroidx/lifecycle/e$a;

    iget-object v1, v1, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    invoke-virtual {v2, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-gez v1, :cond_8

    .line 13
    iget-object v1, p0, Landroidx/lifecycle/e;->a:Lo/a;

    .line 14
    new-instance v2, Lo/b$b;

    iget-object v3, v1, Lo/b;->e:Lo/b$c;

    iget-object v4, v1, Lo/b;->d:Lo/b$c;

    invoke-direct {v2, v3, v4}, Lo/b$b;-><init>(Lo/b$c;Lo/b$c;)V

    iget-object v1, v1, Lo/b;->f:Ljava/util/WeakHashMap;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    :cond_3
    invoke-virtual {v2}, Lo/b$e;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-boolean v1, p0, Landroidx/lifecycle/e;->f:Z

    if-nez v1, :cond_8

    invoke-virtual {v2}, Lo/b$e;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/lifecycle/e$a;

    :goto_1
    iget-object v4, v3, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    iget-object v5, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    invoke-virtual {v4, v5}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v4

    if-lez v4, :cond_3

    iget-boolean v4, p0, Landroidx/lifecycle/e;->f:Z

    if-nez v4, :cond_3

    iget-object v4, p0, Landroidx/lifecycle/e;->a:Lo/a;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz0/g;

    invoke-virtual {v4, v5}, Lo/a;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, v3, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    .line 16
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    const/4 v5, 0x2

    if-eq v4, v5, :cond_6

    const/4 v5, 0x3

    if-eq v4, v5, :cond_5

    const/4 v5, 0x4

    if-eq v4, v5, :cond_4

    const/4 v4, 0x0

    goto :goto_2

    :cond_4
    sget-object v4, Landroidx/lifecycle/c$b;->ON_PAUSE:Landroidx/lifecycle/c$b;

    goto :goto_2

    :cond_5
    sget-object v4, Landroidx/lifecycle/c$b;->ON_STOP:Landroidx/lifecycle/c$b;

    goto :goto_2

    :cond_6
    sget-object v4, Landroidx/lifecycle/c$b;->ON_DESTROY:Landroidx/lifecycle/c$b;

    :goto_2
    if-eqz v4, :cond_7

    .line 17
    invoke-virtual {v4}, Landroidx/lifecycle/c$b;->a()Landroidx/lifecycle/c$c;

    move-result-object v5

    .line 18
    iget-object v6, p0, Landroidx/lifecycle/e;->g:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 19
    invoke-virtual {v3, v0, v4}, Landroidx/lifecycle/e$a;->a(Lz0/h;Landroidx/lifecycle/c$b;)V

    invoke-virtual {p0}, Landroidx/lifecycle/e;->g()V

    goto :goto_1

    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "no event down from "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v3, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 20
    :cond_8
    iget-object v1, p0, Landroidx/lifecycle/e;->a:Lo/a;

    .line 21
    iget-object v1, v1, Lo/b;->e:Lo/b$c;

    .line 22
    iget-boolean v2, p0, Landroidx/lifecycle/e;->f:Z

    if-nez v2, :cond_0

    if-eqz v1, :cond_0

    iget-object v2, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 23
    iget-object v1, v1, Lo/b$c;->e:Ljava/lang/Object;

    .line 24
    check-cast v1, Landroidx/lifecycle/e$a;

    iget-object v1, v1, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    invoke-virtual {v2, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-lez v1, :cond_0

    .line 25
    iget-object v1, p0, Landroidx/lifecycle/e;->a:Lo/a;

    invoke-virtual {v1}, Lo/b;->b()Lo/b$d;

    move-result-object v1

    :cond_9
    invoke-virtual {v1}, Lo/b$d;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Landroidx/lifecycle/e;->f:Z

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lo/b$d;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/lifecycle/e$a;

    :goto_3
    iget-object v4, v3, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    iget-object v5, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    invoke-virtual {v4, v5}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v4

    if-gez v4, :cond_9

    iget-boolean v4, p0, Landroidx/lifecycle/e;->f:Z

    if-nez v4, :cond_9

    iget-object v4, p0, Landroidx/lifecycle/e;->a:Lo/a;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz0/g;

    invoke-virtual {v4, v5}, Lo/a;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    iget-object v4, v3, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    .line 26
    iget-object v5, p0, Landroidx/lifecycle/e;->g:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 27
    iget-object v4, v3, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    invoke-static {v4}, Landroidx/lifecycle/c$b;->b(Landroidx/lifecycle/c$c;)Landroidx/lifecycle/c$b;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-virtual {v3, v0, v4}, Landroidx/lifecycle/e$a;->a(Lz0/h;Landroidx/lifecycle/c$b;)V

    invoke-virtual {p0}, Landroidx/lifecycle/e;->g()V

    goto :goto_3

    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "no event up from "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v3, Landroidx/lifecycle/e$a;->a:Landroidx/lifecycle/c$c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    return-void

    .line 28
    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "LifecycleOwner of this LifecycleRegistry is alreadygarbage collected. It is too late to change lifecycle state."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
