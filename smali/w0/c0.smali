.class public Lw0/c0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ld1/b;
.implements Lz0/s;


# instance fields
.field public final d:Lz0/r;

.field public e:Landroidx/lifecycle/e;

.field public f:Ld1/a;


# direct methods
.method public constructor <init>(Lw0/f;Lz0/r;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lw0/c0;->e:Landroidx/lifecycle/e;

    iput-object p1, p0, Lw0/c0;->f:Ld1/a;

    iput-object p2, p0, Lw0/c0;->d:Lz0/r;

    return-void
.end method


# virtual methods
.method public a()Landroidx/lifecycle/c;
    .locals 0

    invoke-virtual {p0}, Lw0/c0;->e()V

    iget-object p0, p0, Lw0/c0;->e:Landroidx/lifecycle/e;

    return-object p0
.end method

.method public b(Landroidx/lifecycle/c$b;)V
    .locals 1

    iget-object p0, p0, Lw0/c0;->e:Landroidx/lifecycle/e;

    const-string v0, "handleLifecycleEvent"

    .line 1
    invoke-virtual {p0, v0}, Landroidx/lifecycle/e;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/lifecycle/c$b;->a()Landroidx/lifecycle/c$c;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/e;->f(Landroidx/lifecycle/c$c;)V

    return-void
.end method

.method public d()Landroidx/savedstate/a;
    .locals 0

    invoke-virtual {p0}, Lw0/c0;->e()V

    iget-object p0, p0, Lw0/c0;->f:Ld1/a;

    .line 1
    iget-object p0, p0, Ld1/a;->b:Landroidx/savedstate/a;

    return-object p0
.end method

.method public e()V
    .locals 1

    iget-object v0, p0, Lw0/c0;->e:Landroidx/lifecycle/e;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/lifecycle/e;

    invoke-direct {v0, p0}, Landroidx/lifecycle/e;-><init>(Lz0/h;)V

    iput-object v0, p0, Lw0/c0;->e:Landroidx/lifecycle/e;

    .line 1
    new-instance v0, Ld1/a;

    invoke-direct {v0, p0}, Ld1/a;-><init>(Ld1/b;)V

    .line 2
    iput-object v0, p0, Lw0/c0;->f:Ld1/a;

    :cond_0
    return-void
.end method

.method public h()Lz0/r;
    .locals 0

    invoke-virtual {p0}, Lw0/c0;->e()V

    iget-object p0, p0, Lw0/c0;->d:Lz0/r;

    return-object p0
.end method
