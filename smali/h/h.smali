.class public Lh/h;
.super Lh/g;
.source ""

# interfaces
.implements Landroidx/appcompat/view/menu/e$a;
.implements Landroid/view/LayoutInflater$Factory2;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lh/h$f;,
        Lh/h$h;,
        Lh/h$g;,
        Lh/h$e;,
        Lh/h$b;,
        Lh/h$i;,
        Lh/h$j;,
        Lh/h$c;,
        Lh/h$k;,
        Lh/h$d;
    }
.end annotation


# static fields
.field public static final b0:Lr/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr/h<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final c0:[I

.field public static final d0:Z

.field public static final e0:Z


# instance fields
.field public A:Z

.field public B:Z

.field public C:Z

.field public D:Z

.field public E:Z

.field public F:Z

.field public G:Z

.field public H:[Lh/h$j;

.field public I:Lh/h$j;

.field public J:Z

.field public K:Z

.field public L:Z

.field public M:Z

.field public N:Landroid/content/res/Configuration;

.field public O:I

.field public P:I

.field public Q:Z

.field public R:Z

.field public S:Lh/h$g;

.field public T:Lh/h$g;

.field public U:Z

.field public V:I

.field public final W:Ljava/lang/Runnable;

.field public X:Z

.field public Y:Landroid/graphics/Rect;

.field public Z:Landroid/graphics/Rect;

.field public a0:Lh/o;

.field public final f:Ljava/lang/Object;

.field public final g:Landroid/content/Context;

.field public h:Landroid/view/Window;

.field public i:Lh/h$e;

.field public final j:Lh/f;

.field public k:Lh/a;

.field public l:Landroid/view/MenuInflater;

.field public m:Ljava/lang/CharSequence;

.field public n:Landroidx/appcompat/widget/g0;

.field public o:Lh/h$c;

.field public p:Lh/h$k;

.field public q:Ll/a;

.field public r:Landroidx/appcompat/widget/ActionBarContextView;

.field public s:Landroid/widget/PopupWindow;

.field public t:Ljava/lang/Runnable;

.field public u:Ll0/w;

.field public v:Z

.field public w:Landroid/view/ViewGroup;

.field public x:Landroid/widget/TextView;

.field public y:Landroid/view/View;

.field public z:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lr/h;

    invoke-direct {v0}, Lr/h;-><init>()V

    sput-object v0, Lh/h;->b0:Lr/h;

    const/4 v0, 0x1

    new-array v1, v0, [I

    const v2, 0x1010054

    const/4 v3, 0x0

    aput v2, v1, v3

    sput-object v1, Lh/h;->c0:[I

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    const-string v2, "robolectric"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v0

    sput-boolean v1, Lh/h;->d0:Z

    sput-boolean v0, Lh/h;->e0:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/Window;Lh/f;Ljava/lang/Object;)V
    .locals 3

    invoke-direct {p0}, Lh/g;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lh/h;->u:Ll0/w;

    const/16 v1, -0x64

    iput v1, p0, Lh/h;->O:I

    new-instance v2, Lh/h$a;

    invoke-direct {v2, p0}, Lh/h$a;-><init>(Lh/h;)V

    iput-object v2, p0, Lh/h;->W:Ljava/lang/Runnable;

    iput-object p1, p0, Lh/h;->g:Landroid/content/Context;

    iput-object p3, p0, Lh/h;->j:Lh/f;

    iput-object p4, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of p3, p4, Landroid/app/Dialog;

    if-eqz p3, :cond_2

    :goto_0
    if-eqz p1, :cond_1

    .line 1
    instance-of p3, p1, Lh/e;

    if-eqz p3, :cond_0

    check-cast p1, Lh/e;

    goto :goto_1

    :cond_0
    instance-of p3, p1, Landroid/content/ContextWrapper;

    if-eqz p3, :cond_1

    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_1
    if-eqz p1, :cond_2

    .line 2
    invoke-virtual {p1}, Lh/e;->r()Lh/g;

    move-result-object p1

    invoke-virtual {p1}, Lh/g;->f()I

    move-result p1

    iput p1, p0, Lh/h;->O:I

    :cond_2
    iget p1, p0, Lh/h;->O:I

    if-ne p1, v1, :cond_3

    sget-object p1, Lh/h;->b0:Lr/h;

    iget-object p3, p0, Lh/h;->f:Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    .line 3
    invoke-virtual {p1, p3, v0}, Lr/h;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 4
    check-cast p3, Ljava/lang/Integer;

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    iput p3, p0, Lh/h;->O:I

    iget-object p3, p0, Lh/h;->f:Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lr/h;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p0, p2}, Lh/h;->C(Landroid/view/Window;)V

    :cond_4
    invoke-static {}, Landroidx/appcompat/widget/k;->e()V

    return-void
.end method


# virtual methods
.method public A()Z
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lh/h;->B(Z)Z

    move-result p0

    return p0
.end method

.method public final B(Z)Z
    .locals 10

    iget-boolean v0, p0, Lh/h;->M:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 1
    :cond_0
    iget v0, p0, Lh/h;->O:I

    const/16 v2, -0x64

    if-eq v0, v2, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 2
    :goto_0
    iget-object v2, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {p0, v2, v0}, Lh/h;->S(Landroid/content/Context;I)I

    move-result v2

    .line 3
    iget-object v3, p0, Lh/h;->g:Landroid/content/Context;

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v2, v4}, Lh/h;->G(Landroid/content/Context;ILandroid/content/res/Configuration;)Landroid/content/res/Configuration;

    move-result-object v2

    .line 4
    iget-boolean v3, p0, Lh/h;->R:Z

    const/4 v5, 0x1

    if-nez v3, :cond_4

    iget-object v3, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v3, v3, Landroid/app/Activity;

    if-eqz v3, :cond_4

    iget-object v3, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    if-nez v3, :cond_2

    move v3, v1

    goto :goto_3

    :cond_2
    const/high16 v6, 0x100c0000

    :try_start_0
    new-instance v7, Landroid/content/ComponentName;

    iget-object v8, p0, Lh/h;->g:Landroid/content/Context;

    iget-object v9, p0, Lh/h;->f:Ljava/lang/Object;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v7, v6}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v3

    if-eqz v3, :cond_3

    iget v3, v3, Landroid/content/pm/ActivityInfo;->configChanges:I

    and-int/lit16 v3, v3, 0x200

    if-eqz v3, :cond_3

    move v3, v5

    goto :goto_1

    :cond_3
    move v3, v1

    :goto_1
    iput-boolean v3, p0, Lh/h;->Q:Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v3

    const-string v6, "AppCompatDelegate"

    const-string v7, "Exception while getting ActivityInfo"

    invoke-static {v6, v7, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iput-boolean v1, p0, Lh/h;->Q:Z

    :cond_4
    :goto_2
    iput-boolean v5, p0, Lh/h;->R:Z

    iget-boolean v3, p0, Lh/h;->Q:Z

    .line 5
    :goto_3
    iget-object v6, p0, Lh/h;->N:Landroid/content/res/Configuration;

    if-nez v6, :cond_5

    iget-object v6, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    :cond_5
    iget v6, v6, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v6, v6, 0x30

    iget v2, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, 0x30

    if-eq v6, v2, :cond_7

    if-eqz p1, :cond_7

    if-nez v3, :cond_7

    iget-boolean p1, p0, Lh/h;->K:Z

    if-eqz p1, :cond_7

    sget-boolean p1, Lh/h;->d0:Z

    if-nez p1, :cond_6

    iget-boolean p1, p0, Lh/h;->L:Z

    if-eqz p1, :cond_7

    :cond_6
    iget-object p1, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v7, p1, Landroid/app/Activity;

    if-eqz v7, :cond_7

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isChild()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lh/h;->f:Ljava/lang/Object;

    check-cast p1, Landroid/app/Activity;

    sget v7, Lb0/a;->b:I

    .line 6
    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    move p1, v5

    goto :goto_4

    :cond_7
    move p1, v1

    :goto_4
    if-nez p1, :cond_b

    if-eq v6, v2, :cond_b

    .line 7
    iget-object p1, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    new-instance v6, Landroid/content/res/Configuration;

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    iget v7, v7, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v7, v7, -0x31

    or-int/2addr v2, v7

    iput v2, v6, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {p1, v6, v4}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    iget p1, p0, Lh/h;->P:I

    if-eqz p1, :cond_8

    iget-object v2, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v2, p1}, Landroid/content/Context;->setTheme(I)V

    iget-object p1, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    iget v2, p0, Lh/h;->P:I

    invoke-virtual {p1, v2, v5}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_8
    if-eqz v3, :cond_c

    iget-object p1, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v2, p1, Landroid/app/Activity;

    if-eqz v2, :cond_c

    check-cast p1, Landroid/app/Activity;

    instance-of v2, p1, Lz0/h;

    if-eqz v2, :cond_a

    move-object v2, p1

    check-cast v2, Lz0/h;

    invoke-interface {v2}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/e;

    .line 8
    iget-object v2, v2, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 9
    sget-object v3, Landroidx/lifecycle/c$c;->f:Landroidx/lifecycle/c$c;

    .line 10
    invoke-virtual {v2, v3}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-ltz v2, :cond_9

    move v1, v5

    :cond_9
    if-eqz v1, :cond_c

    goto :goto_5

    .line 11
    :cond_a
    iget-boolean v1, p0, Lh/h;->L:Z

    if-eqz v1, :cond_c

    iget-boolean v1, p0, Lh/h;->M:Z

    if-nez v1, :cond_c

    :goto_5
    invoke-virtual {p1, v6}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    goto :goto_6

    :cond_b
    move v5, p1

    :cond_c
    :goto_6
    if-eqz v5, :cond_d

    .line 12
    iget-object p1, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v1, p1, Lh/e;

    if-eqz v1, :cond_d

    check-cast p1, Lh/e;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    if-nez v0, :cond_e

    .line 13
    iget-object p1, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lh/h;->N(Landroid/content/Context;)Lh/h$g;

    move-result-object p1

    invoke-virtual {p1}, Lh/h$g;->e()V

    goto :goto_7

    :cond_e
    iget-object p1, p0, Lh/h;->S:Lh/h$g;

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Lh/h$g;->a()V

    :cond_f
    :goto_7
    const/4 p1, 0x3

    if-ne v0, p1, :cond_11

    iget-object p1, p0, Lh/h;->g:Landroid/content/Context;

    .line 14
    iget-object v0, p0, Lh/h;->T:Lh/h$g;

    if-nez v0, :cond_10

    new-instance v0, Lh/h$f;

    invoke-direct {v0, p0, p1}, Lh/h$f;-><init>(Lh/h;Landroid/content/Context;)V

    iput-object v0, p0, Lh/h;->T:Lh/h$g;

    :cond_10
    iget-object p0, p0, Lh/h;->T:Lh/h$g;

    .line 15
    invoke-virtual {p0}, Lh/h$g;->e()V

    goto :goto_8

    :cond_11
    iget-object p0, p0, Lh/h;->T:Lh/h$g;

    if-eqz p0, :cond_12

    invoke-virtual {p0}, Lh/h$g;->a()V

    :cond_12
    :goto_8
    return v5
.end method

.method public final C(Landroid/view/Window;)V
    .locals 3

    iget-object v0, p0, Lh/h;->h:Landroid/view/Window;

    const-string v1, "AppCompat has already installed itself into the Window"

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    instance-of v2, v0, Lh/h$e;

    if-nez v2, :cond_1

    new-instance v1, Lh/h$e;

    invoke-direct {v1, p0, v0}, Lh/h$e;-><init>(Lh/h;Landroid/view/Window$Callback;)V

    iput-object v1, p0, Lh/h;->i:Lh/h$e;

    invoke-virtual {p1, v1}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    iget-object v0, p0, Lh/h;->g:Landroid/content/Context;

    const/4 v1, 0x0

    sget-object v2, Lh/h;->c0:[I

    invoke-static {v0, v1, v2}, Landroidx/appcompat/widget/b1;->p(Landroid/content/Context;Landroid/util/AttributeSet;[I)Landroidx/appcompat/widget/b1;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/b1;->h(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1
    :cond_0
    iget-object v0, v0, Landroidx/appcompat/widget/b1;->b:Landroid/content/res/TypedArray;

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2
    iput-object p1, p0, Lh/h;->h:Landroid/view/Window;

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public D(ILh/h$j;Landroid/view/Menu;)V
    .locals 0

    if-nez p3, :cond_0

    iget-object p3, p2, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    :cond_0
    iget-boolean p2, p2, Lh/h$j;->m:Z

    if-nez p2, :cond_1

    return-void

    :cond_1
    iget-boolean p2, p0, Lh/h;->M:Z

    if-nez p2, :cond_2

    iget-object p0, p0, Lh/h;->i:Lh/h$e;

    .line 1
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    .line 2
    invoke-interface {p0, p1, p3}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    :cond_2
    return-void
.end method

.method public E(Landroidx/appcompat/view/menu/e;)V
    .locals 2

    iget-boolean v0, p0, Lh/h;->G:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lh/h;->G:Z

    iget-object v0, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-interface {v0}, Landroidx/appcompat/widget/g0;->l()V

    invoke-virtual {p0}, Lh/h;->P()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lh/h;->M:Z

    if-nez v1, :cond_1

    const/16 v1, 0x6c

    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    :cond_1
    const/4 p1, 0x0

    iput-boolean p1, p0, Lh/h;->G:Z

    return-void
.end method

.method public F(Lh/h$j;Z)V
    .locals 3

    if-eqz p2, :cond_0

    iget v0, p1, Lh/h$j;->a:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroidx/appcompat/widget/g0;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {p0, p1}, Lh/h;->E(Landroidx/appcompat/view/menu/e;)V

    return-void

    :cond_0
    iget-object v0, p0, Lh/h;->g:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v2, p1, Lh/h$j;->m:Z

    if-eqz v2, :cond_1

    iget-object v2, p1, Lh/h$j;->e:Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    if-eqz p2, :cond_1

    iget p2, p1, Lh/h$j;->a:I

    invoke-virtual {p0, p2, p1, v1}, Lh/h;->D(ILh/h$j;Landroid/view/Menu;)V

    :cond_1
    const/4 p2, 0x0

    iput-boolean p2, p1, Lh/h$j;->k:Z

    iput-boolean p2, p1, Lh/h$j;->l:Z

    iput-boolean p2, p1, Lh/h$j;->m:Z

    iput-object v1, p1, Lh/h$j;->f:Landroid/view/View;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lh/h$j;->n:Z

    iget-object p2, p0, Lh/h;->I:Lh/h$j;

    if-ne p2, p1, :cond_2

    iput-object v1, p0, Lh/h;->I:Lh/h$j;

    :cond_2
    return-void
.end method

.method public final G(Landroid/content/Context;ILandroid/content/res/Configuration;)Landroid/content/res/Configuration;
    .locals 0

    const/4 p0, 0x1

    if-eq p2, p0, :cond_1

    const/4 p0, 0x2

    if-eq p2, p0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    goto :goto_0

    :cond_0
    const/16 p0, 0x20

    goto :goto_0

    :cond_1
    const/16 p0, 0x10

    :goto_0
    new-instance p1, Landroid/content/res/Configuration;

    invoke-direct {p1}, Landroid/content/res/Configuration;-><init>()V

    const/4 p2, 0x0

    iput p2, p1, Landroid/content/res/Configuration;->fontScale:F

    if-eqz p3, :cond_2

    invoke-virtual {p1, p3}, Landroid/content/res/Configuration;->setTo(Landroid/content/res/Configuration;)V

    :cond_2
    iget p2, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p2, p2, -0x31

    or-int/2addr p0, p2

    iput p0, p1, Landroid/content/res/Configuration;->uiMode:I

    return-object p1
.end method

.method public H(Landroid/view/KeyEvent;)Z
    .locals 6

    iget-object v0, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v1, v0, Ll0/e;

    if-nez v1, :cond_0

    instance-of v0, v0, Lh/m;

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1
    sget-object v0, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 2
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x52

    const/4 v2, 0x1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lh/h;->i:Lh/h$e;

    .line 3
    iget-object v0, v0, Ll/i;->d:Landroid/view/Window$Callback;

    .line 4
    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_3

    move v3, v2

    goto :goto_0

    :cond_3
    move v3, v4

    :goto_0
    const/4 v5, 0x4

    if-eqz v3, :cond_8

    if-eq v0, v5, :cond_5

    if-eq v0, v1, :cond_4

    goto :goto_2

    .line 5
    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_16

    invoke-virtual {p0, v4}, Lh/h;->O(I)Lh/h$j;

    move-result-object v0

    iget-boolean v1, v0, Lh/h$j;->m:Z

    if-nez v1, :cond_16

    invoke-virtual {p0, v0, p1}, Lh/h;->V(Lh/h$j;Landroid/view/KeyEvent;)Z

    goto/16 :goto_8

    .line 6
    :cond_5
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getFlags()I

    move-result p1

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_6

    goto :goto_1

    :cond_6
    move v2, v4

    :goto_1
    iput-boolean v2, p0, Lh/h;->J:Z

    :cond_7
    :goto_2
    move v2, v4

    goto/16 :goto_8

    :cond_8
    if-eq v0, v5, :cond_12

    if-eq v0, v1, :cond_9

    goto :goto_2

    .line 7
    :cond_9
    iget-object v0, p0, Lh/h;->q:Ll/a;

    if-eqz v0, :cond_a

    goto/16 :goto_8

    :cond_a
    invoke-virtual {p0, v4}, Lh/h;->O(I)Lh/h$j;

    move-result-object v0

    iget-object v1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz v1, :cond_c

    invoke-interface {v1}, Landroidx/appcompat/widget/g0;->h()Z

    move-result v1

    if-eqz v1, :cond_c

    iget-object v1, p0, Lh/h;->g:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result v1

    if-nez v1, :cond_c

    iget-object v1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-interface {v1}, Landroidx/appcompat/widget/g0;->c()Z

    move-result v1

    if-nez v1, :cond_b

    iget-boolean v1, p0, Lh/h;->M:Z

    if-nez v1, :cond_f

    invoke-virtual {p0, v0, p1}, Lh/h;->V(Lh/h$j;Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-interface {p1}, Landroidx/appcompat/widget/g0;->f()Z

    move-result p1

    goto :goto_5

    :cond_b
    iget-object p1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-interface {p1}, Landroidx/appcompat/widget/g0;->e()Z

    move-result p1

    goto :goto_5

    :cond_c
    iget-boolean v1, v0, Lh/h$j;->m:Z

    if-nez v1, :cond_10

    iget-boolean v3, v0, Lh/h$j;->l:Z

    if-eqz v3, :cond_d

    goto :goto_4

    :cond_d
    iget-boolean v1, v0, Lh/h$j;->k:Z

    if-eqz v1, :cond_f

    iget-boolean v1, v0, Lh/h$j;->o:Z

    if-eqz v1, :cond_e

    iput-boolean v4, v0, Lh/h$j;->k:Z

    invoke-virtual {p0, v0, p1}, Lh/h;->V(Lh/h$j;Landroid/view/KeyEvent;)Z

    move-result v1

    goto :goto_3

    :cond_e
    move v1, v2

    :goto_3
    if-eqz v1, :cond_f

    invoke-virtual {p0, v0, p1}, Lh/h;->T(Lh/h$j;Landroid/view/KeyEvent;)V

    move p1, v2

    goto :goto_5

    :cond_f
    move p1, v4

    goto :goto_5

    :cond_10
    :goto_4
    invoke-virtual {p0, v0, v2}, Lh/h;->F(Lh/h$j;Z)V

    move p1, v1

    :goto_5
    if-eqz p1, :cond_16

    iget-object p0, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "audio"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    if-eqz p0, :cond_11

    invoke-virtual {p0, v4}, Landroid/media/AudioManager;->playSoundEffect(I)V

    goto :goto_8

    :cond_11
    const-string p0, "AppCompatDelegate"

    const-string p1, "Couldn\'t get audio manager"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 8
    :cond_12
    iget-boolean p1, p0, Lh/h;->J:Z

    iput-boolean v4, p0, Lh/h;->J:Z

    invoke-virtual {p0, v4}, Lh/h;->O(I)Lh/h$j;

    move-result-object v0

    iget-boolean v1, v0, Lh/h$j;->m:Z

    if-eqz v1, :cond_13

    if-nez p1, :cond_16

    invoke-virtual {p0, v0, v2}, Lh/h;->F(Lh/h$j;Z)V

    goto :goto_8

    .line 9
    :cond_13
    iget-object p1, p0, Lh/h;->q:Ll/a;

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Ll/a;->c()V

    goto :goto_6

    .line 10
    :cond_14
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object p0, p0, Lh/h;->k:Lh/a;

    if-eqz p0, :cond_15

    .line 11
    invoke-virtual {p0}, Lh/a;->b()Z

    move-result p0

    if-eqz p0, :cond_15

    :goto_6
    move p0, v2

    goto :goto_7

    :cond_15
    move p0, v4

    :goto_7
    if-eqz p0, :cond_7

    :cond_16
    :goto_8
    return v2
.end method

.method public I(I)V
    .locals 3

    invoke-virtual {p0, p1}, Lh/h;->O(I)Lh/h$j;

    move-result-object v0

    iget-object v1, v0, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    if-eqz v1, :cond_1

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, v0, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {v2, v1}, Landroidx/appcompat/view/menu/e;->v(Landroid/os/Bundle;)V

    invoke-virtual {v1}, Landroid/os/Bundle;->size()I

    move-result v2

    if-lez v2, :cond_0

    iput-object v1, v0, Lh/h$j;->p:Landroid/os/Bundle;

    :cond_0
    iget-object v1, v0, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {v1}, Landroidx/appcompat/view/menu/e;->y()V

    iget-object v1, v0, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {v1}, Landroidx/appcompat/view/menu/e;->clear()V

    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, v0, Lh/h$j;->o:Z

    iput-boolean v1, v0, Lh/h$j;->n:Z

    const/16 v0, 0x6c

    if-eq p1, v0, :cond_2

    if-nez p1, :cond_3

    :cond_2
    iget-object p1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lh/h;->O(I)Lh/h$j;

    move-result-object v0

    iput-boolean p1, v0, Lh/h$j;->k:Z

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lh/h;->V(Lh/h$j;Landroid/view/KeyEvent;)Z

    :cond_3
    return-void
.end method

.method public J()V
    .locals 0

    iget-object p0, p0, Lh/h;->u:Ll0/w;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ll0/w;->b()V

    :cond_0
    return-void
.end method

.method public final K()V
    .locals 9

    iget-boolean v0, p0, Lh/h;->v:Z

    if-nez v0, :cond_1b

    .line 1
    iget-object v0, p0, Lh/h;->g:Landroid/content/Context;

    sget-object v1, Lg/c;->j:[I

    invoke-virtual {v0, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/16 v1, 0x75

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_1a

    const/16 v2, 0x7e

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    const/16 v4, 0x6c

    const/4 v5, 0x1

    if-eqz v2, :cond_0

    invoke-virtual {p0, v5}, Lh/h;->t(I)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v4}, Lh/h;->t(I)Z

    :cond_1
    :goto_0
    const/16 v1, 0x76

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    const/16 v2, 0x6d

    if-eqz v1, :cond_2

    invoke-virtual {p0, v2}, Lh/h;->t(I)Z

    :cond_2
    const/16 v1, 0x77

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lh/h;->t(I)Z

    :cond_3
    invoke-virtual {v0, v3, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Lh/h;->E:Z

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Lh/h;->L()V

    iget-object v0, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    iget-object v0, p0, Lh/h;->g:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-boolean v1, p0, Lh/h;->F:Z

    const/4 v6, 0x0

    if-nez v1, :cond_9

    iget-boolean v1, p0, Lh/h;->E:Z

    if-eqz v1, :cond_4

    const v1, 0x7f0c000c

    invoke-virtual {v0, v1, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-boolean v3, p0, Lh/h;->C:Z

    iput-boolean v3, p0, Lh/h;->B:Z

    goto/16 :goto_3

    :cond_4
    iget-boolean v0, p0, Lh/h;->B:Z

    if-eqz v0, :cond_8

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object v1, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v7, 0x7f04000b

    invoke-virtual {v1, v7, v0, v5}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_5

    new-instance v1, Ll/c;

    iget-object v7, p0, Lh/h;->g:Landroid/content/Context;

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-direct {v1, v7, v0}, Ll/c;-><init>(Landroid/content/Context;I)V

    goto :goto_1

    :cond_5
    iget-object v1, p0, Lh/h;->g:Landroid/content/Context;

    :goto_1
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0017

    invoke-virtual {v0, v1, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const v1, 0x7f09009c

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/widget/g0;

    iput-object v1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-virtual {p0}, Lh/h;->P()Landroid/view/Window$Callback;

    move-result-object v7

    invoke-interface {v1, v7}, Landroidx/appcompat/widget/g0;->setWindowCallback(Landroid/view/Window$Callback;)V

    iget-boolean v1, p0, Lh/h;->C:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-interface {v1, v2}, Landroidx/appcompat/widget/g0;->k(I)V

    :cond_6
    iget-boolean v1, p0, Lh/h;->z:Z

    if-eqz v1, :cond_7

    iget-object v1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    const/4 v2, 0x2

    invoke-interface {v1, v2}, Landroidx/appcompat/widget/g0;->k(I)V

    :cond_7
    iget-boolean v1, p0, Lh/h;->A:Z

    if-eqz v1, :cond_b

    iget-object v1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    const/4 v2, 0x5

    invoke-interface {v1, v2}, Landroidx/appcompat/widget/g0;->k(I)V

    goto :goto_3

    :cond_8
    move-object v0, v6

    goto :goto_3

    :cond_9
    iget-boolean v1, p0, Lh/h;->D:Z

    if-eqz v1, :cond_a

    const v1, 0x7f0c0016

    goto :goto_2

    :cond_a
    const v1, 0x7f0c0015

    :goto_2
    invoke-virtual {v0, v1, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    :cond_b
    :goto_3
    if-eqz v0, :cond_19

    new-instance v1, Lh/i;

    invoke-direct {v1, p0}, Lh/i;-><init>(Lh/h;)V

    sget-object v2, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 2
    invoke-static {v0, v1}, Ll0/u$i;->u(Landroid/view/View;Ll0/m;)V

    .line 3
    iget-object v1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-nez v1, :cond_c

    const v1, 0x7f0901e5

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lh/h;->x:Landroid/widget/TextView;

    :cond_c
    sget-object v1, Landroidx/appcompat/widget/f1;->a:Ljava/lang/reflect/Method;

    const-string v1, "ViewUtils"

    .line 4
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v7, "makeOptionalFitsSystemWindows"

    new-array v8, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->isAccessible()Z

    move-result v7

    if-nez v7, :cond_d

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    :cond_d
    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v2

    const-string v7, "Could not invoke makeOptionalFitsSystemWindows"

    invoke-static {v1, v7, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    :catch_1
    const-string v2, "Could not find method makeOptionalFitsSystemWindows. Oh well..."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4
    const v1, 0x7f090036

    .line 5
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/widget/ContentFrameLayout;

    iget-object v2, p0, Lh/h;->h:Landroid/view/Window;

    const v7, 0x1020002

    invoke-virtual {v2, v7}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_f

    :goto_5
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    if-lez v8, :cond_e

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeViewAt(I)V

    invoke-virtual {v1, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    goto :goto_5

    :cond_e
    const/4 v8, -0x1

    invoke-virtual {v2, v8}, Landroid/view/ViewGroup;->setId(I)V

    invoke-virtual {v1, v7}, Landroid/widget/FrameLayout;->setId(I)V

    instance-of v8, v2, Landroid/widget/FrameLayout;

    if-eqz v8, :cond_f

    check-cast v2, Landroid/widget/FrameLayout;

    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_f
    iget-object v2, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {v2, v0}, Landroid/view/Window;->setContentView(Landroid/view/View;)V

    new-instance v2, Lh/j;

    invoke-direct {v2, p0}, Lh/j;-><init>(Lh/h;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/ContentFrameLayout;->setAttachListener(Landroidx/appcompat/widget/ContentFrameLayout$a;)V

    .line 6
    iput-object v0, p0, Lh/h;->w:Landroid/view/ViewGroup;

    .line 7
    iget-object v0, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_10

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_6

    :cond_10
    iget-object v0, p0, Lh/h;->m:Ljava/lang/CharSequence;

    .line 8
    :goto_6
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_13

    iget-object v1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz v1, :cond_11

    invoke-interface {v1, v0}, Landroidx/appcompat/widget/g0;->setWindowTitle(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 9
    :cond_11
    iget-object v1, p0, Lh/h;->k:Lh/a;

    if-eqz v1, :cond_12

    .line 10
    invoke-virtual {v1, v0}, Lh/a;->o(Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_12
    iget-object v1, p0, Lh/h;->x:Landroid/widget/TextView;

    if-eqz v1, :cond_13

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11
    :cond_13
    :goto_7
    iget-object v0, p0, Lh/h;->w:Landroid/view/ViewGroup;

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/ContentFrameLayout;

    iget-object v1, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v6

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    .line 12
    iget-object v8, v0, Landroidx/appcompat/widget/ContentFrameLayout;->j:Landroid/graphics/Rect;

    invoke-virtual {v8, v2, v6, v7, v1}, Landroid/graphics/Rect;->set(IIII)V

    sget-object v1, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 13
    invoke-static {v0}, Ll0/u$g;->c(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 14
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 15
    :cond_14
    iget-object v1, p0, Lh/h;->g:Landroid/content/Context;

    sget-object v2, Lg/c;->j:[I

    invoke-virtual {v1, v2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v1

    const/16 v2, 0x7c

    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getMinWidthMajor()Landroid/util/TypedValue;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    const/16 v2, 0x7d

    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getMinWidthMinor()Landroid/util/TypedValue;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    const/16 v2, 0x7a

    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedWidthMajor()Landroid/util/TypedValue;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_15
    const/16 v2, 0x7b

    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedWidthMinor()Landroid/util/TypedValue;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_16
    const/16 v2, 0x78

    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v6

    if-eqz v6, :cond_17

    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedHeightMajor()Landroid/util/TypedValue;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_17
    const/16 v2, 0x79

    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v6

    if-eqz v6, :cond_18

    invoke-virtual {v0}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedHeightMinor()Landroid/util/TypedValue;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_18
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 16
    iput-boolean v5, p0, Lh/h;->v:Z

    invoke-virtual {p0, v3}, Lh/h;->O(I)Lh/h$j;

    move-result-object v0

    iget-boolean v1, p0, Lh/h;->M:Z

    if-nez v1, :cond_1b

    iget-object v0, v0, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    if-nez v0, :cond_1b

    invoke-virtual {p0, v4}, Lh/h;->R(I)V

    goto :goto_8

    .line 17
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "AppCompat does not support the current theme features: { windowActionBar: "

    invoke-static {v1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lh/h;->B:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", windowActionBarOverlay: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lh/h;->C:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", android:windowIsFloating: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lh/h;->E:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", windowActionModeOverlay: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lh/h;->D:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", windowNoTitle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lh/h;->F:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1a
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "You need to use a Theme.AppCompat theme (or descendant) with this activity."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1b
    :goto_8
    return-void
.end method

.method public final L()V
    .locals 2

    iget-object v0, p0, Lh/h;->h:Landroid/view/Window;

    if-nez v0, :cond_0

    iget-object v0, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {p0, v0}, Lh/h;->C(Landroid/view/Window;)V

    :cond_0
    iget-object p0, p0, Lh/h;->h:Landroid/view/Window;

    if-eqz p0, :cond_1

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "We have not been given a Window"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public M(Landroid/view/Menu;)Lh/h$j;
    .locals 4

    iget-object p0, p0, Lh/h;->H:[Lh/h$j;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    array-length v1, p0

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    if-ge v0, v1, :cond_2

    aget-object v2, p0, v0

    if-eqz v2, :cond_1

    iget-object v3, v2, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    if-ne v3, p1, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public final N(Landroid/content/Context;)Lh/h$g;
    .locals 3

    iget-object v0, p0, Lh/h;->S:Lh/h$g;

    if-nez v0, :cond_1

    new-instance v0, Lh/h$h;

    .line 1
    sget-object v1, Lh/s;->d:Lh/s;

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lh/s;

    const-string v2, "location"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/location/LocationManager;

    invoke-direct {v1, p1, v2}, Lh/s;-><init>(Landroid/content/Context;Landroid/location/LocationManager;)V

    sput-object v1, Lh/s;->d:Lh/s;

    :cond_0
    sget-object p1, Lh/s;->d:Lh/s;

    .line 2
    invoke-direct {v0, p0, p1}, Lh/h$h;-><init>(Lh/h;Lh/s;)V

    iput-object v0, p0, Lh/h;->S:Lh/h$g;

    :cond_1
    iget-object p0, p0, Lh/h;->S:Lh/h$g;

    return-object p0
.end method

.method public O(I)Lh/h$j;
    .locals 4

    iget-object v0, p0, Lh/h;->H:[Lh/h$j;

    if-eqz v0, :cond_0

    array-length v1, v0

    if-gt v1, p1, :cond_2

    :cond_0
    add-int/lit8 v1, p1, 0x1

    new-array v1, v1, [Lh/h$j;

    if-eqz v0, :cond_1

    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    iput-object v1, p0, Lh/h;->H:[Lh/h$j;

    move-object v0, v1

    :cond_2
    aget-object p0, v0, p1

    if-nez p0, :cond_3

    new-instance p0, Lh/h$j;

    invoke-direct {p0, p1}, Lh/h$j;-><init>(I)V

    aput-object p0, v0, p1

    :cond_3
    return-object p0
.end method

.method public final P()Landroid/view/Window$Callback;
    .locals 0

    iget-object p0, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p0

    return-object p0
.end method

.method public final Q()V
    .locals 3

    invoke-virtual {p0}, Lh/h;->K()V

    iget-boolean v0, p0, Lh/h;->B:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lh/h;->k:Lh/a;

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_1

    new-instance v0, Lh/t;

    iget-object v1, p0, Lh/h;->f:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    iget-boolean v2, p0, Lh/h;->C:Z

    invoke-direct {v0, v1, v2}, Lh/t;-><init>(Landroid/app/Activity;Z)V

    :goto_0
    iput-object v0, p0, Lh/h;->k:Lh/a;

    goto :goto_1

    :cond_1
    instance-of v0, v0, Landroid/app/Dialog;

    if-eqz v0, :cond_2

    new-instance v0, Lh/t;

    iget-object v1, p0, Lh/h;->f:Ljava/lang/Object;

    check-cast v1, Landroid/app/Dialog;

    invoke-direct {v0, v1}, Lh/t;-><init>(Landroid/app/Dialog;)V

    goto :goto_0

    :cond_2
    :goto_1
    iget-object v0, p0, Lh/h;->k:Lh/a;

    if-eqz v0, :cond_3

    iget-boolean p0, p0, Lh/h;->X:Z

    invoke-virtual {v0, p0}, Lh/a;->l(Z)V

    :cond_3
    :goto_2
    return-void
.end method

.method public final R(I)V
    .locals 3

    iget v0, p0, Lh/h;->V:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    or-int/2addr p1, v0

    iput p1, p0, Lh/h;->V:I

    iget-boolean p1, p0, Lh/h;->U:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lh/h;->W:Ljava/lang/Runnable;

    sget-object v2, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 1
    invoke-static {p1, v0}, Ll0/u$d;->m(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 2
    iput-boolean v1, p0, Lh/h;->U:Z

    :cond_0
    return-void
.end method

.method public S(Landroid/content/Context;I)I
    .locals 2

    const/16 v0, -0x64

    const/4 v1, -0x1

    if-eq p2, v0, :cond_5

    if-eq p2, v1, :cond_4

    if-eqz p2, :cond_2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_4

    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    .line 1
    iget-object p2, p0, Lh/h;->T:Lh/h$g;

    if-nez p2, :cond_0

    new-instance p2, Lh/h$f;

    invoke-direct {p2, p0, p1}, Lh/h$f;-><init>(Lh/h;Landroid/content/Context;)V

    iput-object p2, p0, Lh/h;->T:Lh/h$g;

    :cond_0
    iget-object p0, p0, Lh/h;->T:Lh/h$g;

    .line 2
    :goto_0
    invoke-virtual {p0}, Lh/h$g;->c()I

    move-result p0

    return p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Unknown value set for night mode. Please use one of the MODE_NIGHT values from AppCompatDelegate."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "uimode"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/UiModeManager;

    invoke-virtual {p2}, Landroid/app/UiModeManager;->getNightMode()I

    move-result p2

    if-nez p2, :cond_3

    return v1

    :cond_3
    invoke-virtual {p0, p1}, Lh/h;->N(Landroid/content/Context;)Lh/h$g;

    move-result-object p0

    goto :goto_0

    :cond_4
    return p2

    :cond_5
    return v1
.end method

.method public final T(Lh/h$j;Landroid/view/KeyEvent;)V
    .locals 13

    iget-boolean v0, p1, Lh/h$j;->m:Z

    if-nez v0, :cond_1d

    iget-boolean v0, p0, Lh/h;->M:Z

    if-eqz v0, :cond_0

    goto/16 :goto_d

    :cond_0
    iget v0, p1, Lh/h$j;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v0, v0, 0xf

    const/4 v3, 0x4

    if-ne v0, v3, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    if-eqz v0, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Lh/h;->P()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_3

    iget v3, p1, Lh/h$j;->a:I

    iget-object v4, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-interface {v0, v3, v4}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0, p1, v2}, Lh/h;->F(Lh/h$j;Z)V

    return-void

    :cond_3
    iget-object v0, p0, Lh/h;->g:Landroid/content/Context;

    const-string v3, "window"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    if-nez v0, :cond_4

    return-void

    :cond_4
    invoke-virtual {p0, p1, p2}, Lh/h;->V(Lh/h$j;Landroid/view/KeyEvent;)Z

    move-result p2

    if-nez p2, :cond_5

    return-void

    :cond_5
    iget-object p2, p1, Lh/h$j;->e:Landroid/view/ViewGroup;

    const/4 v3, -0x1

    const/4 v4, -0x2

    if-eqz p2, :cond_7

    iget-boolean v5, p1, Lh/h$j;->n:Z

    if-eqz v5, :cond_6

    goto :goto_1

    :cond_6
    iget-object p0, p1, Lh/h$j;->g:Landroid/view/View;

    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_1b

    iget p0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne p0, v3, :cond_1b

    move v6, v3

    goto/16 :goto_b

    :cond_7
    :goto_1
    if-nez p2, :cond_c

    .line 1
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object p2, p0, Lh/h;->k:Lh/a;

    if-eqz p2, :cond_8

    .line 2
    invoke-virtual {p2}, Lh/a;->e()Landroid/content/Context;

    move-result-object p2

    goto :goto_2

    :cond_8
    const/4 p2, 0x0

    :goto_2
    if-nez p2, :cond_9

    iget-object p2, p0, Lh/h;->g:Landroid/content/Context;

    .line 3
    :cond_9
    new-instance v3, Landroid/util/TypedValue;

    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v5

    invoke-virtual {p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    const v6, 0x7f040004

    invoke-virtual {v5, v6, v3, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v6, v3, Landroid/util/TypedValue;->resourceId:I

    if-eqz v6, :cond_a

    invoke-virtual {v5, v6, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_a
    const v6, 0x7f0402d1

    invoke-virtual {v5, v6, v3, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v3, v3, Landroid/util/TypedValue;->resourceId:I

    if-eqz v3, :cond_b

    goto :goto_3

    :cond_b
    const v3, 0x7f1101b0

    :goto_3
    invoke-virtual {v5, v3, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    new-instance v3, Ll/c;

    invoke-direct {v3, p2, v1}, Ll/c;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v3}, Ll/c;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p2

    invoke-virtual {p2, v5}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iput-object v3, p1, Lh/h$j;->j:Landroid/content/Context;

    sget-object p2, Lg/c;->j:[I

    invoke-virtual {v3, p2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p2

    const/16 v3, 0x56

    invoke-virtual {p2, v3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    iput v3, p1, Lh/h$j;->b:I

    invoke-virtual {p2, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    iput v3, p1, Lh/h$j;->d:I

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 4
    new-instance p2, Lh/h$i;

    iget-object v3, p1, Lh/h$j;->j:Landroid/content/Context;

    invoke-direct {p2, p0, v3}, Lh/h$i;-><init>(Lh/h;Landroid/content/Context;)V

    iput-object p2, p1, Lh/h$j;->e:Landroid/view/ViewGroup;

    const/16 p2, 0x51

    iput p2, p1, Lh/h$j;->c:I

    goto :goto_4

    .line 5
    :cond_c
    iget-boolean v3, p1, Lh/h$j;->n:Z

    if-eqz v3, :cond_d

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    if-lez p2, :cond_d

    iget-object p2, p1, Lh/h$j;->e:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 6
    :cond_d
    :goto_4
    iget-object p2, p1, Lh/h$j;->g:Landroid/view/View;

    if-eqz p2, :cond_e

    iput-object p2, p1, Lh/h$j;->f:Landroid/view/View;

    goto :goto_5

    :cond_e
    iget-object p2, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    if-nez p2, :cond_f

    goto :goto_6

    :cond_f
    iget-object p2, p0, Lh/h;->p:Lh/h$k;

    if-nez p2, :cond_10

    new-instance p2, Lh/h$k;

    invoke-direct {p2, p0}, Lh/h$k;-><init>(Lh/h;)V

    iput-object p2, p0, Lh/h;->p:Lh/h$k;

    :cond_10
    iget-object p0, p0, Lh/h;->p:Lh/h$k;

    .line 7
    iget-object p2, p1, Lh/h$j;->i:Landroidx/appcompat/view/menu/c;

    if-nez p2, :cond_11

    new-instance p2, Landroidx/appcompat/view/menu/c;

    iget-object v3, p1, Lh/h$j;->j:Landroid/content/Context;

    const v5, 0x7f0c0010

    invoke-direct {p2, v3, v5}, Landroidx/appcompat/view/menu/c;-><init>(Landroid/content/Context;I)V

    iput-object p2, p1, Lh/h$j;->i:Landroidx/appcompat/view/menu/c;

    .line 8
    iput-object p0, p2, Landroidx/appcompat/view/menu/c;->h:Landroidx/appcompat/view/menu/i$a;

    .line 9
    iget-object p0, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    .line 10
    iget-object v3, p0, Landroidx/appcompat/view/menu/e;->a:Landroid/content/Context;

    invoke-virtual {p0, p2, v3}, Landroidx/appcompat/view/menu/e;->b(Landroidx/appcompat/view/menu/i;Landroid/content/Context;)V

    .line 11
    :cond_11
    iget-object p0, p1, Lh/h$j;->i:Landroidx/appcompat/view/menu/c;

    iget-object p2, p1, Lh/h$j;->e:Landroid/view/ViewGroup;

    .line 12
    iget-object v3, p0, Landroidx/appcompat/view/menu/c;->g:Landroidx/appcompat/view/menu/ExpandedMenuView;

    if-nez v3, :cond_13

    iget-object v3, p0, Landroidx/appcompat/view/menu/c;->e:Landroid/view/LayoutInflater;

    const v5, 0x7f0c000d

    invoke-virtual {v3, v5, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/appcompat/view/menu/ExpandedMenuView;

    iput-object p2, p0, Landroidx/appcompat/view/menu/c;->g:Landroidx/appcompat/view/menu/ExpandedMenuView;

    iget-object p2, p0, Landroidx/appcompat/view/menu/c;->i:Landroidx/appcompat/view/menu/c$a;

    if-nez p2, :cond_12

    new-instance p2, Landroidx/appcompat/view/menu/c$a;

    invoke-direct {p2, p0}, Landroidx/appcompat/view/menu/c$a;-><init>(Landroidx/appcompat/view/menu/c;)V

    iput-object p2, p0, Landroidx/appcompat/view/menu/c;->i:Landroidx/appcompat/view/menu/c$a;

    :cond_12
    iget-object p2, p0, Landroidx/appcompat/view/menu/c;->g:Landroidx/appcompat/view/menu/ExpandedMenuView;

    iget-object v3, p0, Landroidx/appcompat/view/menu/c;->i:Landroidx/appcompat/view/menu/c$a;

    invoke-virtual {p2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p2, p0, Landroidx/appcompat/view/menu/c;->g:Landroidx/appcompat/view/menu/ExpandedMenuView;

    invoke-virtual {p2, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_13
    iget-object p0, p0, Landroidx/appcompat/view/menu/c;->g:Landroidx/appcompat/view/menu/ExpandedMenuView;

    .line 13
    iput-object p0, p1, Lh/h$j;->f:Landroid/view/View;

    if-eqz p0, :cond_14

    :goto_5
    move p0, v2

    goto :goto_7

    :cond_14
    :goto_6
    move p0, v1

    :goto_7
    if-eqz p0, :cond_1c

    .line 14
    iget-object p0, p1, Lh/h$j;->f:Landroid/view/View;

    if-nez p0, :cond_15

    goto :goto_9

    :cond_15
    iget-object p0, p1, Lh/h$j;->g:Landroid/view/View;

    if-eqz p0, :cond_16

    goto :goto_8

    :cond_16
    iget-object p0, p1, Lh/h$j;->i:Landroidx/appcompat/view/menu/c;

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/c;->a()Landroid/widget/ListAdapter;

    move-result-object p0

    check-cast p0, Landroidx/appcompat/view/menu/c$a;

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/c$a;->getCount()I

    move-result p0

    if-lez p0, :cond_17

    :goto_8
    move p0, v2

    goto :goto_a

    :cond_17
    :goto_9
    move p0, v1

    :goto_a
    if-nez p0, :cond_18

    goto :goto_c

    .line 15
    :cond_18
    iget-object p0, p1, Lh/h$j;->f:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-nez p0, :cond_19

    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p0, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    :cond_19
    iget p2, p1, Lh/h$j;->b:I

    iget-object v3, p1, Lh/h$j;->e:Landroid/view/ViewGroup;

    invoke-virtual {v3, p2}, Landroid/view/ViewGroup;->setBackgroundResource(I)V

    iget-object p2, p1, Lh/h$j;->f:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of v3, p2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1a

    check-cast p2, Landroid/view/ViewGroup;

    iget-object v3, p1, Lh/h$j;->f:Landroid/view/View;

    invoke-virtual {p2, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1a
    iget-object p2, p1, Lh/h$j;->e:Landroid/view/ViewGroup;

    iget-object v3, p1, Lh/h$j;->f:Landroid/view/View;

    invoke-virtual {p2, v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p1, Lh/h$j;->f:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result p0

    if-nez p0, :cond_1b

    iget-object p0, p1, Lh/h$j;->f:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_1b
    move v6, v4

    :goto_b
    iput-boolean v1, p1, Lh/h$j;->l:Z

    new-instance p0, Landroid/view/WindowManager$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x3ea

    const/high16 v11, 0x820000

    const/4 v12, -0x3

    move-object v5, p0

    invoke-direct/range {v5 .. v12}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIIIII)V

    iget p2, p1, Lh/h$j;->c:I

    iput p2, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget p2, p1, Lh/h$j;->d:I

    iput p2, p0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    iget-object p2, p1, Lh/h$j;->e:Landroid/view/ViewGroup;

    invoke-interface {v0, p2, p0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-boolean v2, p1, Lh/h$j;->m:Z

    return-void

    :cond_1c
    :goto_c
    iput-boolean v2, p1, Lh/h$j;->n:Z

    :cond_1d
    :goto_d
    return-void
.end method

.method public final U(Lh/h$j;ILandroid/view/KeyEvent;I)Z
    .locals 2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isSystem()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p1, Lh/h$j;->k:Z

    if-nez v0, :cond_1

    invoke-virtual {p0, p1, p3}, Lh/h;->V(Lh/h$j;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p2, p3, p4}, Landroidx/appcompat/view/menu/e;->performShortcut(ILandroid/view/KeyEvent;I)Z

    move-result v1

    :cond_2
    if-eqz v1, :cond_3

    const/4 p2, 0x1

    and-int/lit8 p3, p4, 0x1

    if-nez p3, :cond_3

    iget-object p3, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-nez p3, :cond_3

    invoke-virtual {p0, p1, p2}, Lh/h;->F(Lh/h$j;Z)V

    :cond_3
    return v1
.end method

.method public final V(Lh/h$j;Landroid/view/KeyEvent;)Z
    .locals 11

    iget-boolean v0, p0, Lh/h;->M:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p1, Lh/h$j;->k:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    :cond_1
    iget-object v0, p0, Lh/h;->I:Lh/h$j;

    if-eqz v0, :cond_2

    if-eq v0, p1, :cond_2

    invoke-virtual {p0, v0, v1}, Lh/h;->F(Lh/h$j;Z)V

    :cond_2
    invoke-virtual {p0}, Lh/h;->P()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_3

    iget v3, p1, Lh/h$j;->a:I

    invoke-interface {v0, v3}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p1, Lh/h$j;->g:Landroid/view/View;

    :cond_3
    iget v3, p1, Lh/h$j;->a:I

    const/16 v4, 0x6c

    if-eqz v3, :cond_5

    if-ne v3, v4, :cond_4

    goto :goto_0

    :cond_4
    move v3, v1

    goto :goto_1

    :cond_5
    :goto_0
    move v3, v2

    :goto_1
    if-eqz v3, :cond_6

    iget-object v5, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz v5, :cond_6

    invoke-interface {v5}, Landroidx/appcompat/widget/g0;->g()V

    :cond_6
    iget-object v5, p1, Lh/h$j;->g:Landroid/view/View;

    if-nez v5, :cond_19

    if-eqz v3, :cond_7

    .line 1
    iget-object v5, p0, Lh/h;->k:Lh/a;

    .line 2
    instance-of v5, v5, Lh/q;

    if-nez v5, :cond_19

    :cond_7
    iget-object v5, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    const/4 v6, 0x0

    if-eqz v5, :cond_8

    iget-boolean v7, p1, Lh/h$j;->o:Z

    if-eqz v7, :cond_13

    :cond_8
    if-nez v5, :cond_e

    .line 3
    iget-object v5, p0, Lh/h;->g:Landroid/content/Context;

    iget v7, p1, Lh/h$j;->a:I

    if-eqz v7, :cond_9

    if-ne v7, v4, :cond_d

    :cond_9
    iget-object v4, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz v4, :cond_d

    new-instance v4, Landroid/util/TypedValue;

    invoke-direct {v4}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v5}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    const v8, 0x7f04000b

    invoke-virtual {v7, v8, v4, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v8, v4, Landroid/util/TypedValue;->resourceId:I

    const v9, 0x7f04000c

    if-eqz v8, :cond_a

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iget v10, v4, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v8, v10, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    invoke-virtual {v8, v9, v4, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    goto :goto_2

    :cond_a
    invoke-virtual {v7, v9, v4, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-object v8, v6

    :goto_2
    iget v9, v4, Landroid/util/TypedValue;->resourceId:I

    if-eqz v9, :cond_c

    if-nez v8, :cond_b

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    :cond_b
    iget v4, v4, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v8, v4, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_c
    if-eqz v8, :cond_d

    new-instance v4, Ll/c;

    invoke-direct {v4, v5, v1}, Ll/c;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v4}, Ll/c;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    move-object v5, v4

    :cond_d
    new-instance v4, Landroidx/appcompat/view/menu/e;

    invoke-direct {v4, v5}, Landroidx/appcompat/view/menu/e;-><init>(Landroid/content/Context;)V

    .line 4
    iput-object p0, v4, Landroidx/appcompat/view/menu/e;->e:Landroidx/appcompat/view/menu/e$a;

    .line 5
    invoke-virtual {p1, v4}, Lh/h$j;->a(Landroidx/appcompat/view/menu/e;)V

    .line 6
    iget-object v4, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    if-nez v4, :cond_e

    return v1

    :cond_e
    if-eqz v3, :cond_10

    iget-object v4, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz v4, :cond_10

    iget-object v5, p0, Lh/h;->o:Lh/h$c;

    if-nez v5, :cond_f

    new-instance v5, Lh/h$c;

    invoke-direct {v5, p0}, Lh/h$c;-><init>(Lh/h;)V

    iput-object v5, p0, Lh/h;->o:Lh/h$c;

    :cond_f
    iget-object v5, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    iget-object v7, p0, Lh/h;->o:Lh/h$c;

    invoke-interface {v4, v5, v7}, Landroidx/appcompat/widget/g0;->a(Landroid/view/Menu;Landroidx/appcompat/view/menu/i$a;)V

    :cond_10
    iget-object v4, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {v4}, Landroidx/appcompat/view/menu/e;->y()V

    iget v4, p1, Lh/h$j;->a:I

    iget-object v5, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-interface {v0, v4, v5}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result v4

    if-nez v4, :cond_12

    invoke-virtual {p1, v6}, Lh/h$j;->a(Landroidx/appcompat/view/menu/e;)V

    if-eqz v3, :cond_11

    iget-object p1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz p1, :cond_11

    iget-object p0, p0, Lh/h;->o:Lh/h$c;

    invoke-interface {p1, v6, p0}, Landroidx/appcompat/widget/g0;->a(Landroid/view/Menu;Landroidx/appcompat/view/menu/i$a;)V

    :cond_11
    return v1

    :cond_12
    iput-boolean v1, p1, Lh/h$j;->o:Z

    :cond_13
    iget-object v4, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {v4}, Landroidx/appcompat/view/menu/e;->y()V

    iget-object v4, p1, Lh/h$j;->p:Landroid/os/Bundle;

    if-eqz v4, :cond_14

    iget-object v5, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {v5, v4}, Landroidx/appcompat/view/menu/e;->u(Landroid/os/Bundle;)V

    iput-object v6, p1, Lh/h$j;->p:Landroid/os/Bundle;

    :cond_14
    iget-object v4, p1, Lh/h$j;->g:Landroid/view/View;

    iget-object v5, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-interface {v0, v1, v4, v5}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v0

    if-nez v0, :cond_16

    if-eqz v3, :cond_15

    iget-object p2, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz p2, :cond_15

    iget-object p0, p0, Lh/h;->o:Lh/h$c;

    invoke-interface {p2, v6, p0}, Landroidx/appcompat/widget/g0;->a(Landroid/view/Menu;Landroidx/appcompat/view/menu/i$a;)V

    :cond_15
    iget-object p0, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/e;->x()V

    return v1

    :cond_16
    if-eqz p2, :cond_17

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result p2

    goto :goto_3

    :cond_17
    const/4 p2, -0x1

    :goto_3
    invoke-static {p2}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    move-result p2

    if-eq p2, v2, :cond_18

    move p2, v2

    goto :goto_4

    :cond_18
    move p2, v1

    :goto_4
    iget-object v0, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {v0, p2}, Landroidx/appcompat/view/menu/e;->setQwertyMode(Z)V

    iget-object p2, p1, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-virtual {p2}, Landroidx/appcompat/view/menu/e;->x()V

    :cond_19
    iput-boolean v2, p1, Lh/h$j;->k:Z

    iput-boolean v1, p1, Lh/h$j;->l:Z

    iput-object p1, p0, Lh/h;->I:Lh/h$j;

    return v2
.end method

.method public final W()Z
    .locals 1

    iget-boolean v0, p0, Lh/h;->v:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lh/h;->w:Landroid/view/ViewGroup;

    if-eqz p0, :cond_0

    sget-object v0, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 1
    invoke-static {p0}, Ll0/u$g;->c(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final X()V
    .locals 1

    iget-boolean p0, p0, Lh/h;->v:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Landroid/util/AndroidRuntimeException;

    const-string v0, "Window feature must be requested before adding content"

    invoke-direct {p0, v0}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final Y(Ll0/a0;Landroid/graphics/Rect;)I
    .locals 10

    invoke-virtual {p1}, Ll0/a0;->e()I

    move-result p2

    iget-object v0, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-object v3, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->isShown()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_d

    iget-object v3, p0, Lh/h;->Y:Landroid/graphics/Rect;

    if-nez v3, :cond_0

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    iput-object v3, p0, Lh/h;->Y:Landroid/graphics/Rect;

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    iput-object v3, p0, Lh/h;->Z:Landroid/graphics/Rect;

    :cond_0
    iget-object v3, p0, Lh/h;->Y:Landroid/graphics/Rect;

    iget-object v5, p0, Lh/h;->Z:Landroid/graphics/Rect;

    invoke-virtual {p1}, Ll0/a0;->c()I

    move-result v6

    invoke-virtual {p1}, Ll0/a0;->e()I

    move-result v7

    invoke-virtual {p1}, Ll0/a0;->d()I

    move-result v8

    invoke-virtual {p1}, Ll0/a0;->b()I

    move-result p1

    invoke-virtual {v3, v6, v7, v8, p1}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p1, p0, Lh/h;->w:Landroid/view/ViewGroup;

    invoke-static {p1, v3, v5}, Landroidx/appcompat/widget/f1;->a(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    iget p1, v3, Landroid/graphics/Rect;->top:I

    iget v5, v3, Landroid/graphics/Rect;->left:I

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iget-object v6, p0, Lh/h;->w:Landroid/view/ViewGroup;

    sget-object v7, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 1
    invoke-static {v6}, Ll0/u$j;->a(Landroid/view/View;)Ll0/a0;

    move-result-object v6

    if-nez v6, :cond_1

    move v7, v2

    goto :goto_0

    .line 2
    :cond_1
    invoke-virtual {v6}, Ll0/a0;->c()I

    move-result v7

    :goto_0
    if-nez v6, :cond_2

    move v6, v2

    goto :goto_1

    :cond_2
    invoke-virtual {v6}, Ll0/a0;->d()I

    move-result v6

    :goto_1
    iget v8, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ne v8, p1, :cond_4

    iget v8, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v8, v5, :cond_4

    iget v8, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v8, v3, :cond_3

    goto :goto_2

    :cond_3
    move v3, v2

    goto :goto_3

    :cond_4
    :goto_2
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    move v3, v4

    :goto_3
    if-lez p1, :cond_5

    iget-object p1, p0, Lh/h;->y:Landroid/view/View;

    if-nez p1, :cond_5

    new-instance p1, Landroid/view/View;

    iget-object v5, p0, Lh/h;->g:Landroid/content/Context;

    invoke-direct {p1, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lh/h;->y:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/16 v8, 0x33

    const/4 v9, -0x1

    invoke-direct {p1, v9, v5, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iput v7, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v6, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget-object v5, p0, Lh/h;->w:Landroid/view/ViewGroup;

    iget-object v6, p0, Lh/h;->y:Landroid/view/View;

    invoke-virtual {v5, v6, v9, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    :cond_5
    iget-object p1, p0, Lh/h;->y:Landroid/view/View;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v5, p1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget v8, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ne v5, v8, :cond_6

    iget v5, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v5, v7, :cond_6

    iget v5, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v5, v6, :cond_7

    :cond_6
    iput v8, p1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput v7, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v6, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget-object v5, p0, Lh/h;->y:Landroid/view/View;

    invoke-virtual {v5, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    :goto_4
    iget-object p1, p0, Lh/h;->y:Landroid/view/View;

    if-eqz p1, :cond_8

    move v5, v4

    goto :goto_5

    :cond_8
    move v5, v2

    :goto_5
    if-eqz v5, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lh/h;->y:Landroid/view/View;

    .line 3
    invoke-static {p1}, Ll0/u$d;->g(Landroid/view/View;)I

    move-result v6

    and-int/lit16 v6, v6, 0x2000

    if-eqz v6, :cond_9

    goto :goto_6

    :cond_9
    move v4, v2

    .line 4
    :goto_6
    iget-object v6, p0, Lh/h;->g:Landroid/content/Context;

    if-eqz v4, :cond_a

    const v4, 0x7f060006

    goto :goto_7

    :cond_a
    const v4, 0x7f060005

    :goto_7
    sget-object v7, Lc0/a;->a:Ljava/lang/Object;

    .line 5
    invoke-static {v6, v4}, Lc0/a$c;->a(Landroid/content/Context;I)I

    move-result v4

    .line 6
    invoke-virtual {p1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 7
    :cond_b
    iget-boolean p1, p0, Lh/h;->D:Z

    if-nez p1, :cond_c

    if-eqz v5, :cond_c

    move p2, v2

    :cond_c
    move v4, v3

    goto :goto_8

    :cond_d
    iget p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eqz p1, :cond_e

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    move v5, v2

    goto :goto_8

    :cond_e
    move v4, v2

    move v5, v4

    :goto_8
    if-eqz v4, :cond_10

    iget-object p1, p0, Lh/h;->r:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_9

    :cond_f
    move v5, v2

    :cond_10
    :goto_9
    iget-object p0, p0, Lh/h;->y:Landroid/view/View;

    if-eqz p0, :cond_12

    if-eqz v5, :cond_11

    move v1, v2

    :cond_11
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_12
    return p2
.end method

.method public a(Landroidx/appcompat/view/menu/e;Landroid/view/MenuItem;)Z
    .locals 2

    invoke-virtual {p0}, Lh/h;->P()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lh/h;->M:Z

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/e;->k()Landroidx/appcompat/view/menu/e;

    move-result-object p1

    invoke-virtual {p0, p1}, Lh/h;->M(Landroid/view/Menu;)Lh/h$j;

    move-result-object p0

    if-eqz p0, :cond_0

    iget p0, p0, Lh/h$j;->a:I

    invoke-interface {v0, p0, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public b(Landroidx/appcompat/view/menu/e;)V
    .locals 5

    .line 1
    iget-object p1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-interface {p1}, Landroidx/appcompat/widget/g0;->h()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lh/h;->g:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-interface {p1}, Landroidx/appcompat/widget/g0;->b()Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_0
    invoke-virtual {p0}, Lh/h;->P()Landroid/view/Window$Callback;

    move-result-object p1

    iget-object v2, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-interface {v2}, Landroidx/appcompat/widget/g0;->c()Z

    move-result v2

    const/16 v3, 0x6c

    if-eqz v2, :cond_1

    iget-object v0, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-interface {v0}, Landroidx/appcompat/widget/g0;->e()Z

    iget-boolean v0, p0, Lh/h;->M:Z

    if-nez v0, :cond_4

    invoke-virtual {p0, v1}, Lh/h;->O(I)Lh/h$j;

    move-result-object p0

    iget-object p0, p0, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-interface {p1, v3, p0}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_4

    iget-boolean v2, p0, Lh/h;->M:Z

    if-nez v2, :cond_4

    iget-boolean v2, p0, Lh/h;->U:Z

    if-eqz v2, :cond_2

    iget v2, p0, Lh/h;->V:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_2

    iget-object v0, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lh/h;->W:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lh/h;->W:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_2
    invoke-virtual {p0, v1}, Lh/h;->O(I)Lh/h$j;

    move-result-object v0

    iget-object v2, v0, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    if-eqz v2, :cond_4

    iget-boolean v4, v0, Lh/h$j;->o:Z

    if-nez v4, :cond_4

    iget-object v4, v0, Lh/h$j;->g:Landroid/view/View;

    invoke-interface {p1, v1, v4, v2}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v0, v0, Lh/h$j;->h:Landroidx/appcompat/view/menu/e;

    invoke-interface {p1, v3, v0}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    iget-object p0, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    invoke-interface {p0}, Landroidx/appcompat/widget/g0;->f()Z

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v1}, Lh/h;->O(I)Lh/h$j;

    move-result-object p1

    iput-boolean v0, p1, Lh/h$j;->n:Z

    invoke-virtual {p0, p1, v1}, Lh/h;->F(Lh/h$j;Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lh/h;->T(Lh/h$j;Landroid/view/KeyEvent;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public c(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    invoke-virtual {p0}, Lh/h;->K()V

    iget-object v0, p0, Lh/h;->w:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p0, Lh/h;->i:Lh/h$e;

    .line 1
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    .line 2
    invoke-interface {p0}, Landroid/view/Window$Callback;->onContentChanged()V

    return-void
.end method

.method public d(Landroid/content/Context;)Landroid/content/Context;
    .locals 7

    const/4 v0, 0x1

    iput-boolean v0, p0, Lh/h;->K:Z

    .line 1
    iget v1, p0, Lh/h;->O:I

    const/16 v2, -0x64

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    .line 2
    :goto_0
    invoke-virtual {p0, p1, v1}, Lh/h;->S(Landroid/content/Context;I)I

    move-result v1

    sget-boolean v2, Lh/h;->e0:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    instance-of v2, p1, Landroid/view/ContextThemeWrapper;

    if-eqz v2, :cond_1

    invoke-virtual {p0, p1, v1, v3}, Lh/h;->G(Landroid/content/Context;ILandroid/content/res/Configuration;)Landroid/content/res/Configuration;

    move-result-object v2

    :try_start_0
    move-object v4, p1

    check-cast v4, Landroid/view/ContextThemeWrapper;

    .line 3
    invoke-virtual {v4, v2}, Landroid/view/ContextThemeWrapper;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 4
    :catch_0
    :cond_1
    instance-of v2, p1, Ll/c;

    if-eqz v2, :cond_2

    invoke-virtual {p0, p1, v1, v3}, Lh/h;->G(Landroid/content/Context;ILandroid/content/res/Configuration;)Landroid/content/res/Configuration;

    move-result-object v2

    :try_start_1
    move-object v4, p1

    check-cast v4, Ll/c;

    invoke-virtual {v4, v2}, Ll/c;->a(Landroid/content/res/Configuration;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    :cond_2
    sget-boolean v2, Lh/h;->d0:Z

    if-nez v2, :cond_3

    return-object p1

    :cond_3
    new-instance v2, Landroid/content/res/Configuration;

    invoke-direct {v2}, Landroid/content/res/Configuration;-><init>()V

    const/4 v4, -0x1

    iput v4, v2, Landroid/content/res/Configuration;->uiMode:I

    const/4 v4, 0x0

    iput v4, v2, Landroid/content/res/Configuration;->fontScale:F

    .line 5
    invoke-virtual {p1, v2}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object v2

    .line 6
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v6, v5, Landroid/content/res/Configuration;->uiMode:I

    iput v6, v2, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v2, v5}, Landroid/content/res/Configuration;->equals(Landroid/content/res/Configuration;)Z

    move-result v6

    if-nez v6, :cond_1a

    .line 7
    new-instance v3, Landroid/content/res/Configuration;

    invoke-direct {v3}, Landroid/content/res/Configuration;-><init>()V

    iput v4, v3, Landroid/content/res/Configuration;->fontScale:F

    invoke-virtual {v2, v5}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v4

    if-nez v4, :cond_4

    goto/16 :goto_1

    :cond_4
    iget v4, v2, Landroid/content/res/Configuration;->fontScale:F

    iget v6, v5, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v4, v4, v6

    if-eqz v4, :cond_5

    iput v6, v3, Landroid/content/res/Configuration;->fontScale:F

    :cond_5
    iget v4, v2, Landroid/content/res/Configuration;->mcc:I

    iget v6, v5, Landroid/content/res/Configuration;->mcc:I

    if-eq v4, v6, :cond_6

    iput v6, v3, Landroid/content/res/Configuration;->mcc:I

    :cond_6
    iget v4, v2, Landroid/content/res/Configuration;->mnc:I

    iget v6, v5, Landroid/content/res/Configuration;->mnc:I

    if-eq v4, v6, :cond_7

    iput v6, v3, Landroid/content/res/Configuration;->mnc:I

    .line 8
    :cond_7
    invoke-virtual {v2}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v4

    invoke-virtual {v5}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/os/LocaleList;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v3, v6}, Landroid/content/res/Configuration;->setLocales(Landroid/os/LocaleList;)V

    iget-object v4, v5, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    iput-object v4, v3, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 9
    :cond_8
    iget v4, v2, Landroid/content/res/Configuration;->touchscreen:I

    iget v6, v5, Landroid/content/res/Configuration;->touchscreen:I

    if-eq v4, v6, :cond_9

    iput v6, v3, Landroid/content/res/Configuration;->touchscreen:I

    :cond_9
    iget v4, v2, Landroid/content/res/Configuration;->keyboard:I

    iget v6, v5, Landroid/content/res/Configuration;->keyboard:I

    if-eq v4, v6, :cond_a

    iput v6, v3, Landroid/content/res/Configuration;->keyboard:I

    :cond_a
    iget v4, v2, Landroid/content/res/Configuration;->keyboardHidden:I

    iget v6, v5, Landroid/content/res/Configuration;->keyboardHidden:I

    if-eq v4, v6, :cond_b

    iput v6, v3, Landroid/content/res/Configuration;->keyboardHidden:I

    :cond_b
    iget v4, v2, Landroid/content/res/Configuration;->navigation:I

    iget v6, v5, Landroid/content/res/Configuration;->navigation:I

    if-eq v4, v6, :cond_c

    iput v6, v3, Landroid/content/res/Configuration;->navigation:I

    :cond_c
    iget v4, v2, Landroid/content/res/Configuration;->navigationHidden:I

    iget v6, v5, Landroid/content/res/Configuration;->navigationHidden:I

    if-eq v4, v6, :cond_d

    iput v6, v3, Landroid/content/res/Configuration;->navigationHidden:I

    :cond_d
    iget v4, v2, Landroid/content/res/Configuration;->orientation:I

    iget v6, v5, Landroid/content/res/Configuration;->orientation:I

    if-eq v4, v6, :cond_e

    iput v6, v3, Landroid/content/res/Configuration;->orientation:I

    :cond_e
    iget v4, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v4, v4, 0xf

    iget v6, v5, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v6, v6, 0xf

    if-eq v4, v6, :cond_f

    iget v4, v3, Landroid/content/res/Configuration;->screenLayout:I

    or-int/2addr v4, v6

    iput v4, v3, Landroid/content/res/Configuration;->screenLayout:I

    :cond_f
    iget v4, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit16 v4, v4, 0xc0

    iget v6, v5, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit16 v6, v6, 0xc0

    if-eq v4, v6, :cond_10

    iget v4, v3, Landroid/content/res/Configuration;->screenLayout:I

    or-int/2addr v4, v6

    iput v4, v3, Landroid/content/res/Configuration;->screenLayout:I

    :cond_10
    iget v4, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v4, v4, 0x30

    iget v6, v5, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v6, v6, 0x30

    if-eq v4, v6, :cond_11

    iget v4, v3, Landroid/content/res/Configuration;->screenLayout:I

    or-int/2addr v4, v6

    iput v4, v3, Landroid/content/res/Configuration;->screenLayout:I

    :cond_11
    iget v4, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit16 v4, v4, 0x300

    iget v6, v5, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit16 v6, v6, 0x300

    if-eq v4, v6, :cond_12

    iget v4, v3, Landroid/content/res/Configuration;->screenLayout:I

    or-int/2addr v4, v6

    iput v4, v3, Landroid/content/res/Configuration;->screenLayout:I

    .line 10
    :cond_12
    iget v4, v2, Landroid/content/res/Configuration;->colorMode:I

    and-int/lit8 v4, v4, 0x3

    iget v6, v5, Landroid/content/res/Configuration;->colorMode:I

    and-int/lit8 v6, v6, 0x3

    if-eq v4, v6, :cond_13

    iget v4, v3, Landroid/content/res/Configuration;->colorMode:I

    or-int/2addr v4, v6

    iput v4, v3, Landroid/content/res/Configuration;->colorMode:I

    :cond_13
    iget v4, v2, Landroid/content/res/Configuration;->colorMode:I

    and-int/lit8 v4, v4, 0xc

    iget v6, v5, Landroid/content/res/Configuration;->colorMode:I

    and-int/lit8 v6, v6, 0xc

    if-eq v4, v6, :cond_14

    iget v4, v3, Landroid/content/res/Configuration;->colorMode:I

    or-int/2addr v4, v6

    iput v4, v3, Landroid/content/res/Configuration;->colorMode:I

    .line 11
    :cond_14
    iget v4, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v4, v4, 0xf

    iget v6, v5, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v6, v6, 0xf

    if-eq v4, v6, :cond_15

    iget v4, v3, Landroid/content/res/Configuration;->uiMode:I

    or-int/2addr v4, v6

    iput v4, v3, Landroid/content/res/Configuration;->uiMode:I

    :cond_15
    iget v4, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v4, v4, 0x30

    iget v6, v5, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v6, v6, 0x30

    if-eq v4, v6, :cond_16

    iget v4, v3, Landroid/content/res/Configuration;->uiMode:I

    or-int/2addr v4, v6

    iput v4, v3, Landroid/content/res/Configuration;->uiMode:I

    :cond_16
    iget v4, v2, Landroid/content/res/Configuration;->screenWidthDp:I

    iget v6, v5, Landroid/content/res/Configuration;->screenWidthDp:I

    if-eq v4, v6, :cond_17

    iput v6, v3, Landroid/content/res/Configuration;->screenWidthDp:I

    :cond_17
    iget v4, v2, Landroid/content/res/Configuration;->screenHeightDp:I

    iget v6, v5, Landroid/content/res/Configuration;->screenHeightDp:I

    if-eq v4, v6, :cond_18

    iput v6, v3, Landroid/content/res/Configuration;->screenHeightDp:I

    :cond_18
    iget v4, v2, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    iget v6, v5, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    if-eq v4, v6, :cond_19

    iput v6, v3, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    .line 12
    :cond_19
    iget v2, v2, Landroid/content/res/Configuration;->densityDpi:I

    iget v4, v5, Landroid/content/res/Configuration;->densityDpi:I

    if-eq v2, v4, :cond_1a

    iput v4, v3, Landroid/content/res/Configuration;->densityDpi:I

    .line 13
    :cond_1a
    :goto_1
    invoke-virtual {p0, p1, v1, v3}, Lh/h;->G(Landroid/content/Context;ILandroid/content/res/Configuration;)Landroid/content/res/Configuration;

    move-result-object p0

    new-instance v1, Ll/c;

    const v2, 0x7f1101bc

    invoke-direct {v1, p1, v2}, Ll/c;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v1, p0}, Ll/c;->a(Landroid/content/res/Configuration;)V

    const/4 p0, 0x0

    :try_start_2
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz p1, :cond_1b

    goto :goto_2

    :cond_1b
    move v0, p0

    :goto_2
    move p0, v0

    :catch_2
    if-eqz p0, :cond_1c

    invoke-virtual {v1}, Ll/c;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    .line 14
    invoke-virtual {p0}, Landroid/content/res/Resources$Theme;->rebase()V

    :cond_1c
    return-object v1
.end method

.method public e(I)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lh/h;->K()V

    iget-object p0, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {p0, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public f()I
    .locals 0

    iget p0, p0, Lh/h;->O:I

    return p0
.end method

.method public g()Landroid/view/MenuInflater;
    .locals 2

    iget-object v0, p0, Lh/h;->l:Landroid/view/MenuInflater;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lh/h;->Q()V

    new-instance v0, Ll/g;

    iget-object v1, p0, Lh/h;->k:Lh/a;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lh/a;->e()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lh/h;->g:Landroid/content/Context;

    :goto_0
    invoke-direct {v0, v1}, Ll/g;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lh/h;->l:Landroid/view/MenuInflater;

    :cond_1
    iget-object p0, p0, Lh/h;->l:Landroid/view/MenuInflater;

    return-object p0
.end method

.method public h()Lh/a;
    .locals 0

    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object p0, p0, Lh/h;->k:Lh/a;

    return-object p0
.end method

.method public i()V
    .locals 2

    iget-object v0, p0, Lh/h;->g:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/LayoutInflater;->getFactory()Landroid/view/LayoutInflater$Factory;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1
    invoke-virtual {v0, p0}, Landroid/view/LayoutInflater;->setFactory2(Landroid/view/LayoutInflater$Factory2;)V

    goto :goto_0

    .line 2
    :cond_0
    invoke-virtual {v0}, Landroid/view/LayoutInflater;->getFactory2()Landroid/view/LayoutInflater$Factory2;

    move-result-object p0

    instance-of p0, p0, Lh/h;

    if-nez p0, :cond_1

    const-string p0, "AppCompatDelegate"

    const-string v0, "The Activity\'s LayoutInflater already has a Factory installed so we can not install AppCompat\'s"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public j()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object v0, p0, Lh/h;->k:Lh/a;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lh/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lh/h;->R(I)V

    return-void
.end method

.method public k(Landroid/content/res/Configuration;)V
    .locals 3

    iget-boolean v0, p0, Lh/h;->B:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lh/h;->v:Z

    if-eqz v0, :cond_0

    .line 1
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object v0, p0, Lh/h;->k:Lh/a;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p1}, Lh/a;->g(Landroid/content/res/Configuration;)V

    :cond_0
    invoke-static {}, Landroidx/appcompat/widget/k;->a()Landroidx/appcompat/widget/k;

    move-result-object p1

    iget-object v0, p0, Lh/h;->g:Landroid/content/Context;

    .line 3
    monitor-enter p1

    :try_start_0
    iget-object v1, p1, Landroidx/appcompat/widget/k;->a:Landroidx/appcompat/widget/r0;

    .line 4
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, v1, Landroidx/appcompat/widget/r0;->d:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr/e;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lr/e;->a()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 5
    monitor-exit p1

    .line 6
    new-instance p1, Landroid/content/res/Configuration;

    iget-object v0, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lh/h;->N:Landroid/content/res/Configuration;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lh/h;->B(Z)Z

    return-void

    :catchall_0
    move-exception p0

    .line 7
    :try_start_3
    monitor-exit v1

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    monitor-exit p1

    throw p0
.end method

.method public l(Landroid/os/Bundle;)V
    .locals 3

    const/4 p1, 0x1

    iput-boolean p1, p0, Lh/h;->K:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lh/h;->B(Z)Z

    invoke-virtual {p0}, Lh/h;->L()V

    iget-object v0, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    :try_start_0
    check-cast v0, Landroid/app/Activity;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1
    :try_start_1
    invoke-virtual {v0}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-static {v0, v2}, Lb0/d;->c(Landroid/content/Context;Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :goto_0
    if-eqz v1, :cond_1

    .line 2
    iget-object v0, p0, Lh/h;->k:Lh/a;

    if-nez v0, :cond_0

    .line 3
    iput-boolean p1, p0, Lh/h;->X:Z

    goto :goto_1

    :cond_0
    invoke-virtual {v0, p1}, Lh/a;->l(Z)V

    .line 4
    :cond_1
    :goto_1
    sget-object v0, Lh/g;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lh/g;->s(Lh/g;)V

    sget-object v1, Lh/g;->d:Lr/c;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Lr/c;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    .line 5
    :cond_2
    :goto_2
    new-instance v0, Landroid/content/res/Configuration;

    iget-object v1, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lh/h;->N:Landroid/content/res/Configuration;

    iput-boolean p1, p0, Lh/h;->L:Z

    return-void
.end method

.method public m()V
    .locals 3

    iget-object v0, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 1
    sget-object v0, Lh/g;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lh/g;->s(Lh/g;)V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 2
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lh/h;->U:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lh/h;->W:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lh/h;->M:Z

    iget v0, p0, Lh/h;->O:I

    const/16 v1, -0x64

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_2

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lh/h;->b0:Lr/h;

    iget-object v1, p0, Lh/h;->f:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lh/h;->O:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lr/h;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    sget-object v0, Lh/h;->b0:Lr/h;

    iget-object v1, p0, Lh/h;->f:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lr/h;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    iget-object v0, p0, Lh/h;->k:Lh/a;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lh/a;->h()V

    .line 3
    :cond_3
    iget-object v0, p0, Lh/h;->S:Lh/h$g;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lh/h$g;->a()V

    :cond_4
    iget-object p0, p0, Lh/h;->T:Lh/h$g;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lh/h$g;->a()V

    :cond_5
    return-void
.end method

.method public n(Landroid/os/Bundle;)V
    .locals 0

    invoke-virtual {p0}, Lh/h;->K()V

    return-void
.end method

.method public o()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object p0, p0, Lh/h;->k:Lh/a;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Lh/a;->n(Z)V

    :cond_0
    return-void
.end method

.method public final onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 6

    .line 1
    iget-object p1, p0, Lh/h;->a0:Lh/o;

    const/4 v0, 0x0

    if-nez p1, :cond_1

    iget-object p1, p0, Lh/h;->g:Landroid/content/Context;

    sget-object v1, Lg/c;->j:[I

    invoke-virtual {p1, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 v1, 0x74

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    new-instance p1, Lh/o;

    invoke-direct {p1}, Lh/o;-><init>()V

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object v1, p0, Lh/h;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh/o;

    iput-object v1, p0, Lh/h;->a0:Lh/o;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to instantiate custom view inflater "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Falling back to default."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "AppCompatDelegate"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance p1, Lh/o;

    invoke-direct {p1}, Lh/o;-><init>()V

    :goto_0
    iput-object p1, p0, Lh/h;->a0:Lh/o;

    :cond_1
    :goto_1
    iget-object p0, p0, Lh/h;->a0:Lh/o;

    sget p1, Landroidx/appcompat/widget/e1;->a:I

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x4

    .line 2
    sget-object v1, Lg/c;->z:[I

    invoke-virtual {p3, p4, v1, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-eqz v2, :cond_2

    const-string v3, "AppCompatViewInflater"

    const-string v4, "app:theme is now deprecated. Please move to using android:theme instead."

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v2, :cond_4

    instance-of v1, p3, Ll/c;

    if-eqz v1, :cond_3

    move-object v1, p3

    check-cast v1, Ll/c;

    .line 3
    iget v1, v1, Ll/c;->a:I

    if-eq v1, v2, :cond_4

    .line 4
    :cond_3
    new-instance v1, Ll/c;

    invoke-direct {v1, p3, v2}, Ll/c;-><init>(Landroid/content/Context;I)V

    goto :goto_2

    :cond_4
    move-object v1, p3

    .line 5
    :goto_2
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x1

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_3

    :sswitch_0
    const-string p1, "Button"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_3

    :cond_5
    const/16 p1, 0xd

    goto/16 :goto_4

    :sswitch_1
    const-string p1, "EditText"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_3

    :cond_6
    const/16 p1, 0xc

    goto/16 :goto_4

    :sswitch_2
    const-string p1, "CheckBox"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_3

    :cond_7
    const/16 p1, 0xb

    goto/16 :goto_4

    :sswitch_3
    const-string p1, "AutoCompleteTextView"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto/16 :goto_3

    :cond_8
    const/16 p1, 0xa

    goto/16 :goto_4

    :sswitch_4
    const-string p1, "ImageView"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto/16 :goto_3

    :cond_9
    const/16 p1, 0x9

    goto/16 :goto_4

    :sswitch_5
    const-string p1, "ToggleButton"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto/16 :goto_3

    :cond_a
    const/16 p1, 0x8

    goto/16 :goto_4

    :sswitch_6
    const-string p1, "RadioButton"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_3

    :cond_b
    const/4 p1, 0x7

    goto :goto_4

    :sswitch_7
    const-string p1, "Spinner"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_3

    :cond_c
    const/4 p1, 0x6

    goto :goto_4

    :sswitch_8
    const-string p1, "SeekBar"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_3

    :cond_d
    const/4 p1, 0x5

    goto :goto_4

    :sswitch_9
    const-string v2, "ImageButton"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_3

    :sswitch_a
    const-string p1, "TextView"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_3

    :cond_e
    const/4 p1, 0x3

    goto :goto_4

    :sswitch_b
    const-string p1, "MultiAutoCompleteTextView"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_3

    :cond_f
    const/4 p1, 0x2

    goto :goto_4

    :sswitch_c
    const-string p1, "CheckedTextView"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_3

    :cond_10
    move p1, v4

    goto :goto_4

    :sswitch_d
    const-string p1, "RatingBar"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_3

    :cond_11
    move p1, v0

    goto :goto_4

    :goto_3
    move p1, v3

    :cond_12
    :goto_4
    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    move-object p1, v2

    goto :goto_6

    :pswitch_0
    invoke-virtual {p0, v1, p4}, Lh/o;->b(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/f;

    move-result-object p1

    goto :goto_5

    .line 6
    :pswitch_1
    new-instance p1, Landroidx/appcompat/widget/l;

    invoke-direct {p1, v1, p4}, Landroidx/appcompat/widget/l;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_6

    .line 7
    :pswitch_2
    invoke-virtual {p0, v1, p4}, Lh/o;->c(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/g;

    move-result-object p1

    goto :goto_5

    :pswitch_3
    invoke-virtual {p0, v1, p4}, Lh/o;->a(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/d;

    move-result-object p1

    goto :goto_5

    .line 8
    :pswitch_4
    new-instance p1, Landroidx/appcompat/widget/q;

    .line 9
    invoke-direct {p1, v1, p4, v0}, Landroidx/appcompat/widget/q;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    goto :goto_6

    .line 10
    :pswitch_5
    new-instance p1, Landroidx/appcompat/widget/f0;

    invoke-direct {p1, v1, p4}, Landroidx/appcompat/widget/f0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_6

    .line 11
    :pswitch_6
    invoke-virtual {p0, v1, p4}, Lh/o;->d(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/u;

    move-result-object p1

    goto :goto_5

    .line 12
    :pswitch_7
    new-instance p1, Landroidx/appcompat/widget/a0;

    const v5, 0x7f040342

    .line 13
    invoke-direct {p1, v1, p4, v5}, Landroidx/appcompat/widget/a0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    goto :goto_6

    .line 14
    :pswitch_8
    new-instance p1, Landroidx/appcompat/widget/x;

    invoke-direct {p1, v1, p4}, Landroidx/appcompat/widget/x;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_6

    .line 15
    :pswitch_9
    new-instance p1, Landroidx/appcompat/widget/o;

    invoke-direct {p1, v1, p4}, Landroidx/appcompat/widget/o;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_6

    .line 16
    :pswitch_a
    invoke-virtual {p0, v1, p4}, Lh/o;->e(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/d0;

    move-result-object p1

    :goto_5
    invoke-virtual {p0, p1, p2}, Lh/o;->g(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_6

    .line 17
    :pswitch_b
    new-instance p1, Landroidx/appcompat/widget/r;

    invoke-direct {p1, v1, p4}, Landroidx/appcompat/widget/r;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_6

    .line 18
    :pswitch_c
    new-instance p1, Landroidx/appcompat/widget/h;

    invoke-direct {p1, v1, p4}, Landroidx/appcompat/widget/h;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_6

    .line 19
    :pswitch_d
    new-instance p1, Landroidx/appcompat/widget/v;

    invoke-direct {p1, v1, p4}, Landroidx/appcompat/widget/v;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    :goto_6
    if-nez p1, :cond_17

    if-eq p3, v1, :cond_17

    const-string p1, "view"

    .line 20
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    const-string p1, "class"

    invoke-interface {p4, v2, p1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_13
    :try_start_1
    iget-object p1, p0, Lh/o;->a:[Ljava/lang/Object;

    aput-object v1, p1, v0

    aput-object p4, p1, v4

    const/16 p1, 0x2e

    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-ne v3, p1, :cond_16

    move p1, v0

    :goto_7
    sget-object p3, Lh/o;->d:[Ljava/lang/String;

    array-length v3, p3

    if-ge p1, v3, :cond_15

    aget-object p3, p3, p1

    invoke-virtual {p0, v1, p2, p3}, Lh/o;->f(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p3, :cond_14

    iget-object p0, p0, Lh/o;->a:[Ljava/lang/Object;

    aput-object v2, p0, v0

    aput-object v2, p0, v4

    move-object v2, p3

    goto :goto_8

    :cond_14
    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    :cond_15
    iget-object p0, p0, Lh/o;->a:[Ljava/lang/Object;

    aput-object v2, p0, v0

    aput-object v2, p0, v4

    goto :goto_8

    :cond_16
    :try_start_2
    invoke-virtual {p0, v1, p2, v2}, Lh/o;->f(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    iget-object p0, p0, Lh/o;->a:[Ljava/lang/Object;

    aput-object v2, p0, v0

    aput-object v2, p0, v4

    move-object v2, p1

    goto :goto_8

    :catchall_1
    move-exception p1

    iget-object p0, p0, Lh/o;->a:[Ljava/lang/Object;

    aput-object v2, p0, v0

    aput-object v2, p0, v4

    throw p1

    :catch_0
    iget-object p0, p0, Lh/o;->a:[Ljava/lang/Object;

    aput-object v2, p0, v0

    aput-object v2, p0, v4

    :goto_8
    move-object p1, v2

    :cond_17
    if-eqz p1, :cond_1a

    .line 21
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    instance-of p2, p0, Landroid/content/ContextWrapper;

    if-eqz p2, :cond_1a

    sget-object p2, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 22
    invoke-static {p1}, Ll0/u$c;->a(Landroid/view/View;)Z

    move-result p2

    if-nez p2, :cond_18

    goto :goto_9

    .line 23
    :cond_18
    sget-object p2, Lh/o;->c:[I

    invoke-virtual {p0, p4, p2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_19

    new-instance p3, Lh/o$a;

    invoke-direct {p3, p1, p2}, Lh/o$a;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_19
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    :cond_1a
    :goto_9
    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x7404ceea -> :sswitch_d
        -0x56c015e7 -> :sswitch_c
        -0x503aa7ad -> :sswitch_b
        -0x37f7066e -> :sswitch_a
        -0x37e04bb3 -> :sswitch_9
        -0x274065a5 -> :sswitch_8
        -0x1440b607 -> :sswitch_7
        0x2e46a6ed -> :sswitch_6
        0x2fa453c6 -> :sswitch_5
        0x431b5280 -> :sswitch_4
        0x5445f9ba -> :sswitch_3
        0x5f7507c3 -> :sswitch_2
        0x63577677 -> :sswitch_1
        0x77471352 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Lh/h;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public p(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public q()V
    .locals 0

    invoke-virtual {p0}, Lh/h;->A()Z

    return-void
.end method

.method public r()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object p0, p0, Lh/h;->k:Lh/a;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Lh/a;->n(Z)V

    :cond_0
    return-void
.end method

.method public t(I)Z
    .locals 5

    const-string v0, "AppCompatDelegate"

    const/16 v1, 0x8

    const/16 v2, 0x6d

    const/16 v3, 0x6c

    if-ne p1, v1, :cond_0

    const-string p1, "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR id when requesting this feature."

    .line 1
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move p1, v3

    goto :goto_0

    :cond_0
    const/16 v1, 0x9

    if-ne p1, v1, :cond_1

    const-string p1, "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY id when requesting this feature."

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move p1, v2

    .line 2
    :cond_1
    :goto_0
    iget-boolean v0, p0, Lh/h;->F:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-ne p1, v3, :cond_2

    return v1

    :cond_2
    iget-boolean v0, p0, Lh/h;->B:Z

    const/4 v4, 0x1

    if-eqz v0, :cond_3

    if-ne p1, v4, :cond_3

    iput-boolean v1, p0, Lh/h;->B:Z

    :cond_3
    if-eq p1, v4, :cond_9

    const/4 v0, 0x2

    if-eq p1, v0, :cond_8

    const/4 v0, 0x5

    if-eq p1, v0, :cond_7

    const/16 v0, 0xa

    if-eq p1, v0, :cond_6

    if-eq p1, v3, :cond_5

    if-eq p1, v2, :cond_4

    iget-object p0, p0, Lh/h;->h:Landroid/view/Window;

    invoke-virtual {p0, p1}, Landroid/view/Window;->requestFeature(I)Z

    move-result p0

    return p0

    :cond_4
    invoke-virtual {p0}, Lh/h;->X()V

    iput-boolean v4, p0, Lh/h;->C:Z

    return v4

    :cond_5
    invoke-virtual {p0}, Lh/h;->X()V

    iput-boolean v4, p0, Lh/h;->B:Z

    return v4

    :cond_6
    invoke-virtual {p0}, Lh/h;->X()V

    iput-boolean v4, p0, Lh/h;->D:Z

    return v4

    :cond_7
    invoke-virtual {p0}, Lh/h;->X()V

    iput-boolean v4, p0, Lh/h;->A:Z

    return v4

    :cond_8
    invoke-virtual {p0}, Lh/h;->X()V

    iput-boolean v4, p0, Lh/h;->z:Z

    return v4

    :cond_9
    invoke-virtual {p0}, Lh/h;->X()V

    iput-boolean v4, p0, Lh/h;->F:Z

    return v4
.end method

.method public u(I)V
    .locals 2

    invoke-virtual {p0}, Lh/h;->K()V

    iget-object v0, p0, Lh/h;->w:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Lh/h;->g:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    iget-object p0, p0, Lh/h;->i:Lh/h$e;

    .line 1
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    .line 2
    invoke-interface {p0}, Landroid/view/Window$Callback;->onContentChanged()V

    return-void
.end method

.method public v(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p0}, Lh/h;->K()V

    iget-object v0, p0, Lh/h;->w:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p0, p0, Lh/h;->i:Lh/h$e;

    .line 1
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    .line 2
    invoke-interface {p0}, Landroid/view/Window$Callback;->onContentChanged()V

    return-void
.end method

.method public w(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    invoke-virtual {p0}, Lh/h;->K()V

    iget-object v0, p0, Lh/h;->w:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p0, Lh/h;->i:Lh/h$e;

    .line 1
    iget-object p0, p0, Ll/i;->d:Landroid/view/Window$Callback;

    .line 2
    invoke-interface {p0}, Landroid/view/Window$Callback;->onContentChanged()V

    return-void
.end method

.method public x(Landroidx/appcompat/widget/Toolbar;)V
    .locals 3

    iget-object v0, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v0, v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    .line 1
    :cond_0
    invoke-virtual {p0}, Lh/h;->Q()V

    iget-object v0, p0, Lh/h;->k:Lh/a;

    .line 2
    instance-of v1, v0, Lh/t;

    if-nez v1, :cond_4

    const/4 v1, 0x0

    iput-object v1, p0, Lh/h;->l:Landroid/view/MenuInflater;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lh/a;->h()V

    :cond_1
    iput-object v1, p0, Lh/h;->k:Lh/a;

    if-eqz p1, :cond_3

    new-instance v0, Lh/q;

    .line 3
    iget-object v1, p0, Lh/h;->f:Ljava/lang/Object;

    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_2

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lh/h;->m:Ljava/lang/CharSequence;

    .line 4
    :goto_0
    iget-object v2, p0, Lh/h;->i:Lh/h$e;

    invoke-direct {v0, p1, v1, v2}, Lh/q;-><init>(Landroidx/appcompat/widget/Toolbar;Ljava/lang/CharSequence;Landroid/view/Window$Callback;)V

    iput-object v0, p0, Lh/h;->k:Lh/a;

    iget-object p1, p0, Lh/h;->i:Lh/h$e;

    iget-object v0, v0, Lh/q;->c:Lh/h$b;

    .line 5
    iput-object v0, p1, Lh/h$e;->e:Lh/h$b;

    goto :goto_1

    .line 6
    :cond_3
    iget-object p1, p0, Lh/h;->i:Lh/h$e;

    .line 7
    iput-object v1, p1, Lh/h$e;->e:Lh/h$b;

    .line 8
    :goto_1
    invoke-virtual {p0}, Lh/h;->j()V

    return-void

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This Activity already has an action bar supplied by the window decor. Do not request Window.FEATURE_SUPPORT_ACTION_BAR and set windowActionBar to false in your theme to use a Toolbar instead."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public y(I)V
    .locals 0

    iput p1, p0, Lh/h;->P:I

    return-void
.end method

.method public final z(Ljava/lang/CharSequence;)V
    .locals 1

    iput-object p1, p0, Lh/h;->m:Ljava/lang/CharSequence;

    iget-object v0, p0, Lh/h;->n:Landroidx/appcompat/widget/g0;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Landroidx/appcompat/widget/g0;->setWindowTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1
    :cond_0
    iget-object v0, p0, Lh/h;->k:Lh/a;

    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {v0, p1}, Lh/a;->o(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lh/h;->x:Landroid/widget/TextView;

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_0
    return-void
.end method
