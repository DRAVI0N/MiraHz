.class public Lh/h$d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ll/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public a:Ll/a$a;

.field public final synthetic b:Lh/h;


# direct methods
.method public constructor <init>(Lh/h;Ll/a$a;)V
    .locals 0

    iput-object p1, p0, Lh/h$d;->b:Lh/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lh/h$d;->a:Ll/a$a;

    return-void
.end method


# virtual methods
.method public a(Ll/a;Landroid/view/Menu;)Z
    .locals 0

    iget-object p0, p0, Lh/h$d;->a:Ll/a$a;

    invoke-interface {p0, p1, p2}, Ll/a$a;->a(Ll/a;Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public b(Ll/a;Landroid/view/MenuItem;)Z
    .locals 0

    iget-object p0, p0, Lh/h$d;->a:Ll/a$a;

    invoke-interface {p0, p1, p2}, Ll/a$a;->b(Ll/a;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public c(Ll/a;)V
    .locals 2

    iget-object v0, p0, Lh/h$d;->a:Ll/a$a;

    invoke-interface {v0, p1}, Ll/a$a;->c(Ll/a;)V

    iget-object p1, p0, Lh/h$d;->b:Lh/h;

    iget-object v0, p1, Lh/h;->s:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    iget-object p1, p1, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lh/h$d;->b:Lh/h;

    iget-object v0, v0, Lh/h;->t:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    iget-object p1, p0, Lh/h$d;->b:Lh/h;

    iget-object v0, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lh/h;->J()V

    iget-object p1, p0, Lh/h$d;->b:Lh/h;

    iget-object v0, p1, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-static {v0}, Ll0/u;->b(Landroid/view/View;)Ll0/w;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ll0/w;->a(F)Ll0/w;

    iput-object v0, p1, Lh/h;->u:Ll0/w;

    iget-object p1, p0, Lh/h$d;->b:Lh/h;

    iget-object p1, p1, Lh/h;->u:Ll0/w;

    new-instance v0, Lh/h$d$a;

    invoke-direct {v0, p0}, Lh/h$d$a;-><init>(Lh/h$d;)V

    .line 1
    iget-object v1, p1, Ll0/w;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-virtual {p1, v1, v0}, Ll0/w;->e(Landroid/view/View;Ll0/x;)V

    .line 2
    :cond_1
    iget-object p1, p0, Lh/h$d;->b:Lh/h;

    iget-object v0, p1, Lh/h;->j:Lh/f;

    if-eqz v0, :cond_2

    iget-object p1, p1, Lh/h;->q:Ll/a;

    invoke-interface {v0, p1}, Lh/f;->i(Ll/a;)V

    :cond_2
    iget-object p0, p0, Lh/h$d;->b:Lh/h;

    const/4 p1, 0x0

    iput-object p1, p0, Lh/h;->q:Ll/a;

    iget-object p0, p0, Lh/h;->w:Landroid/view/ViewGroup;

    sget-object p1, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 3
    invoke-static {p0}, Ll0/u$h;->c(Landroid/view/View;)V

    return-void
.end method

.method public d(Ll/a;Landroid/view/Menu;)Z
    .locals 2

    iget-object v0, p0, Lh/h$d;->b:Lh/h;

    iget-object v0, v0, Lh/h;->w:Landroid/view/ViewGroup;

    sget-object v1, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 1
    invoke-static {v0}, Ll0/u$h;->c(Landroid/view/View;)V

    .line 2
    iget-object p0, p0, Lh/h$d;->a:Ll/a$a;

    invoke-interface {p0, p1, p2}, Ll/a$a;->d(Ll/a;Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method
