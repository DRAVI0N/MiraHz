.class public Lh/k;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic d:Lh/h;


# direct methods
.method public constructor <init>(Lh/h;)V
    .locals 0

    iput-object p1, p0, Lh/k;->d:Lh/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lh/k;->d:Lh/h;

    iget-object v1, v0, Lh/h;->s:Landroid/widget/PopupWindow;

    iget-object v0, v0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/16 v2, 0x37

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    iget-object v0, p0, Lh/k;->d:Lh/h;

    invoke-virtual {v0}, Lh/h;->J()V

    iget-object v0, p0, Lh/k;->d:Lh/h;

    invoke-virtual {v0}, Lh/h;->W()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    iget-object v0, p0, Lh/k;->d:Lh/h;

    iget-object v0, v0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setAlpha(F)V

    iget-object v0, p0, Lh/k;->d:Lh/h;

    iget-object v2, v0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-static {v2}, Ll0/u;->b(Landroid/view/View;)Ll0/w;

    move-result-object v2

    invoke-virtual {v2, v1}, Ll0/w;->a(F)Ll0/w;

    iput-object v2, v0, Lh/h;->u:Ll0/w;

    iget-object v0, p0, Lh/k;->d:Lh/h;

    iget-object v0, v0, Lh/h;->u:Ll0/w;

    new-instance v1, Lh/k$a;

    invoke-direct {v1, p0}, Lh/k$a;-><init>(Lh/k;)V

    .line 1
    iget-object p0, v0, Ll0/w;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    if-eqz p0, :cond_1

    invoke-virtual {v0, p0, v1}, Ll0/w;->e(Landroid/view/View;Ll0/x;)V

    goto :goto_0

    .line 2
    :cond_0
    iget-object v0, p0, Lh/k;->d:Lh/h;

    iget-object v0, v0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setAlpha(F)V

    iget-object p0, p0, Lh/k;->d:Lh/h;

    iget-object p0, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p0, v3}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method
