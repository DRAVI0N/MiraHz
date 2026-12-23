.class public Lh/k$a;
.super Ll0/y;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lh/k;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lh/k;


# direct methods
.method public constructor <init>(Lh/k;)V
    .locals 0

    iput-object p1, p0, Lh/k$a;->a:Lh/k;

    invoke-direct {p0}, Ll0/y;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lh/k$a;->a:Lh/k;

    iget-object p1, p1, Lh/k;->d:Lh/h;

    iget-object p1, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setAlpha(F)V

    iget-object p1, p0, Lh/k$a;->a:Lh/k;

    iget-object p1, p1, Lh/k;->d:Lh/h;

    iget-object p1, p1, Lh/h;->u:Ll0/w;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ll0/w;->d(Ll0/x;)Ll0/w;

    iget-object p0, p0, Lh/k$a;->a:Lh/k;

    iget-object p0, p0, Lh/k;->d:Lh/h;

    iput-object v0, p0, Lh/h;->u:Ll0/w;

    return-void
.end method

.method public b(Landroid/view/View;)V
    .locals 0

    iget-object p0, p0, Lh/k$a;->a:Lh/k;

    iget-object p0, p0, Lh/k;->d:Lh/h;

    iget-object p0, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    return-void
.end method
