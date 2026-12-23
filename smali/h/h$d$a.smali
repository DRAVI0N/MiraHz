.class public Lh/h$d$a;
.super Ll0/y;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lh/h$d;->c(Ll/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lh/h$d;


# direct methods
.method public constructor <init>(Lh/h$d;)V
    .locals 0

    iput-object p1, p0, Lh/h$d$a;->a:Lh/h$d;

    invoke-direct {p0}, Ll0/y;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lh/h$d$a;->a:Lh/h$d;

    iget-object p1, p1, Lh/h$d;->b:Lh/h;

    iget-object p1, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    iget-object p1, p0, Lh/h$d$a;->a:Lh/h$d;

    iget-object p1, p1, Lh/h$d;->b:Lh/h;

    iget-object v0, p1, Lh/h;->s:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/View;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lh/h$d$a;->a:Lh/h$d;

    iget-object p1, p1, Lh/h$d;->b:Lh/h;

    iget-object p1, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    sget-object v0, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 1
    invoke-static {p1}, Ll0/u$h;->c(Landroid/view/View;)V

    .line 2
    :cond_1
    :goto_0
    iget-object p1, p0, Lh/h$d$a;->a:Lh/h$d;

    iget-object p1, p1, Lh/h$d;->b:Lh/h;

    iget-object p1, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroidx/appcompat/widget/ActionBarContextView;->h()V

    iget-object p1, p0, Lh/h$d$a;->a:Lh/h$d;

    iget-object p1, p1, Lh/h$d;->b:Lh/h;

    iget-object p1, p1, Lh/h;->u:Ll0/w;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ll0/w;->d(Ll0/x;)Ll0/w;

    iget-object p0, p0, Lh/h$d$a;->a:Lh/h$d;

    iget-object p0, p0, Lh/h$d;->b:Lh/h;

    iput-object v0, p0, Lh/h;->u:Ll0/w;

    iget-object p0, p0, Lh/h;->w:Landroid/view/ViewGroup;

    sget-object p1, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 3
    invoke-static {p0}, Ll0/u$h;->c(Landroid/view/View;)V

    return-void
.end method
