.class public final Lcom/rrs/dravion/views/TabActivity;
.super Lh/e;
.source ""


# static fields
.field public static final synthetic z:I


# instance fields
.field public r:Ls/e;

.field public s:Landroid/widget/SearchView;

.field public t:Landroid/view/MenuItem;

.field public u:Z

.field public v:Z

.field public final w:Lq3/a;

.field public final x:Lq3/a;

.field public final y:Lcom/rrs/dravion/views/TabActivity$h;


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Lh/e;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rrs/dravion/views/TabActivity;->v:Z

    new-instance v0, Lcom/rrs/dravion/views/TabActivity$a;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/views/TabActivity$a;-><init>(Lcom/rrs/dravion/views/TabActivity;)V

    new-instance v1, Lz0/p;

    const-class v2, Li3/a;

    invoke-static {v2}, La4/k;->a(Ljava/lang/Class;)Le4/b;

    move-result-object v2

    new-instance v3, Lcom/rrs/dravion/views/TabActivity$e;

    invoke-direct {v3, p0}, Lcom/rrs/dravion/views/TabActivity$e;-><init>(Landroidx/activity/ComponentActivity;)V

    invoke-direct {v1, v2, v3, v0}, Lz0/p;-><init>(Le4/b;Lz3/a;Lz3/a;)V

    iput-object v1, p0, Lcom/rrs/dravion/views/TabActivity;->w:Lq3/a;

    new-instance v0, Lcom/rrs/dravion/views/TabActivity$f;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/views/TabActivity$f;-><init>(Landroidx/activity/ComponentActivity;)V

    new-instance v1, Lz0/p;

    const-class v2, Li3/b;

    invoke-static {v2}, La4/k;->a(Ljava/lang/Class;)Le4/b;

    move-result-object v2

    new-instance v3, Lcom/rrs/dravion/views/TabActivity$g;

    invoke-direct {v3, p0}, Lcom/rrs/dravion/views/TabActivity$g;-><init>(Landroidx/activity/ComponentActivity;)V

    invoke-direct {v1, v2, v3, v0}, Lz0/p;-><init>(Le4/b;Lz3/a;Lz3/a;)V

    iput-object v1, p0, Lcom/rrs/dravion/views/TabActivity;->x:Lq3/a;

    new-instance v0, Lcom/rrs/dravion/views/TabActivity$h;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/views/TabActivity$h;-><init>(Lcom/rrs/dravion/views/TabActivity;)V

    iput-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->y:Lcom/rrs/dravion/views/TabActivity$h;

    return-void
.end method

.method public static final v(Lcom/rrs/dravion/views/TabActivity;)V
    .locals 0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    return-void
.end method



.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionUi;->wrapContext(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p1
    invoke-super {p0, p1}, Lh/e;->attachBaseContext(Landroid/content/Context;)V
    return-void
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 1
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->interceptStart(Landroid/app/Activity;Landroid/content/Intent;)Z
    move-result v0
    if-eqz v0, :smooth_start_normal
    return-void
    :smooth_start_normal
    invoke-super {p0, p1}, Lh/e;->startActivity(Landroid/content/Intent;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyForwardTransition(Landroid/app/Activity;)V
    return-void
.end method

.method public finish()V
    .locals 0
    invoke-super {p0}, Lh/e;->finish()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBackTransition(Landroid/app/Activity;)V
    return-void
.end method

.method public onBackPressed()V
    .locals 1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->closeInAppPage(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :smooth_back_done
    return-void
    :smooth_back_done
    invoke-static {}, Lcom/rrs/dravion/ui/DravionMainUi;->handleBack()Z
    move-result v0
    if-eqz v0, :default_back
    return-void

    :default_back
    invoke-super {p0}, Lh/e;->onBackPressed()V
    return-void
.end method

.method public onDestroy()V
    .locals 0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->detach(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAppList;->detachAll(Landroid/app/Activity;)V
    invoke-super {p0}, Lh/e;->onDestroy()V
    return-void
.end method

# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    const-string v0, "event"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lx/d;->b(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/widget/SearchView;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v0}, Landroid/widget/SearchView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/widget/SearchView;->clearFocus()V

    :cond_2
    :goto_1
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 12

    move-object v11, p1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBeforeCreate(Landroid/app/Activity;)V

    invoke-super {p0, p1}, Lw0/i;->onCreate(Landroid/os/Bundle;)V

    # Fix227: pending crash (handler launch was blocked) opens
    # Diagnostics with Backup options; do not build the possibly
    # crashing Tab underneath it.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionCrash227;->consumePending227(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :crash227_no_pending

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->finish()V

    return-void

    :crash227_no_pending
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyAfterCreate(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->request120(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c001e

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1
    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0901c2

    .line 2
    invoke-static {p1, v0}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/tabs/TabLayout;

    if-eqz v3, :cond_14

    const v0, 0x7f0901e9

    invoke-static {p1, v0}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/widget/Toolbar;

    if-eqz v4, :cond_14

    const v0, 0x7f0901fe

    invoke-static {p1, v0}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroidx/viewpager/widget/ViewPager;

    if-eqz v5, :cond_14

    new-instance v0, Ls/e;

    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-direct {v0, p1, v3, v4, v5}, Ls/e;-><init>(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/tabs/TabLayout;Landroidx/appcompat/widget/Toolbar;Landroidx/viewpager/widget/ViewPager;)V

    .line 3
    iput-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->r:Ls/e;

    .line 4
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->y()Ls/e;

    move-result-object p1

    .line 5
    iget-object p1, p1, Ls/e;->a:Ljava/lang/Object;

    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    .line 6
    invoke-virtual {p0, p1}, Lh/e;->setContentView(Landroid/view/View;)V

    .line 7
    sget-object p1, Lh3/c;->b:Lh3/c;

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 8
    iget-object p1, p1, Lh3/c;->a:Ljava/util/List;

    .line 9
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v0

    if-eqz p1, :cond_0

    .line 10
    sget-object p1, Lh3/c;->b:Lh3/c;

    goto :goto_0

    .line 11
    :cond_0
    new-instance p1, Lh3/c;

    invoke-direct {p1, p0, v1}, Lh3/c;-><init>(Landroid/app/Activity;Le2/f;)V

    .line 12
    sput-object p1, Lh3/c;->b:Lh3/c;

    .line 13
    :goto_0
    invoke-static {p1}, Lx/d;->b(Ljava/lang/Object;)V

    .line 14
    invoke-virtual {p1}, Lh3/c;->b()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-gt p1, v0, :cond_e

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->y()Ls/e;

    move-result-object p1

    .line 15
    iget-object p1, p1, Ls/e;->a:Ljava/lang/Object;

    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const v3, 0x7f1000b2

    .line 16
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, -0x2

    sget-object v5, Lcom/google/android/material/snackbar/Snackbar;->s:[I

    move-object v5, v1

    .line 17
    :cond_1
    instance-of v6, p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    instance-of v6, p1, Landroid/widget/FrameLayout;

    if-eqz v6, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v5

    const v6, 0x1020002

    if-ne v5, v6, :cond_3

    :goto_1
    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_3

    :cond_3
    move-object v5, p1

    check-cast v5, Landroid/view/ViewGroup;

    :cond_4
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of v6, p1, Landroid/view/View;

    if-eqz v6, :cond_5

    check-cast p1, Landroid/view/View;

    goto :goto_2

    :cond_5
    move-object p1, v1

    :cond_6
    :goto_2
    if-nez p1, :cond_1

    move-object p1, v5

    :goto_3
    if-eqz p1, :cond_d

    .line 18
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    .line 19
    sget-object v7, Lcom/google/android/material/snackbar/Snackbar;->s:[I

    invoke-virtual {v5, v7}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v7

    const/4 v8, -0x1

    invoke-virtual {v7, v2, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v9

    invoke-virtual {v7, v0, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v10

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->recycle()V

    if-eq v9, v8, :cond_7

    if-eq v10, v8, :cond_7

    move v7, v0

    goto :goto_4

    :cond_7
    move v7, v2

    :goto_4
    if-eqz v7, :cond_8

    const v7, 0x7f0c0056

    goto :goto_5

    :cond_8
    const v7, 0x7f0c0027

    .line 20
    :goto_5
    invoke-virtual {v6, v7, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    new-instance v7, Lcom/google/android/material/snackbar/Snackbar;

    invoke-direct {v7, v5, p1, v6, v6}, Lcom/google/android/material/snackbar/Snackbar;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;Lk2/f;)V

    .line 21
    iget-object p1, v7, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->c:Lcom/google/android/material/snackbar/BaseTransientBottomBar$i;

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {p1}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->getMessageView()Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 22
    iput v4, v7, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->e:I

    const p1, 0x7f100054

    .line 23
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lb3/d;

    invoke-direct {v3, v7}, Lb3/d;-><init>(Lcom/google/android/material/snackbar/Snackbar;)V

    .line 24
    iget-object v4, v7, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->c:Lcom/google/android/material/snackbar/BaseTransientBottomBar$i;

    invoke-virtual {v4, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {v4}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->getActionView()Landroid/widget/Button;

    move-result-object v4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_9

    iput-boolean v0, v7, Lcom/google/android/material/snackbar/Snackbar;->r:Z

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance p1, Lk2/g;

    invoke-direct {p1, v7, v3}, Lk2/g;-><init>(Lcom/google/android/material/snackbar/Snackbar;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_6

    :cond_9
    const/16 p1, 0x8

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-boolean v2, v7, Lcom/google/android/material/snackbar/Snackbar;->r:Z

    .line 25
    :goto_6
    iget-object p1, v7, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->c:Lcom/google/android/material/snackbar/BaseTransientBottomBar$i;

    const-string v3, "snackBar.view"

    .line 26
    invoke-static {p1, v3}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const v3, 0x7f0901a3

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const/4 v3, 0x6

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 27
    invoke-static {}, Lcom/google/android/material/snackbar/i;->b()Lcom/google/android/material/snackbar/i;

    move-result-object p1

    invoke-virtual {v7}, Lcom/google/android/material/snackbar/Snackbar;->i()I

    move-result v3

    iget-object v4, v7, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->m:Lcom/google/android/material/snackbar/i$b;

    .line 28
    iget-object v5, p1, Lcom/google/android/material/snackbar/i;->a:Ljava/lang/Object;

    monitor-enter v5

    :try_start_0
    invoke-virtual {p1, v4}, Lcom/google/android/material/snackbar/i;->c(Lcom/google/android/material/snackbar/i$b;)Z

    move-result v6

    if-eqz v6, :cond_a

    iget-object v1, p1, Lcom/google/android/material/snackbar/i;->c:Lcom/google/android/material/snackbar/i$c;

    iput v3, v1, Lcom/google/android/material/snackbar/i$c;->b:I

    iget-object v3, p1, Lcom/google/android/material/snackbar/i;->b:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v1, p1, Lcom/google/android/material/snackbar/i;->c:Lcom/google/android/material/snackbar/i$c;

    invoke-virtual {p1, v1}, Lcom/google/android/material/snackbar/i;->g(Lcom/google/android/material/snackbar/i$c;)V

    goto :goto_8

    :cond_a
    invoke-virtual {p1, v4}, Lcom/google/android/material/snackbar/i;->d(Lcom/google/android/material/snackbar/i$b;)Z

    move-result v6

    if-eqz v6, :cond_b

    iget-object v4, p1, Lcom/google/android/material/snackbar/i;->d:Lcom/google/android/material/snackbar/i$c;

    iput v3, v4, Lcom/google/android/material/snackbar/i$c;->b:I

    goto :goto_7

    :cond_b
    new-instance v6, Lcom/google/android/material/snackbar/i$c;

    invoke-direct {v6, v3, v4}, Lcom/google/android/material/snackbar/i$c;-><init>(ILcom/google/android/material/snackbar/i$b;)V

    iput-object v6, p1, Lcom/google/android/material/snackbar/i;->d:Lcom/google/android/material/snackbar/i$c;

    :goto_7
    iget-object v3, p1, Lcom/google/android/material/snackbar/i;->c:Lcom/google/android/material/snackbar/i$c;

    if-eqz v3, :cond_c

    const/4 v4, 0x4

    invoke-virtual {p1, v3, v4}, Lcom/google/android/material/snackbar/i;->a(Lcom/google/android/material/snackbar/i$c;I)Z

    move-result v3

    if-eqz v3, :cond_c

    goto :goto_8

    :cond_c
    iput-object v1, p1, Lcom/google/android/material/snackbar/i;->c:Lcom/google/android/material/snackbar/i$c;

    invoke-virtual {p1}, Lcom/google/android/material/snackbar/i;->h()V

    :goto_8
    monitor-exit v5

    goto :goto_9

    :catchall_0
    move-exception p0

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 29
    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "No suitable parent found from the given view. Please provide a valid view."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 30
    :cond_e
    :goto_9
    invoke-static {p0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const v1, 0x7f100020

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_11

    const v3, 0x7f1000e9

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const v4, 0x7f10003f

    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v5

    const-string v6, "applicationPreferences.all"

    invoke-static {v5, v6}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const-string v7, "it.key"

    if-eqz v6, :cond_f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v7}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/String;

    invoke-virtual {p0, v6, v3}, Lcom/rrs/dravion/views/TabActivity;->w(Ljava/lang/String;Landroid/content/SharedPreferences;)V

    goto :goto_a

    :cond_f
    invoke-interface {v4}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    const-string v5, "categoriesPreferences.all"

    invoke-static {v3, v5}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v7}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p0, v5, v4}, Lcom/rrs/dravion/views/TabActivity;->w(Ljava/lang/String;Landroid/content/SharedPreferences;)V

    goto :goto_b

    :cond_10
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_11
    const p1, 0x7f100057

    .line 31
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const v0, 0x7f1000dd

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    # Dravion: skip first-run tutorial; keep the permission check below intact.
    const/4 p1, 0x1

    if-nez p1, :cond_12

    const-class p1, Lcom/rrs/dravion/views/TutorialActivity;

    invoke-static {p1}, La4/k;->a(Ljava/lang/Class;)Le4/b;

    move-result-object p1

    .line 32
    new-instance v0, Landroid/content/Intent;

    .line 33
    check-cast p1, La4/c;

    invoke-interface {p1}, La4/c;->a()Ljava/lang/Class;

    move-result-object p1

    .line 34
    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p1, 0x14000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V

    goto :goto_c

    .line 35
    :cond_12
    :goto_c
    new-instance p1, Lb3/c;

    invoke-virtual {p0}, Lw0/i;->o()Lw0/q;

    move-result-object v0

    const-string v1, "supportFragmentManager"

    invoke-static {v0, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, p0, v0}, Lb3/c;-><init>(Landroid/content/Context;Lw0/q;)V

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->y()Ls/e;

    move-result-object v0

    iget-object v0, v0, Ls/e;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    const-string v1, "binding.viewPager"

    invoke-static {v0, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Lj1/a;)V

    if-nez v11, :saved_pager_state
    const/4 v1, 0x0
    # Fix46: bundled ViewPager has no setCurrentItem(IZ); (I) is instant pre-layout.
    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
    :saved_pager_state

    iget-object p1, p0, Lcom/rrs/dravion/views/TabActivity;->y:Lcom/rrs/dravion/views/TabActivity$h;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->b(Landroidx/viewpager/widget/ViewPager$i;)V

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->y()Ls/e;

    move-result-object p1

    iget-object p1, p1, Ls/e;->b:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/material/tabs/TabLayout;

    const-string v1, "binding.tabs"

    invoke-static {p1, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;)V

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->y()Ls/e;

    move-result-object p1

    iget-object p1, p1, Ls/e;->c:Ljava/lang/Object;

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Lh/e;->u(Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->y()Ls/e;

    move-result-object p1

    .line 42
    iget-object p1, p1, Ls/e;->a:Ljava/lang/Object;

    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    .line 43
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lcom/rrs/dravion/views/TabActivity$b;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/views/TabActivity$b;-><init>(Lcom/rrs/dravion/views/TabActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    # Dravion: install the revamped shell (header, search, filter chips, dock).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->install(Landroid/app/Activity;)V

    if-eqz v11, :dr_check_first_permissions
    goto :dr_initial_page_done

    :dr_check_first_permissions
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->permissionsReady(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :dr_initial_page_done
    invoke-static {}, Lcom/rrs/dravion/ui/DravionMainUi;->showPermissions()V

    :dr_initial_page_done
    # Fix24: predictive-back callback (targetSdk 36+ bypasses onBackPressed)
    iget-object v0, p0, Landroidx/activity/ComponentActivity;->j:Landroidx/activity/OnBackPressedDispatcher;
    iget-object v0, v0, Landroidx/activity/OnBackPressedDispatcher;->b:Ljava/util/ArrayDeque;
    new-instance v1, Lcom/rrs/dravion/ui/DravionBackCallback;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionBackCallback;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z
    return-void

    .line 44
    :cond_14
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Missing required view with ID: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->y()Ls/e;

    move-result-object v0

    iget-object v0, v0, Ls/e;->c:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    const v1, 0x7f0d0002

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->n(I)V

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->y()Ls/e;

    move-result-object v0

    iget-object v0, v0, Ls/e;->c:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->getMenu()Landroid/view/Menu;

    move-result-object v0

    const v1, 0x7f090045

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const-string v1, "binding.toolbar.menu.findItem(R.id.action_search)"

    invoke-static {v0, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "<set-?>"

    .line 1
    invoke-static {v0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->t:Landroid/view/MenuItem;

    const-string v0, "search"

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.SearchManager"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/app/SearchManager;

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->z()Landroid/view/MenuItem;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/MenuItem;->getActionView()Landroid/view/View;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.widget.SearchView"

    invoke-static {v1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v1, Landroid/widget/SearchView;

    iput-object v1, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    invoke-virtual {p0}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/SearchManager;->getSearchableInfo(Landroid/content/ComponentName;)Landroid/app/SearchableInfo;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/SearchView;->setSearchableInfo(Landroid/app/SearchableInfo;)V

    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1000d3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setQueryHint(Ljava/lang/CharSequence;)V

    :goto_0
    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v1, Lk3/n;

    invoke-direct {v1, p0}, Lk3/n;-><init>(Lcom/rrs/dravion/views/TabActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setOnCloseListener(Landroid/widget/SearchView$OnCloseListener;)V

    :goto_1
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->z()Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/rrs/dravion/views/TabActivity$c;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/views/TabActivity$c;-><init>(Lcom/rrs/dravion/views/TabActivity;)V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnActionExpandListener(Landroid/view/MenuItem$OnActionExpandListener;)Landroid/view/MenuItem;

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->x()Li3/a;

    move-result-object v0

    .line 3
    iget-object v0, v0, Li3/a;->f:Lz0/k;

    .line 4
    new-instance v1, Lk3/d;

    invoke-direct {v1, p0}, Lk3/d;-><init>(Lcom/rrs/dravion/views/TabActivity;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->e(Lz0/h;Lz0/l;)V

    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    new-instance v1, Lcom/rrs/dravion/views/TabActivity$d;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/views/TabActivity$d;-><init>(Lcom/rrs/dravion/views/TabActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setOnQueryTextListener(Landroid/widget/SearchView$OnQueryTextListener;)V

    :goto_2
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    const-string v0, "item"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f090045

    const/4 v2, 0x0

    if-eq v0, v1, :cond_3

    const v1, 0x7f090084

    if-eq v0, v1, :cond_1

    const v1, 0x7f090196

    if-eq v0, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Lcom/rrs/dravion/ui/DravionMainUi;->showSettings()V

    goto :goto_2

    .line 1
    :cond_1
    # Fix106: THE one shared sheet XML via showConfirm.
    const v0, 0x7f1000c7
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x1
    new-array v1, v1, [Ljava/lang/Object;
    iget-boolean v3, p0, Lcom/rrs/dravion/views/TabActivity;->v:Z
    if-eqz v3, :cond_2
    const v3, 0x7f1000c8
    goto :goto_0
    :cond_2
    const v3, 0x7f1000c9
    :goto_0
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v3
    aput-object v3, v1, v2
    const v3, 0x7f1000ca
    invoke-virtual {p0, v3, v1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    new-instance v3, Lk3/k;
    invoke-direct {v3, p0, v2}, Lk3/k;-><init>(Lcom/rrs/dravion/views/TabActivity;I)V
    const v2, 0x7f100055
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static {p0, v0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionRateSheet;->showConfirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    goto :goto_2

    .line 2
    :cond_3
    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v0, v2}, Landroid/widget/SearchView;->setIconified(Z)V

    :goto_1
    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->x()Li3/a;

    move-result-object v1

    .line 3
    iget-object v1, v1, Li3/a;->f:Lz0/k;

    .line 4
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/widget/SearchView;->setQuery(Ljava/lang/CharSequence;Z)V

    :goto_2
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public onResume()V
    .locals 4

    # Fix120: foreground gate for FGS starts (UsageAccess.startForMode).
    const/4 v0, 0x1

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->appForeground:Z

    invoke-static {p0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "appearance_refresh_pending"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :continue_resume
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    :continue_resume
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->x()Li3/a;

    move-result-object v0

    invoke-virtual {v0}, Li3/a;->d()V

    invoke-super {p0}, Lw0/i;->onResume()V

    # Fix24: normal runtime notification permission dialog on first start.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->requestNotificationPermissionIfNeeded(Landroid/app/Activity;)V

    # Dravion: refresh dock/theme and handle the Settings "Home screen" shortcut.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->request120(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->onResume(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->refreshInline(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->refresh(Landroid/app/Activity;)V

    # Fix120: start monitoring LAST in onResume. startForegroundService
    # queues service creation on the main thread; heavy UI refresh
    # after the call would delay promotion past the timeout
    # (DidNotStartInTime). Returning right after the call lets the
    # service onCreate/promote run immediately.
    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->startIfGranted(Landroid/content/Context;)V

    # Fix178: Accessibility self-check on app open (2.5s event proof,
    # temporary Usage fallback + one popup per episode).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSelfCheck;->onAppOpen(Landroid/app/Activity;)V

    return-void
.end method

.method public onPause()V
    .locals 1

    # Fix120: clear the FGS foreground gate when the main UI leaves.
    const/4 v0, 0x0

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->appForeground:Z

    invoke-super {p0}, Lh/e;->onPause()V

    return-void
.end method

.method public final w(Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 4

    const/4 v0, -0x1

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1
    sget-object v2, Lh3/c;->b:Lh3/c;

    if-eqz v2, :cond_0

    .line 2
    iget-object v2, v2, Lh3/c;->a:Ljava/util/List;

    .line 3
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_0

    .line 4
    sget-object p0, Lh3/c;->b:Lh3/c;

    .line 5
    invoke-static {p0}, Lx/d;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance v2, Lh3/c;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lh3/c;-><init>(Landroid/app/Activity;Le2/f;)V

    .line 6
    sput-object v2, Lh3/c;->b:Lh3/c;

    move-object p0, v2

    .line 7
    :goto_0
    invoke-virtual {p0}, Lh3/c;->b()Ljava/util/List;

    move-result-object p0

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ne v1, v2, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    if-ne v1, v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_1
    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final x()Li3/a;
    .locals 0

    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity;->w:Lq3/a;

    invoke-interface {p0}, Lq3/a;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Li3/a;

    return-object p0
.end method

.method public final y()Ls/e;
    .locals 0

    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity;->r:Ls/e;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "binding"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final z()Landroid/view/MenuItem;
    .locals 0

    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity;->t:Landroid/view/MenuItem;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "searchItem"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    invoke-static {p1, p2, p3}, Lcom/rrs/dravion/ui/DravionSmooth;->handleResult(IILandroid/content/Intent;)Z
    move-result v0
    if-eqz v0, :smooth_result_super
    return-void
    :smooth_result_super
    invoke-super {p0, p1, p2, p3}, Lh/e;->onActivityResult(IILandroid/content/Intent;)V
    return-void
.end method

.method public startActivityForResult(Landroid/content/Intent;I)V
    .locals 1
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->interceptStart(Landroid/app/Activity;Landroid/content/Intent;)Z
    move-result v0
    if-eqz v0, :smooth_sar_normal
    return-void
    :smooth_sar_normal
    invoke-super {p0, p1, p2}, Lh/e;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method
