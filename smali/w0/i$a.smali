.class public Lw0/i$a;
.super Lw0/n;
.source ""

# interfaces
.implements Lz0/s;
.implements Lc/c;
.implements Le/d;
.implements Ld1/b;
.implements Lw0/u;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lw0/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lw0/n<",
        "Lw0/i;",
        ">;",
        "Lz0/s;",
        "Lc/c;",
        "Le/d;",
        "Ld1/b;",
        "Lw0/u;"
    }
.end annotation


# instance fields
.field public final synthetic h:Lw0/i;


# direct methods
.method public constructor <init>(Lw0/i;)V
    .locals 0

    iput-object p1, p0, Lw0/i$a;->h:Lw0/i;

    invoke-direct {p0, p1}, Lw0/n;-><init>(Lw0/i;)V

    return-void
.end method


# virtual methods
.method public a()Landroidx/lifecycle/c;
    .locals 0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    iget-object p0, p0, Lw0/i;->m:Landroidx/lifecycle/e;

    return-object p0
.end method

.method public b(Lw0/q;Lw0/f;)V
    .locals 0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public c()Landroidx/activity/OnBackPressedDispatcher;
    .locals 0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    .line 1
    iget-object p0, p0, Landroidx/activity/ComponentActivity;->j:Landroidx/activity/OnBackPressedDispatcher;

    return-object p0
.end method

.method public d()Landroidx/savedstate/a;
    .locals 0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    .line 1
    iget-object p0, p0, Landroidx/activity/ComponentActivity;->g:Ld1/a;

    .line 2
    iget-object p0, p0, Ld1/a;->b:Landroidx/savedstate/a;

    return-object p0
.end method

.method public e()Landroidx/activity/result/a;
    .locals 0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    .line 1
    iget-object p0, p0, Landroidx/activity/ComponentActivity;->k:Landroidx/activity/result/a;

    return-object p0
.end method

.method public f(I)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public g()Z
    .locals 0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public h()Lz0/r;
    .locals 0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->h()Lz0/r;

    move-result-object p0

    return-object p0
.end method

.method public i()Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    return-object p0
.end method

.method public j()Landroid/view/LayoutInflater;
    .locals 1

    iget-object v0, p0, Lw0/i$a;->h:Lw0/i;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    invoke-virtual {v0, p0}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    return-object p0
.end method

.method public k()V
    .locals 0

    iget-object p0, p0, Lw0/i$a;->h:Lw0/i;

    invoke-virtual {p0}, Lw0/i;->q()V

    return-void
.end method
