.class public Lw0/d$e;
.super Lw0/j;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lw0/d;->e()Lw0/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lw0/j;

.field public final synthetic b:Lw0/d;


# direct methods
.method public constructor <init>(Lw0/d;Lw0/j;)V
    .locals 0

    iput-object p1, p0, Lw0/d$e;->b:Lw0/d;

    iput-object p2, p0, Lw0/d$e;->a:Lw0/j;

    invoke-direct {p0}, Lw0/j;-><init>()V

    return-void
.end method


# virtual methods
.method public f(I)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lw0/d$e;->a:Lw0/j;

    invoke-virtual {v0}, Lw0/j;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lw0/d$e;->a:Lw0/j;

    invoke-virtual {p0, p1}, Lw0/j;->f(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p0, p0, Lw0/d$e;->b:Lw0/d;

    .line 1
    iget-object p0, p0, Lw0/d;->j0:Landroid/app/Dialog;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public g()Z
    .locals 1

    iget-object v0, p0, Lw0/d$e;->a:Lw0/j;

    invoke-virtual {v0}, Lw0/j;->g()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lw0/d$e;->b:Lw0/d;

    .line 1
    iget-boolean p0, p0, Lw0/d;->n0:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
