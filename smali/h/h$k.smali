.class public final Lh/h$k;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroidx/appcompat/view/menu/i$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "k"
.end annotation


# instance fields
.field public final synthetic d:Lh/h;


# direct methods
.method public constructor <init>(Lh/h;)V
    .locals 0

    iput-object p1, p0, Lh/h$k;->d:Lh/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Landroidx/appcompat/view/menu/e;Z)V
    .locals 4

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/e;->k()Landroidx/appcompat/view/menu/e;

    move-result-object v0

    const/4 v1, 0x1

    if-eq v0, p1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lh/h$k;->d:Lh/h;

    if-eqz v2, :cond_1

    move-object p1, v0

    :cond_1
    invoke-virtual {v3, p1}, Lh/h;->M(Landroid/view/Menu;)Lh/h$j;

    move-result-object p1

    if-eqz p1, :cond_3

    if-eqz v2, :cond_2

    iget-object p2, p0, Lh/h$k;->d:Lh/h;

    iget v2, p1, Lh/h$j;->a:I

    invoke-virtual {p2, v2, p1, v0}, Lh/h;->D(ILh/h$j;Landroid/view/Menu;)V

    iget-object p0, p0, Lh/h$k;->d:Lh/h;

    invoke-virtual {p0, p1, v1}, Lh/h;->F(Lh/h$j;Z)V

    goto :goto_1

    :cond_2
    iget-object p0, p0, Lh/h$k;->d:Lh/h;

    invoke-virtual {p0, p1, p2}, Lh/h;->F(Lh/h$j;Z)V

    :cond_3
    :goto_1
    return-void
.end method

.method public c(Landroidx/appcompat/view/menu/e;)Z
    .locals 2

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/e;->k()Landroidx/appcompat/view/menu/e;

    move-result-object v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lh/h$k;->d:Lh/h;

    iget-boolean v1, v0, Lh/h;->B:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lh/h;->P()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lh/h$k;->d:Lh/h;

    iget-boolean p0, p0, Lh/h;->M:Z

    if-nez p0, :cond_0

    const/16 p0, 0x6c

    invoke-interface {v0, p0, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
