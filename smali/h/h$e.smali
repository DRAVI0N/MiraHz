.class public Lh/h$e;
.super Ll/i;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public e:Lh/h$b;

.field public final synthetic f:Lh/h;


# direct methods
.method public constructor <init>(Lh/h;Landroid/view/Window$Callback;)V
    .locals 0

    iput-object p1, p0, Lh/h$e;->f:Lh/h;

    invoke-direct {p0, p2}, Ll/i;-><init>(Landroid/view/Window$Callback;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 8

    new-instance v0, Ll/e$a;

    iget-object v1, p0, Lh/h$e;->f:Lh/h;

    iget-object v1, v1, Lh/h;->g:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Ll/e$a;-><init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V

    iget-object p0, p0, Lh/h$e;->f:Lh/h;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1
    iget-object p1, p0, Lh/h;->q:Ll/a;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ll/a;->c()V

    :cond_0
    new-instance p1, Lh/h$d;

    invoke-direct {p1, p0, v0}, Lh/h$d;-><init>(Lh/h;Ll/a$a;)V

    .line 2
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object v1, p0, Lh/h;->k:Lh/a;

    if-eqz v1, :cond_1

    .line 3
    invoke-virtual {v1, p1}, Lh/a;->p(Ll/a$a;)Ll/a;

    move-result-object v1

    iput-object v1, p0, Lh/h;->q:Ll/a;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lh/h;->j:Lh/f;

    if-eqz v2, :cond_1

    invoke-interface {v2, v1}, Lh/f;->g(Ll/a;)V

    :cond_1
    iget-object v1, p0, Lh/h;->q:Ll/a;

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 4
    invoke-virtual {p0}, Lh/h;->J()V

    iget-object v1, p0, Lh/h;->q:Ll/a;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ll/a;->c()V

    :cond_2
    iget-object v1, p0, Lh/h;->j:Lh/f;

    if-eqz v1, :cond_3

    iget-boolean v3, p0, Lh/h;->M:Z

    if-nez v3, :cond_3

    :try_start_0
    invoke-interface {v1, p1}, Lh/f;->b(Ll/a$a;)Ll/a;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_3
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_4

    iput-object v1, p0, Lh/h;->q:Ll/a;

    goto/16 :goto_6

    :cond_4
    iget-object v1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v1, :cond_9

    iget-boolean v1, p0, Lh/h;->E:Z

    if-eqz v1, :cond_6

    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    iget-object v5, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v5

    const v6, 0x7f04000b

    invoke-virtual {v5, v6, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v6, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz v6, :cond_5

    iget-object v6, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iget v5, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v6, v5, v4}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    new-instance v5, Ll/c;

    iget-object v7, p0, Lh/h;->g:Landroid/content/Context;

    invoke-direct {v5, v7, v3}, Ll/c;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v5}, Ll/c;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    goto :goto_1

    :cond_5
    iget-object v5, p0, Lh/h;->g:Landroid/content/Context;

    :goto_1
    new-instance v6, Landroidx/appcompat/widget/ActionBarContextView;

    .line 5
    invoke-direct {v6, v5, v2}, Landroidx/appcompat/widget/ActionBarContextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 6
    iput-object v6, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    new-instance v6, Landroid/widget/PopupWindow;

    const v7, 0x7f04001a

    invoke-direct {v6, v5, v2, v7}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v6, p0, Lh/h;->s:Landroid/widget/PopupWindow;

    const/4 v7, 0x2

    .line 7
    invoke-static {v6, v7}, Lo0/e;->d(Landroid/widget/PopupWindow;I)V

    .line 8
    iget-object v6, p0, Lh/h;->s:Landroid/widget/PopupWindow;

    iget-object v7, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v6, v7}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object v6, p0, Lh/h;->s:Landroid/widget/PopupWindow;

    const/4 v7, -0x1

    invoke-virtual {v6, v7}, Landroid/widget/PopupWindow;->setWidth(I)V

    invoke-virtual {v5}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    const v7, 0x7f040005

    invoke-virtual {v6, v7, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v1, v1, Landroid/util/TypedValue;->data:I

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v1

    iget-object v5, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v5, v1}, Landroidx/appcompat/widget/ActionBarContextView;->setContentHeight(I)V

    iget-object v1, p0, Lh/h;->s:Landroid/widget/PopupWindow;

    const/4 v5, -0x2

    invoke-virtual {v1, v5}, Landroid/widget/PopupWindow;->setHeight(I)V

    new-instance v1, Lh/k;

    invoke-direct {v1, p0}, Lh/k;-><init>(Lh/h;)V

    iput-object v1, p0, Lh/h;->t:Ljava/lang/Runnable;

    goto :goto_3

    :cond_6
    iget-object v1, p0, Lh/h;->w:Landroid/view/ViewGroup;

    const v5, 0x7f090043

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/widget/ViewStubCompat;

    if-eqz v1, :cond_9

    .line 9
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object v5, p0, Lh/h;->k:Lh/a;

    if-eqz v5, :cond_7

    .line 10
    invoke-virtual {v5}, Lh/a;->e()Landroid/content/Context;

    move-result-object v5

    goto :goto_2

    :cond_7
    move-object v5, v2

    :goto_2
    if-nez v5, :cond_8

    iget-object v5, p0, Lh/h;->g:Landroid/content/Context;

    .line 11
    :cond_8
    invoke-static {v5}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroidx/appcompat/widget/ViewStubCompat;->setLayoutInflater(Landroid/view/LayoutInflater;)V

    invoke-virtual {v1}, Landroidx/appcompat/widget/ViewStubCompat;->a()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/widget/ActionBarContextView;

    iput-object v1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    :cond_9
    :goto_3
    iget-object v1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    if-eqz v1, :cond_e

    invoke-virtual {p0}, Lh/h;->J()V

    iget-object v1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v1}, Landroidx/appcompat/widget/ActionBarContextView;->h()V

    new-instance v1, Ll/d;

    iget-object v5, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    iget-object v7, p0, Lh/h;->s:Landroid/widget/PopupWindow;

    if-nez v7, :cond_a

    goto :goto_4

    :cond_a
    move v4, v3

    :goto_4
    invoke-direct {v1, v5, v6, p1, v4}, Ll/d;-><init>(Landroid/content/Context;Landroidx/appcompat/widget/ActionBarContextView;Ll/a$a;Z)V

    .line 12
    iget-object v4, v1, Ll/d;->k:Landroidx/appcompat/view/menu/e;

    .line 13
    invoke-virtual {p1, v1, v4}, Lh/h$d;->a(Ll/a;Landroid/view/Menu;)Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-virtual {v1}, Ll/d;->i()V

    iget-object p1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v1}, Landroidx/appcompat/widget/ActionBarContextView;->f(Ll/a;)V

    iput-object v1, p0, Lh/h;->q:Ll/a;

    invoke-virtual {p0}, Lh/h;->W()Z

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p1, :cond_b

    iget-object p1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->setAlpha(F)V

    iget-object p1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-static {p1}, Ll0/u;->b(Landroid/view/View;)Ll0/w;

    move-result-object p1

    invoke-virtual {p1, v1}, Ll0/w;->a(F)Ll0/w;

    iput-object p1, p0, Lh/h;->u:Ll0/w;

    new-instance v1, Lh/l;

    invoke-direct {v1, p0}, Lh/l;-><init>(Lh/h;)V

    .line 14
    iget-object v3, p1, Ll0/w;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_c

    invoke-virtual {p1, v3, v1}, Ll0/w;->e(Landroid/view/View;Ll0/x;)V

    goto :goto_5

    .line 15
    :cond_b
    iget-object p1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setAlpha(F)V

    iget-object p1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v3}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    iget-object p1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/View;

    if-eqz p1, :cond_c

    iget-object p1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    sget-object v1, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 16
    invoke-static {p1}, Ll0/u$h;->c(Landroid/view/View;)V

    .line 17
    :cond_c
    :goto_5
    iget-object p1, p0, Lh/h;->s:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_e

    iget-object p1, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iget-object v1, p0, Lh/h;->t:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_6

    :cond_d
    iput-object v2, p0, Lh/h;->q:Ll/a;

    :cond_e
    :goto_6
    iget-object p1, p0, Lh/h;->q:Ll/a;

    if-eqz p1, :cond_f

    iget-object v1, p0, Lh/h;->j:Lh/f;

    if-eqz v1, :cond_f

    invoke-interface {v1, p1}, Lh/f;->g(Ll/a;)V

    :cond_f
    iget-object p1, p0, Lh/h;->q:Ll/a;

    .line 18
    iput-object p1, p0, Lh/h;->q:Ll/a;

    :cond_10
    iget-object p0, p0, Lh/h;->q:Ll/a;

    if-eqz p0, :cond_11

    .line 19
    invoke-virtual {v0, p0}, Ll/e$a;->e(Ll/a;)Landroid/view/ActionMode;

    move-result-object p0

    return-object p0

    :cond_11
    return-object v2
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Lh/h$e;->f:Lh/h;

    invoke-virtual {v0, p1}, Lh/h;->H(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    .line 1
    iget-object v0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_4

    .line 2
    iget-object p0, p0, Lh/h$e;->f:Lh/h;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 3
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object v3, p0, Lh/h;->k:Lh/a;

    if-eqz v3, :cond_1

    .line 4
    invoke-virtual {v3, v0, p1}, Lh/a;->i(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    move p0, v2

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lh/h;->I:Lh/h$j;

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    invoke-virtual {p0, v0, v3, p1, v2}, Lh/h;->U(Lh/h$j;ILandroid/view/KeyEvent;I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lh/h;->I:Lh/h$j;

    if-eqz p0, :cond_0

    iput-boolean v2, p0, Lh/h$j;->l:Z

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lh/h;->I:Lh/h$j;

    if-nez v0, :cond_3

    invoke-virtual {p0, v1}, Lh/h;->O(I)Lh/h$j;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lh/h;->V(Lh/h$j;Landroid/view/KeyEvent;)Z

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    invoke-virtual {p0, v0, v3, p1, v2}, Lh/h;->U(Lh/h$j;ILandroid/view/KeyEvent;I)Z

    move-result p0

    iput-boolean v1, v0, Lh/h$j;->k:Z

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    move p0, v1

    :goto_1
    if-eqz p0, :cond_5

    :cond_4
    move v1, v2

    :cond_5
    return v1
.end method

.method public onContentChanged()V
    .locals 0

    return-void
.end method

.method public onCreatePanelMenu(ILandroid/view/Menu;)Z
    .locals 1

    if-nez p1, :cond_0

    instance-of v0, p2, Landroidx/appcompat/view/menu/e;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1
    :cond_0
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public onCreatePanelView(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lh/h$e;->e:Lh/h$b;

    if-eqz v0, :cond_1

    check-cast v0, Lh/q$e;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p1, :cond_0

    .line 1
    new-instance v1, Landroid/view/View;

    iget-object v0, v0, Lh/q$e;->a:Lh/q;

    iget-object v0, v0, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {v0}, Landroidx/appcompat/widget/h0;->d()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    return-object v1

    .line 2
    :cond_1
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {p0, p1}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public onMenuOpened(ILandroid/view/Menu;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    .line 2
    iget-object p0, p0, Lh/h$e;->f:Lh/h;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p2, 0x6c

    const/4 v0, 0x1

    if-ne p1, p2, :cond_0

    .line 3
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object p0, p0, Lh/h;->k:Lh/a;

    if-eqz p0, :cond_0

    .line 4
    invoke-virtual {p0, v0}, Lh/a;->c(Z)V

    :cond_0
    return v0
.end method

.method public onPanelClosed(ILandroid/view/Menu;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    .line 2
    iget-object p0, p0, Lh/h$e;->f:Lh/h;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x0

    const/16 v0, 0x6c

    if-ne p1, v0, :cond_0

    .line 3
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object p0, p0, Lh/h;->k:Lh/a;

    if-eqz p0, :cond_1

    .line 4
    invoke-virtual {p0, p2}, Lh/a;->c(Z)V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    invoke-virtual {p0, p1}, Lh/h;->O(I)Lh/h$j;

    move-result-object p1

    iget-boolean v0, p1, Lh/h$j;->m:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1, p2}, Lh/h;->F(Lh/h$j;Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z
    .locals 6

    instance-of v0, p3, Landroidx/appcompat/view/menu/e;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Landroidx/appcompat/view/menu/e;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 1
    iput-boolean v2, v0, Landroidx/appcompat/view/menu/e;->x:Z

    .line 2
    :cond_2
    iget-object v3, p0, Lh/h$e;->e:Lh/h$b;

    if-eqz v3, :cond_3

    check-cast v3, Lh/q$e;

    if-nez p1, :cond_3

    .line 3
    iget-object v4, v3, Lh/q$e;->a:Lh/q;

    iget-boolean v5, v4, Lh/q;->d:Z

    if-nez v5, :cond_3

    iget-object v4, v4, Lh/q;->a:Landroidx/appcompat/widget/h0;

    invoke-interface {v4}, Landroidx/appcompat/widget/h0;->g()V

    iget-object v3, v3, Lh/q$e;->a:Lh/q;

    iput-boolean v2, v3, Lh/q;->d:Z

    .line 4
    :cond_3
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2, p3}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result p0

    if-eqz v0, :cond_4

    .line 5
    iput-boolean v1, v0, Landroidx/appcompat/view/menu/e;->x:Z

    :cond_4
    return p0
.end method

.method public onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/KeyboardShortcutGroup;",
            ">;",
            "Landroid/view/Menu;",
            "I)V"
        }
    .end annotation

    iget-object v0, p0, Lh/h$e;->f:Lh/h;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lh/h;->O(I)Lh/h$j;

    move-result-object v0

    iget-object v0, v0, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    if-eqz v0, :cond_0

    .line 1
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, v0, p3}, Landroid/view/Window$Callback;->onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2, p3}, Landroid/view/Window$Callback;->onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V

    :goto_0
    return-void
.end method

.method public onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .locals 1

    iget-object v0, p0, Lh/h$e;->f:Lh/h;

    .line 1
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_0

    .line 2
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    invoke-interface {p0, p1, p2}, Landroid/view/Window$Callback;->onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p0

    return-object p0

    .line 3
    :cond_0
    invoke-virtual {p0, p1}, Lh/h$e;->a(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p0

    return-object p0
.end method
