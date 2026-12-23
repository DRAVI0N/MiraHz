.class public Landroidx/lifecycle/LiveData$LifecycleBoundObserver;
.super Landroidx/lifecycle/LiveData$c;
.source ""

# interfaces
.implements Landroidx/lifecycle/d;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/lifecycle/LiveData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LifecycleBoundObserver"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/lifecycle/LiveData<",
        "TT;>.c;",
        "Landroidx/lifecycle/d;"
    }
.end annotation


# instance fields
.field public final e:Lz0/h;

.field public final synthetic f:Landroidx/lifecycle/LiveData;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/LiveData;Lz0/h;Lz0/l;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz0/h;",
            "Lz0/l<",
            "-TT;>;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->f:Landroidx/lifecycle/LiveData;

    invoke-direct {p0, p1, p3}, Landroidx/lifecycle/LiveData$c;-><init>(Landroidx/lifecycle/LiveData;Lz0/l;)V

    iput-object p2, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->e:Lz0/h;

    return-void
.end method


# virtual methods
.method public f(Lz0/h;Landroidx/lifecycle/c$b;)V
    .locals 1

    iget-object p1, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->e:Lz0/h;

    invoke-interface {p1}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/e;

    .line 1
    iget-object p1, p1, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 2
    sget-object p2, Landroidx/lifecycle/c$c;->d:Landroidx/lifecycle/c$c;

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->f:Landroidx/lifecycle/LiveData;

    iget-object p0, p0, Landroidx/lifecycle/LiveData$c;->a:Lz0/l;

    invoke-virtual {p1, p0}, Landroidx/lifecycle/LiveData;->h(Lz0/l;)V

    return-void

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eq p2, p1, :cond_1

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->k()Z

    move-result p2

    invoke-virtual {p0, p2}, Landroidx/lifecycle/LiveData$c;->h(Z)V

    iget-object p2, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->e:Lz0/h;

    invoke-interface {p2}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object p2

    check-cast p2, Landroidx/lifecycle/e;

    .line 3
    iget-object p2, p2, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    move-object v0, p2

    move-object p2, p1

    move-object p1, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method public i()V
    .locals 2

    iget-object v0, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->e:Lz0/h;

    invoke-interface {v0}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/e;

    const-string v1, "removeObserver"

    .line 1
    invoke-virtual {v0, v1}, Landroidx/lifecycle/e;->c(Ljava/lang/String;)V

    iget-object v0, v0, Landroidx/lifecycle/e;->a:Lo/a;

    invoke-virtual {v0, p0}, Lo/a;->e(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public j(Lz0/h;)Z
    .locals 0

    iget-object p0, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->e:Lz0/h;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public k()Z
    .locals 1

    iget-object p0, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->e:Lz0/h;

    invoke-interface {p0}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object p0

    check-cast p0, Landroidx/lifecycle/e;

    .line 1
    iget-object p0, p0, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 2
    sget-object v0, Landroidx/lifecycle/c$c;->g:Landroidx/lifecycle/c$c;

    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
