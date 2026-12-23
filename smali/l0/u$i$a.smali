.class public Ll0/u$i$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ll0/u$i;->u(Landroid/view/View;Ll0/m;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ll0/m;


# direct methods
.method public constructor <init>(Landroid/view/View;Ll0/m;)V
    .locals 0

    iput-object p2, p0, Ll0/u$i$a;->a:Ll0/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    invoke-static {p2, p1}, Ll0/a0;->j(Landroid/view/WindowInsets;Landroid/view/View;)Ll0/a0;

    move-result-object p2

    iget-object p0, p0, Ll0/u$i$a;->a:Ll0/m;

    invoke-interface {p0, p1, p2}, Ll0/m;->a(Landroid/view/View;Ll0/a0;)Ll0/a0;

    move-result-object p0

    invoke-virtual {p0}, Ll0/a0;->h()Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method
