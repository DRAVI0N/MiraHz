.class public abstract Lv3/c;
.super Lv3/a;
.source ""


# instance fields
.field public final e:Lt3/f;

.field public transient f:Lt3/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt3/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# virtual methods
.method public c()V
    .locals 3

    iget-object v0, p0, Lv3/c;->f:Lt3/d;

    if-eqz v0, :cond_0

    if-eq v0, p0, :cond_0

    .line 1
    iget-object v1, p0, Lv3/c;->e:Lt3/f;

    invoke-static {v1}, Lx/d;->b(Ljava/lang/Object;)V

    .line 2
    sget v2, Lt3/e;->c:I

    sget-object v2, Lt3/e$a;->d:Lt3/e$a;

    invoke-interface {v1, v2}, Lt3/f;->get(Lt3/f$c;)Lt3/f$b;

    move-result-object v1

    invoke-static {v1}, Lx/d;->b(Ljava/lang/Object;)V

    check-cast v1, Lt3/e;

    invoke-interface {v1, v0}, Lt3/e;->i(Lt3/d;)V

    :cond_0
    sget-object v0, Lv3/b;->d:Lv3/b;

    iput-object v0, p0, Lv3/c;->f:Lt3/d;

    return-void
.end method

.method public d()Lt3/f;
    .locals 0

    iget-object p0, p0, Lv3/c;->e:Lt3/f;

    invoke-static {p0}, Lx/d;->b(Ljava/lang/Object;)V

    return-object p0
.end method
