.class public final Lcom/rrs/dravion/ui/DravionSmooth;
.super Ljava/lang/Object;
.source "DravionSmooth.java"


# static fields
.field private static final DIAG_POOL:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static final ICONS:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static final ICON_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final MAIN:Landroid/os/Handler;

.field public static final PAGE_MS:J = 0xfaL

.field public static final PRESS_MS:J = 0x64L

.field public static final SHEET_MS:J = 0xfaL

.field public static final TAB_MS:J = 0xc8L

.field private static inAppPage:Landroid/view/View;

.field private static lastDiagSig:Ljava/lang/String;

.field private static lastThemeLog:Ljava/lang/String;

.field private static savedChipsVis:I

.field private static savedSearchVis:I

.field private static savedServiceVis:I

.field private static savedTitle:Ljava/lang/CharSequence;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 13
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0xc0

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->ICONS:Landroid/util/LruCache;

    .line 14
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->ICON_POOL:Ljava/util/concurrent/ExecutorService;

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->MAIN:Landroid/os/Handler;

    .line 16
    const/4 v0, -0x1

    sput v0, Lcom/rrs/dravion/ui/DravionSmooth;->savedSearchVis:I

    sput v0, Lcom/rrs/dravion/ui/DravionSmooth;->savedChipsVis:I

    sput v0, Lcom/rrs/dravion/ui/DravionSmooth;->savedServiceVis:I

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->DIAG_POOL:Ljava/util/ArrayList;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# Fix211: hosted in-app page instances are unattached Activities.
# Dialogs/toasts/intents must use the real host Activity (window +
# theme), never the unattached instance (WindowManager null crash,
# white plain unthemed buttons).
.method public static host211(Landroid/app/Activity;)Landroid/app/Activity;
    .locals 1
    if-eqz p0, :self
    instance-of v0, p0, Lcom/rrs/dravion/views/DiagnosticsActivity;
    if-eqz v0, :check_cat
    sget-object v0, Lcom/rrs/dravion/views/DiagnosticsActivity;->host209:Landroid/app/Activity;
    if-eqz v0, :self
    return-object v0
    :check_cat
    instance-of v0, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;
    if-eqz v0, :self
    sget-object v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->host209:Landroid/app/Activity;
    if-eqz v0, :self
    return-object v0
    :self
    return-object p0
.end method

.method public static cachedIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 46
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_c

    :cond_4
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->ICONS:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/Drawable;

    :goto_c
    return-object p0
.end method

.method public static closeInAppPage(Landroid/app/Activity;)Z
    .registers 4

    .line 73
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmooth;->isInAppPageOpen()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->inAppPage:Landroid/view/View;

    const/4 v1, 0x0

    sput-object v1, Lcom/rrs/dravion/ui/DravionSmooth;->inAppPage:Landroid/view/View;

    .line 74
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->restoreHeader(Landroid/app/Activity;)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 75
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3e3851ec    # 0.18f

    mul-float v1, v1, v2

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v1, 0xfa

    invoke-virtual {p0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 76
    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v1, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda2;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 77
    const/4 p0, 0x1

    return p0
.end method

.method public static closeInAppPageNow(Landroid/app/Activity;)V
    .registers 3

    .line 78
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->inAppPage:Landroid/view/View;

    if-eqz v0, :cond_19

    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->inAppPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_13

    sget-object v1, Lcom/rrs/dravion/ui/DravionSmooth;->inAppPage:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_13
    const/4 v0, 0x0

    sput-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->inAppPage:Landroid/view/View;

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->restoreHeader(Landroid/app/Activity;)V

    :cond_19
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 140
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static fadeThrough(Landroid/view/View;)V
    .registers 3

    .line 29
    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 30
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 48
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_12

    const/4 p0, 0x0

    goto :goto_16

    :cond_12
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_16
    return-object p0
.end method

.method public static handleResult(IILandroid/content/Intent;)Z
    .registers 11

    .line 137
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.rrs.dravion.views.DiagnosticsActivity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 138
    const-string v2, "handleResult209"

    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v0

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-class v5, Landroid/content/Intent;

    const/4 v7, 0x2

    aput-object v5, v4, v7

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p0, v2, v0

    aput-object p1, v2, v6

    aput-object p2, v2, v7

    const/4 p0, 0x0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 139
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_39
    .catchall {:try_start_1 .. :try_end_39} :catchall_3a

    return p0

    :catchall_3a
    move-exception p0

    return v0
.end method

.method public static interceptStart(Landroid/app/Activity;Landroid/content/Intent;)Z
    .registers 5

    .line 121
    const/4 v0, 0x0

    if-eqz p0, :cond_3e

    if-eqz p1, :cond_3e

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_c

    goto :goto_3e

    .line 122
    :cond_c
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_17

    return v0

    .line 123
    :cond_17
    const-string v2, "DiagnosticsActivity"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a

    const-string v0, "dr_page_mode"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->openDiagnostics(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 124
    :cond_2a
    const-string v2, "CategoryDetailActivity"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    const-string v0, "category"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->openCategory(Landroid/app/Activity;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 125
    :cond_3d
    return v0

    .line 121
    :cond_3e
    :goto_3e
    return v0
.end method

.method public static isInAppPageOpen()Z
    .registers 1

    .line 72
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->inAppPage:Landroid/view/View;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->inAppPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method static synthetic lambda$closeInAppPage$3(Landroid/view/View;)V
    .registers 2

    .line 76
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_b
    return-void
.end method

.method static synthetic lambda$loadIcon$1(Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    .line 45
    invoke-virtual {p1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_d
    return-void
.end method

.method static synthetic lambda$loadIcon$2(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 5

    .line 43
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 44
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-nez p0, :cond_14

    return-void

    :cond_14
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->ICONS:Landroid/util/LruCache;

    invoke-virtual {v0, p1, p0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1, p2, p0}, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_24

    goto :goto_25

    :catchall_24
    move-exception p0

    :goto_25
    return-void
.end method

.method static synthetic lambda$noAutoFocus$0(Landroid/widget/EditText;Landroid/view/View;)V
    .registers 4

    .line 37
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setFocusable(Z)V

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    .line 38
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 39
    if-eqz v0, :cond_1b

    invoke-virtual {v0, p0, p1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_1b
    return-void
.end method

.method static synthetic lambda$sheetDialog$4(Landroid/view/Window;Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 87
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public static loadIcon(Landroid/widget/ImageView;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    .line 40
    if-eqz p0, :cond_2e

    if-nez p1, :cond_5

    goto :goto_2e

    .line 41
    :cond_5
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->ICONS:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    if-eqz v0, :cond_16

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_16
    if-eqz p2, :cond_1b

    invoke-virtual {p0, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 42
    :cond_1b
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    .line 43
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->ICON_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2, p1, p0}, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 45
    return-void

    .line 40
    :cond_2e
    :goto_2e
    return-void
.end method

.method public static noAutoFocus(Landroid/widget/EditText;)V
    .registers 2

    .line 36
    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Landroid/widget/EditText;->clearFocus()V

    .line 37
    new-instance v0, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda4;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    return-void
.end method

.method public static openCategory(Landroid/app/Activity;Ljava/lang/Object;)Z
    .registers 9

    .line 131
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 132
    :cond_4
    :try_start_4
    const-string v1, "com.rrs.dravion.views.CategoryDetailActivity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 133
    const-string v2, "buildInApp209"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/app/Activity;

    aput-object v5, v4, v0

    const-class v5, Ljava/lang/Object;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p0, v2, v0

    aput-object p1, v2, v6

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 134
    const-string v2, "Category"
    :try_end_2b
    .catchall {:try_start_4 .. :try_end_2b} :catchall_49

    :try_start_2b
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "d"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_3d
    .catchall {:try_start_2b .. :try_end_3d} :catchall_3e

    goto :goto_3f

    :catchall_3e
    move-exception p1

    .line 135
    :goto_3f
    if-eqz v1, :cond_48

    :try_start_41
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionSmooth;->showInAppPage(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z

    move-result p0
    :try_end_45
    .catchall {:try_start_41 .. :try_end_45} :catchall_49

    if-eqz p0, :cond_48

    const/4 v0, 0x1

    :cond_48
    return v0

    :catchall_49
    move-exception p0

    return v0
.end method

.method public static openDiagnostics(Landroid/app/Activity;Ljava/lang/String;)Z
    .registers 9

    .line 127
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.rrs.dravion.views.DiagnosticsActivity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 128
    const-string v2, "buildInApp209"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/app/Activity;

    aput-object v5, v4, v0

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez p1, :cond_1e

    const-string v2, "diagnostics"

    goto :goto_1f

    :cond_1e
    move-object v2, p1

    :goto_1f
    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v0

    aput-object v2, v3, v6

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 129
    const-string v2, "backup"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    const-string p1, "Backup"

    goto :goto_44

    :cond_37
    const-string v2, "rules"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    const-string p1, "Rules"

    goto :goto_44

    :cond_42
    const-string p1, "Diagnostics"

    .line 130
    :goto_44
    if-eqz v1, :cond_4d

    invoke-static {p0, v1, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->showInAppPage(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z

    move-result p0
    :try_end_4a
    .catchall {:try_start_1 .. :try_end_4a} :catchall_4e

    if-eqz p0, :cond_4d

    const/4 v0, 0x1

    :cond_4d
    return v0

    :catchall_4e
    move-exception p0

    return v0
.end method

.method public static pageIn(Landroid/view/View;)V
    .registers 3

    .line 26
    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 27
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3e3851ec    # 0.18f

    mul-float v0, v0, v1

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 28
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xfa

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public static press(Landroid/view/View;Z)V
    .registers 4

    .line 31
    if-nez p0, :cond_3

    return-void

    :cond_3
    if-eqz p1, :cond_9

    const p1, 0x3f7851ec    # 0.97f

    goto :goto_b

    :cond_9
    const/high16 p1, 0x3f800000    # 1.0f

    .line 32
    :goto_b
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x64

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public static putIcon(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    .line 47
    if-eqz p0, :cond_9

    if-eqz p1, :cond_9

    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->ICONS:Landroid/util/LruCache;

    invoke-virtual {v0, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-void
.end method

.method public static renderDiag(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;)V
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 97
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz v0, :cond_21b

    if-eqz v1, :cond_21b

    if-nez v2, :cond_e

    goto/16 :goto_21b

    .line 98
    :cond_e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    const-string v6, ""

    const-string v7, "msg"

    const-string v8, "time"

    const/4 v9, 0x1

    if-eqz v5, :cond_30

    move-object v5, v6

    goto :goto_5b

    :cond_30
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v9

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10, v8}, Lcom/rrs/dravion/ui/DravionSmooth;->rf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v9

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10, v7}, Lcom/rrs/dravion/ui/DravionSmooth;->rf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_5b
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_6b

    goto :goto_73

    :cond_6b
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v8}, Lcom/rrs/dravion/ui/DravionSmooth;->rf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_73
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # Fix213: sig includes resolved text colour; theme/accent
    # change must rebind pooled rows, not early-return stale.
    const-string v4, "colorOnBackground"

    const/high16 v10, -0x1000000

    invoke-static {v0, v4, v10}, Lcom/rrs/dravion/ui/DravionUi;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "|c"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 99
    sget-object v4, Lcom/rrs/dravion/ui/DravionSmooth;->lastDiagSig:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/16 v6, 0x12c

    if-eqz v4, :cond_99

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v10

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-ne v4, v10, :cond_99

    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->DIAG_POOL:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void

    :cond_99
    sput-object v3, Lcom/rrs/dravion/ui/DravionSmooth;->lastDiagSig:Ljava/lang/String;

    .line 100
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 101
    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_a5
    if-ge v4, v3, :cond_215

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v9

    sub-int/2addr v10, v4

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 103
    sget-object v11, Lcom/rrs/dravion/ui/DravionSmooth;->DIAG_POOL:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v12, 0x4

    if-ge v6, v11, :cond_de

    sget-object v11, Lcom/rrs/dravion/ui/DravionSmooth;->DIAG_POOL:Ljava/util/ArrayList;

    add-int/lit8 v13, v6, 0x1

    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    .line 104
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/LinearLayout;

    .line 105
    invoke-virtual {v14, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/TextView;

    .line 106
    goto/16 :goto_172

    :cond_de
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0, v12}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v13

    const/4 v14, 0x6

    invoke-static {v0, v14}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v0, v12}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v0, v14}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v11, v13, v15, v9, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 107
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v13, 0x11

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v13, -0x1

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v13, 0x41500000    # 13.0f

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 108
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x24

    invoke-static {v0, v15}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v15}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-direct {v14, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v12, 0xa

    invoke-static {v0, v12}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v14, v5, v5, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 110
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v14, v5, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 112
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v13, 0x41500000    # 13.0f

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v13, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v13, 0x1

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 113
    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v13, v6

    move-object v6, v11

    move-object v11, v9

    .line 114
    :goto_172
    const-string v9, "level"

    invoke-static {v10, v9}, Lcom/rrs/dravion/ui/DravionSmooth;->ri(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v9

    const/4 v12, 0x4

    new-array v12, v12, [Ljava/lang/String;

    const-string v17, "D"

    aput-object v17, v12, v5

    const-string v17, "I"

    const/16 v16, 0x1

    aput-object v17, v12, v16

    const/16 v17, 0x2

    const-string v18, "W"

    aput-object v18, v12, v17

    const-string v17, "E"

    const/4 v5, 0x3

    aput-object v17, v12, v5

    const v5, -0x3fc6d5

    const v2, -0xc4915b

    move/from16 v19, v3

    const v3, -0xa473c2

    move/from16 v20, v13

    const v13, -0x4886e1

    filled-new-array {v2, v3, v13, v5}, [I

    move-result-object v2

    .line 115
    const/4 v3, 0x3

    invoke-static {v3, v9}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v5, 0x0

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget-object v9, v12, v3

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/16 v12, 0x8

    invoke-static {v0, v12}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    aget v2, v2, v3

    invoke-virtual {v9, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 117
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tag"

    invoke-static {v10, v3}, Lcom/rrs/dravion/ui/DravionSmooth;->rf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v10, v8}, Lcom/rrs/dravion/ui/DravionSmooth;->rf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v10, v7}, Lcom/rrs/dravion/ui/DravionSmooth;->rf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    # Fix213: pooled rows never set head/msg colour; host theme
    # textColorPrimary resolved near-white on light card (invisible
    # log text). Set themed colours on every bind (pool + theme).
    const-string v2, "drMuted"

    const v3, -0x888888

    invoke-static {v0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v15, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v2, "colorOnBackground"

    const/high16 v3, -0x1000000

    invoke-static {v0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_207

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 119
    :cond_207
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 101
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, p2

    move/from16 v3, v19

    move/from16 v6, v20

    const/4 v9, 0x1

    goto/16 :goto_a5

    .line 120
    :cond_215
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->DIAG_POOL:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void

    .line 97
    :cond_21b
    :goto_21b
    return-void
.end method

.method public static request120(Landroid/app/Activity;)V
    .registers 8

    .line 18
    if-nez p0, :cond_3

    return-void

    .line 19
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-nez v0, :cond_a

    return-void

    .line 20
    :cond_a
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v1, :cond_31

    aget-object v4, v0, v3

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    const/high16 v6, 0x42ee0000    # 119.0f

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_2e

    if-eqz v2, :cond_2d

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_2e

    :cond_2d
    move-object v2, v4

    :cond_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 21
    :cond_31
    if-nez v2, :cond_34

    return-void

    :cond_34
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_3b

    return-void

    .line 22
    :cond_3b
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getModeId()I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_58

    .line 23
    :try_start_45
    const-class v1, Landroid/view/WindowManager$LayoutParams;

    const-string v2, "preferredRefreshRate"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/high16 v2, 0x42f00000    # 120.0f

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V
    :try_end_52
    .catchall {:try_start_45 .. :try_end_52} :catchall_53

    goto :goto_54

    :catchall_53
    move-exception v1

    .line 24
    :goto_54
    :try_start_54
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_59

    .line 25
    :catchall_58
    move-exception p0

    :goto_59
    return-void
.end method

.method private static restoreHeader(Landroid/app/Activity;)V
    .registers 3

    .line 79
    if-nez p0, :cond_3

    return-void

    :cond_3
    const-string v0, "dr_page_title"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmooth;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 80
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_18

    sget-object v1, Lcom/rrs/dravion/ui/DravionSmooth;->savedTitle:Ljava/lang/CharSequence;

    if-eqz v1, :cond_18

    check-cast v0, Landroid/widget/TextView;

    sget-object v1, Lcom/rrs/dravion/ui/DravionSmooth;->savedTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    :cond_18
    const-string v0, "dr_search_row"

    sget v1, Lcom/rrs/dravion/ui/DravionSmooth;->savedSearchVis:I

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionSmooth;->restoreVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "dr_chips_scroll"

    sget v1, Lcom/rrs/dravion/ui/DravionSmooth;->savedChipsVis:I

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionSmooth;->restoreVis(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v0, "dr_service_button"

    sget v1, Lcom/rrs/dravion/ui/DravionSmooth;->savedServiceVis:I

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionSmooth;->restoreVis(Landroid/app/Activity;Ljava/lang/String;I)V

    return-void
.end method

.method private static restoreVis(Landroid/app/Activity;Ljava/lang/String;I)V
    .registers 3

    .line 71
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_b

    if-ltz p2, :cond_b

    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_b
    return-void
.end method

.method private static rf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 93
    const-string v0, ""

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_11

    goto :goto_15

    :cond_11
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_15
    .catchall {:try_start_2 .. :try_end_15} :catchall_16

    :goto_15
    return-object v0

    :catchall_16
    move-exception p0

    return-object v0
.end method

.method private static ri(Ljava/lang/Object;Ljava/lang/String;)I
    .registers 3

    .line 94
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return p0

    :catchall_d
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method public static sheetDialog(Landroid/app/Dialog;)V
    .registers 4

    .line 84
    if-eqz p0, :cond_3e

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_3e

    .line 85
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    .line 86
    new-array v0, v0, [F

    fill-array-data v0, :array_40

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 87
    new-instance v1, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda0;-><init>(Landroid/view/Window;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 88
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3d

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->sheetIn(Landroid/view/View;)V
    :try_end_3b
    .catchall {:try_start_9 .. :try_end_3b} :catchall_3c

    goto :goto_3d

    .line 89
    :catchall_3c
    move-exception p0

    :cond_3d
    :goto_3d
    return-void

    .line 84
    :cond_3e
    :goto_3e
    return-void

    nop

    :array_40
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
    .end array-data
.end method

.method public static sheetIn(Landroid/view/View;)V
    .registers 4

    .line 33
    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 34
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float v1, v1, v2

    const/high16 v2, 0x42800000    # 64.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 35
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xfa

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public static declared-synchronized shouldLogTheme(Ljava/lang/String;)Z
    .registers 3

    const-class v0, Lcom/rrs/dravion/ui/DravionSmooth;

    monitor-enter v0

    .line 83
    if-eqz p0, :cond_10

    :try_start_5
    sget-object v1, Lcom/rrs/dravion/ui/DravionSmooth;->lastThemeLog:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_15

    if-eqz v1, :cond_10

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :cond_10
    :try_start_10
    sput-object p0, Lcom/rrs/dravion/ui/DravionSmooth;->lastThemeLog:Ljava/lang/String;
    :try_end_12
    .catchall {:try_start_10 .. :try_end_12} :catchall_15

    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 83
    :catchall_15
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static pad220(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;III)V
    .registers 13
    if-eqz p1, :pad220_done
    if-eqz p2, :pad220_done
    # Fix223: collapse fixed-height phir se lag jaye to wrap karo;
    # bottom agle layout me sahi hoga, isliye ek baar re-post.
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-eqz v0, :fix223_pad_measure
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v2, -0x2
    if-eq v1, v2, :fix223_pad_measure
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {p2}, Landroid/view/View;->requestLayout()V
    new-instance v0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;
    move v5, p4
    move v4, p3
    move-object v3, p2
    move-object v2, p1
    move-object v1, p0
    move v6, p5
    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;-><init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;III)V
    invoke-virtual {p2, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :fix223_pad_measure
    invoke-virtual {p2}, Landroid/view/View;->getBottom()I
    move-result v1
    const/16 v0, 0x8
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I
    move-result v0
    add-int/2addr v1, v0
    add-int/2addr v1, p3
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I
    move-result v0
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I
    move-result v2
    add-int p3, p4, p5
    invoke-virtual {p1, v0, v1, v2, p3}, Landroid/view/View;->setPadding(IIII)V
    :pad220_done
    return-void
.end method

.method public static showInAppPage(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z
    .registers 16
    # Fix220 seamless: container full-bleed opaque (peeche Settings/
    # AppList duplicate nahi dikhega), content padding header ke
    # neeche + dock ke upar, header shrink ke baad post-adjust.
    # v9=content v10=header v11=origPadTop v12=origPadBottom v8=dockZone

    .line 50
    const/4 v0, 0x0

    if-eqz p0, :cond_d7

    if-nez p1, :cond_7

    goto/16 :goto_d7

    .line 51
    :cond_7
    :try_start_7
    const-string v1, "dr_main_root"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSmooth;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    const-string v2, "dr_header"

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSmooth;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    const-string v3, "dr_dock"

    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionSmooth;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 52
    instance-of v4, v1, Landroid/view/ViewGroup;

    if-nez v4, :cond_1e

    return v0

    :cond_1e
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->closeInAppPageNow(Landroid/app/Activity;)V

    .line 53
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const-string v5, "dr_inapp_page209"

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V
    :try_end_2b
    .catchall {:try_start_7 .. :try_end_2b} :catchall_d5

    .line 54
    :try_start_2b
    const-string v5, "drWindow"

    const v6, -0x90712

    invoke-static {p0, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5
    :try_end_34
    .catchall {:try_start_2b .. :try_end_34} :catchall_35

    goto :goto_37

    :catchall_35
    move-exception v5

    const/4 v5, 0x0

    .line 55
    :goto_37
    if-nez v5, :fix220_bg_ready
    const v5, -0x90712
    :fix220_bg_ready
    :try_start_39
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 56
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, p1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    move-object v9, p1
    move-object v10, v2
    invoke-virtual {v9}, Landroid/view/View;->getPaddingTop()I
    move-result v11
    invoke-virtual {v9}, Landroid/view/View;->getPaddingBottom()I
    move-result v12

    .line 57
    const/16 p1, 0x8

    if-eqz v2, :cond_53

    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v5

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v7

    add-int/2addr v5, v7

    goto :goto_59

    :cond_53
    const/16 v5, 0x96

    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 58
    :goto_59
    const/16 v7, 0x60

    if-eqz v3, :cond_74

    invoke-static {p0, v7}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v8

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v8, v3

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v3

    add-int/2addr v8, v3

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_78

    :cond_74
    invoke-static {p0, v7}, Lcom/rrs/dravion/ui/DravionSmooth;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 59
    :goto_78
    # Fix220: v5=top inset (header bottom+8), v3=dock zone.
    # Content padding me daalo, container full-bleed rakho.
    move v8, v3
    invoke-virtual {v9}, Landroid/view/View;->getPaddingLeft()I
    move-result v7
    add-int/2addr v5, v11
    invoke-virtual {v9}, Landroid/view/View;->getPaddingRight()I
    move-result v3
    add-int v2, v12, v8
    invoke-virtual {v9, v7, v5, v3, v2}, Landroid/view/View;->setPadding(IIII)V
    new-instance v7, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    .line 62
    iput v0, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v0, v7, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 63
    move-object v3, v1

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    .line 64
    if-eqz v10, :cond_96

    move-object v3, v1

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v10}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    .line 65
    :cond_96
    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v4, v3, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    sput-object v4, Lcom/rrs/dravion/ui/DravionSmooth;->inAppPage:Landroid/view/View;

    .line 66
    const-string v1, "dr_page_title"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSmooth;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_b5

    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    sput-object v2, Lcom/rrs/dravion/ui/DravionSmooth;->savedTitle:Ljava/lang/CharSequence;

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    :cond_b5
    const-string p2, "dr_search_row"

    invoke-static {p0, p2, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->vis(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result p2

    sput p2, Lcom/rrs/dravion/ui/DravionSmooth;->savedSearchVis:I

    const-string p2, "dr_chips_scroll"

    invoke-static {p0, p2, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->vis(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result p2

    sput p2, Lcom/rrs/dravion/ui/DravionSmooth;->savedChipsVis:I

    const-string p2, "dr_service_button"

    invoke-static {p0, p2, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->vis(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result p1

    sput p1, Lcom/rrs/dravion/ui/DravionSmooth;->savedServiceVis:I
    # Fix223: header collapse ne fixed height chhodi hoti hai; search/
    # chips/service GONE ke baad bhi wahi tall empty pill dikhta tha.
    # Height wrap karo taaki pill sirf title row jitna rahe.
    if-eqz v10, :fix223_header_wrap_done
    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    if-eqz p1, :fix223_header_wrap_done
    const/4 p2, -0x2
    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-virtual {v10, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v10}, Landroid/view/View;->requestLayout()V
    :fix223_header_wrap_done

    .line 68
    # Fix220: search/chips/service hide ke baad header shrink hota
    # hai; layout ke baad content top padding sahi karo, warna
    # bada khaali gap + peeche duplicate dikhta tha.
    move-object v3, v9
    move-object v9, v4
    new-instance v1, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;
    move-object v2, p0
    move-object v4, v10
    move v5, v11
    move v6, v12
    move v7, v8
    invoke-direct/range {v1 .. v7}, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;-><init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;III)V
    if-eqz v10, :fix220_post_container
    invoke-virtual {v10, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    move-result v0
    goto :fix220_post_done
    :fix220_post_container
    invoke-virtual {v9, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    move-result v0
    :fix220_post_done
    invoke-static {v9}, Lcom/rrs/dravion/ui/DravionSmooth;->pageIn(Landroid/view/View;)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->request120(Landroid/app/Activity;)V
    :try_end_d3
    .catchall {:try_start_39 .. :try_end_d3} :catchall_d5

    const/4 p0, 0x1

    return p0

    .line 69
    :catchall_d5
    move-exception p0

    return v0

    .line 50
    :cond_d7
    :goto_d7
    return v0
.end method

.method public static stashDiag(Landroid/widget/LinearLayout;)V
    .registers 5

    .line 91
    if-nez p0, :cond_3

    return-void

    :cond_3
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmooth;->DIAG_POOL:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 92
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_29

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_26

    move-object v2, v1

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_26

    sget-object v2, Lcom/rrs/dravion/ui/DravionSmooth;->DIAG_POOL:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_29
    return-void
.end method

.method private static vis(Landroid/app/Activity;Ljava/lang/String;I)I
    .registers 3

    .line 70
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p1

    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    return p1
.end method
