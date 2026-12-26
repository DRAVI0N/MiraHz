.class public final Li3/a;
.super Lz0/a;
.source ""


# instance fields
.field public final d:Ljava/lang/Integer;

.field public e:Landroid/content/SharedPreferences;

.field public final f:Lz0/k;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz0/k<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public g:Lz0/k;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz0/k<",
            "Ljava/util/List<",
            "Ld3/a;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Application;Ljava/lang/Integer;)V
    .locals 2

    const-string v0, "application"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lz0/a;-><init>(Landroid/app/Application;)V

    iput-object p2, p0, Li3/a;->d:Ljava/lang/Integer;

    new-instance p1, Lz0/k;

    invoke-direct {p1}, Lz0/k;-><init>()V

    iput-object p1, p0, Li3/a;->g:Lz0/k;

    .line 1
    iget-object p1, p0, Lz0/a;->c:Landroid/app/Application;

    const-string p2, "getApplication<Application>()"

    .line 2
    invoke-static {p1, p2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Lz0/k;

    const-string v0, ""

    invoke-direct {p2, v0}, Lz0/k;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Li3/a;->f:Lz0/k;

    invoke-virtual {p0}, Li3/a;->d()V

    invoke-virtual {p1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f1000e9

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v1, "context.getSharedPrefere\u2026ty.MODE_PRIVATE\n        )"

    invoke-static {p2, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Li3/a;->e:Landroid/content/SharedPreferences;

    invoke-virtual {p1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f10003f

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0, v0}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {p0, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final c(Ld3/a;)V
    .locals 3

    iget-object v0, p0, Li3/a;->e:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1
    iget v1, p1, Ld3/a;->f:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 2
    iget-object p1, p1, Ld3/a;->b:Ljava/lang/String;

    .line 3
    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p1, Ld3/a;->b:Ljava/lang/String;

    .line 5
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Li3/a;->g:Lz0/k;

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->d()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lz0/k;->i(Ljava/lang/Object;)V

    return-void
.end method

.method public final d()V
    .locals 11

    iget-object v0, p0, Li3/a;->g:Lz0/k;

    .line 1
    iget-object v1, p0, Lz0/a;->c:Landroid/app/Application;

    const-string v2, "this.getApplication()"

    .line 2
    invoke-static {v1, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lg3/b;->a(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Ld3/a;

    .line 3
    iget-object v7, p0, Li3/a;->d:Ljava/lang/Integer;

    if-eqz v7, :cond_1

    .line 4
    iget v6, v6, Ld3/a;->d:I

    .line 5
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-ne v6, v7, :cond_2

    :cond_1
    move v4, v5

    :cond_2
    if-eqz v4, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    # Fix175: dedupe by package at ViewModel layer, fresh list.
    # Dedicated registers v8/v9/v10 only: v4 holds const 0 and
    # v5 holds const 1, both still used below (new-array length
    # and size thresholds). Fix174 put the HashSet in v4 and
    # clobbered v5, so the verifier rejected the class
    # (HashSet where Integer expected) on every resume.
    new-instance v8, Ljava/util/ArrayList;
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V
    new-instance v9, Ljava/util/HashSet;
    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :fix175_dedupe_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v10
    if-eqz v10, :fix175_dedupe_done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v10
    move-object v6, v10
    check-cast v6, Ld3/a;
    iget-object v6, v6, Ld3/a;->b:Ljava/lang/String;
    invoke-virtual {v9, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :fix175_dedupe_loop
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :fix175_dedupe_loop
    :fix175_dedupe_done
    move-object v2, v8
    new-instance p0, Li3/a$a;

    invoke-direct {p0}, Li3/a$a;-><init>()V

    .line 6
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt v1, v5, :cond_4

    invoke-static {v2}, Lr3/g;->A(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    goto :goto_1

    :cond_4
    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>"

    invoke-static {v1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 7
    array-length v2, v1

    if-le v2, v5, :cond_5

    invoke-static {v1, p0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 8
    :cond_5
    invoke-static {v1}, Lr3/c;->v([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 9
    :goto_1
    invoke-virtual {v0, p0}, Lz0/k;->i(Ljava/lang/Object;)V

    return-void
.end method
