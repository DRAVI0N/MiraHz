.class public Lh/n;
.super Lw0/d;
.source ""


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lw0/d;-><init>()V

    return-void
.end method


# virtual methods
.method public f0(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 1

    new-instance p1, Lh/m;

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v0

    .line 1
    iget p0, p0, Lw0/d;->d0:I

    .line 2
    invoke-direct {p1, v0, p0}, Lh/m;-><init>(Landroid/content/Context;I)V

    return-object p1
.end method

.method public h0(Landroid/app/Dialog;I)V
    .locals 2

    instance-of v0, p1, Lh/m;

    if-eqz v0, :cond_2

    move-object p0, p1

    check-cast p0, Lh/m;

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v1, 0x2

    if-eq p2, v1, :cond_1

    const/4 v1, 0x3

    if-eq p2, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x18

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    :cond_1
    invoke-virtual {p0, v0}, Lh/m;->d(I)Z

    goto :goto_0

    :cond_2
    invoke-super {p0, p1, p2}, Lw0/d;->h0(Landroid/app/Dialog;I)V

    :goto_0
    return-void
.end method
