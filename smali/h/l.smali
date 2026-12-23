.class public Lh/l;
.super Ll0/y;
.source ""


# instance fields
.field public final synthetic a:Lh/h;


# direct methods
.method public constructor <init>(Lh/h;)V
    .locals 0

    iput-object p1, p0, Lh/l;->a:Lh/h;

    invoke-direct {p0}, Ll0/y;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lh/l;->a:Lh/h;

    iget-object p1, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setAlpha(F)V

    iget-object p1, p0, Lh/l;->a:Lh/h;

    iget-object p1, p1, Lh/h;->u:Ll0/w;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ll0/w;->d(Ll0/x;)Ll0/w;

    iget-object p0, p0, Lh/l;->a:Lh/h;

    iput-object v0, p0, Lh/h;->u:Ll0/w;

    return-void
.end method

.method public b(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lh/l;->a:Lh/h;

    iget-object p1, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    iget-object p1, p0, Lh/l;->a:Lh/h;

    iget-object p1, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p0, p0, Lh/l;->a:Lh/h;

    iget-object p0, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    sget-object p1, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 1
    invoke-static {p0}, Ll0/u$h;->c(Landroid/view/View;)V

    :cond_0
    return-void
.end method
