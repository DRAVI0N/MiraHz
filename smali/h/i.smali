.class public Lh/i;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ll0/m;


# instance fields
.field public final synthetic a:Lh/h;


# direct methods
.method public constructor <init>(Lh/h;)V
    .locals 0

    iput-object p1, p0, Lh/i;->a:Lh/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ll0/a0;)Ll0/a0;
    .locals 4

    invoke-virtual {p2}, Ll0/a0;->e()I

    move-result v0

    iget-object p0, p0, Lh/i;->a:Lh/h;

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v1}, Lh/h;->Y(Ll0/a0;Landroid/graphics/Rect;)I

    move-result p0

    if-eq v0, p0, :cond_0

    invoke-virtual {p2}, Ll0/a0;->c()I

    move-result v0

    invoke-virtual {p2}, Ll0/a0;->d()I

    move-result v1

    invoke-virtual {p2}, Ll0/a0;->b()I

    move-result v2

    .line 1
    new-instance v3, Ll0/a0$c;

    invoke-direct {v3, p2}, Ll0/a0$c;-><init>(Ll0/a0;)V

    .line 2
    invoke-static {v0, p0, v1, v2}, Le0/b;->a(IIII)Le0/b;

    move-result-object p0

    .line 3
    invoke-virtual {v3, p0}, Ll0/a0$b;->d(Le0/b;)V

    .line 4
    invoke-virtual {v3}, Ll0/a0$b;->b()Ll0/a0;

    move-result-object p2

    .line 5
    :cond_0
    invoke-static {p1, p2}, Ll0/u;->i(Landroid/view/View;Ll0/a0;)Ll0/a0;

    move-result-object p0

    return-object p0
.end method
