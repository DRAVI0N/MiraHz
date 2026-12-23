.class public Lh/d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ld/b;


# instance fields
.field public final synthetic a:Lh/e;


# direct methods
.method public constructor <init>(Lh/e;)V
    .locals 0

    iput-object p1, p0, Lh/d;->a:Lh/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .locals 1

    iget-object p1, p0, Lh/d;->a:Lh/e;

    invoke-virtual {p1}, Lh/e;->r()Lh/g;

    move-result-object p1

    invoke-virtual {p1}, Lh/g;->i()V

    iget-object p0, p0, Lh/d;->a:Lh/e;

    .line 1
    iget-object p0, p0, Landroidx/activity/ComponentActivity;->g:Ld1/a;

    .line 2
    iget-object p0, p0, Ld1/a;->b:Landroidx/savedstate/a;

    const-string v0, "androidx:appcompat"

    .line 3
    invoke-virtual {p0, v0}, Landroidx/savedstate/a;->a(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p1, p0}, Lh/g;->l(Landroid/os/Bundle;)V

    return-void
.end method
