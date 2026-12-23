.class public Ll0/a0$h;
.super Ll0/a0$g;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ll0/a0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# instance fields
.field public i:Le0/b;

.field public j:Le0/b;

.field public k:Le0/b;


# direct methods
.method public constructor <init>(Ll0/a0;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ll0/a0$g;-><init>(Ll0/a0;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    iput-object p1, p0, Ll0/a0$h;->i:Le0/b;

    iput-object p1, p0, Ll0/a0$h;->j:Le0/b;

    iput-object p1, p0, Ll0/a0$h;->k:Le0/b;

    return-void
.end method


# virtual methods
.method public f()Le0/b;
    .locals 1

    iget-object v0, p0, Ll0/a0$h;->j:Le0/b;

    if-nez v0, :cond_0

    iget-object v0, p0, Ll0/a0$e;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getMandatorySystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Le0/b;->b(Landroid/graphics/Insets;)Le0/b;

    move-result-object v0

    iput-object v0, p0, Ll0/a0$h;->j:Le0/b;

    :cond_0
    iget-object p0, p0, Ll0/a0$h;->j:Le0/b;

    return-object p0
.end method

.method public i(IIII)Ll0/a0;
    .locals 0

    iget-object p0, p0, Ll0/a0$e;->c:Landroid/view/WindowInsets;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/WindowInsets;->inset(IIII)Landroid/view/WindowInsets;

    move-result-object p0

    invoke-static {p0}, Ll0/a0;->i(Landroid/view/WindowInsets;)Ll0/a0;

    move-result-object p0

    return-object p0
.end method
