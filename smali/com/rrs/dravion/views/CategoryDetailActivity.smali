.class public final Lcom/rrs/dravion/views/CategoryDetailActivity;
.super Lh/e;
.source ""


# static fields
.field public static final synthetic w:I


# instance fields
.field public r:Lc3/a;

.field public s:Ld3/b;

.field public t:Lb3/a;

.field public u:Li3/a;

.field public v:Li3/c;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh/e;-><init>()V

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
    .locals 0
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

# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 18

    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->applyBeforeCreate(Landroid/app/Activity;)V

    const-class v1, Li3/a;

    const-class v2, Li3/c;

    invoke-super/range {p0 .. p1}, Lw0/i;->onCreate(Landroid/os/Bundle;)V

    move-object/from16 v0, p0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->applyAfterCreate(Landroid/app/Activity;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "category"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v3

    const-string v5, "null cannot be cast to non-null type com.rrs.dravion.models.Category"

    invoke-static {v3, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v3, Ld3/b;

    iput-object v3, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    const v5, 0x7f0c001c

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 1
    invoke-virtual {v3, v5, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    const v5, 0x7f090054

    .line 2
    invoke-static {v3, v5}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Lcom/google/android/material/appbar/AppBarLayout;

    const v8, 0x7f0901e9

    if-eqz v11, :cond_e

    const v5, 0x7f090055

    invoke-static {v3, v5}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v9

    move-object v12, v9

    check-cast v12, Landroid/widget/ListView;

    if-eqz v12, :cond_e

    const v5, 0x7f090064

    invoke-static {v3, v5}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v9

    move-object v13, v9

    check-cast v13, Landroid/widget/ImageView;

    if-eqz v13, :cond_e

    const v5, 0x7f0900c8

    invoke-static {v3, v5}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v9

    move-object v14, v9

    check-cast v14, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    if-eqz v14, :cond_e

    invoke-static {v3, v8}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v5

    move-object v15, v5

    check-cast v15, Landroidx/appcompat/widget/Toolbar;

    if-eqz v15, :cond_d

    const v5, 0x7f0901ea

    invoke-static {v3, v5}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    if-eqz v10, :cond_e

    new-instance v5, Lc3/a;

    check-cast v3, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    move-object v9, v5

    move-object/from16 p1, v10

    move-object v10, v3

    move-object/from16 v16, p1

    invoke-direct/range {v9 .. v16}, Lc3/a;-><init>(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/widget/ListView;Landroid/widget/ImageView;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroidx/appcompat/widget/Toolbar;Lcom/google/android/material/appbar/CollapsingToolbarLayout;)V

    .line 3
    iput-object v5, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->r:Lc3/a;

    iget-object v3, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;

    if-eqz v3, :cond_c

    .line 4
    iget v3, v3, Ld3/b;->d:I

    .line 5
    invoke-virtual {v0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v9, p1

    invoke-virtual {v9, v3}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v3, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->r:Lc3/a;

    const-string v5, "binding"

    if-eqz v3, :cond_b

    iget-object v3, v3, Lc3/a;->c:Landroid/widget/ImageView;

    iget-object v9, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;

    if-eqz v9, :cond_a

    .line 6
    iget v9, v9, Ld3/b;->f:I

    .line 7
    sget-object v10, Lc0/a;->a:Ljava/lang/Object;

    .line 8
    invoke-static {v0, v9}, Lc0/a$b;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 9
    invoke-virtual {v3, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    # Fix33: tint header artwork to the active accent (no container).
    const/4 v9, 0x0

    invoke-static {v0, v3, v9}, Lcom/rrs/dravion/ui/DravionAccent;->tintCategoryIcon(Landroid/content/Context;Landroid/widget/ImageView;Z)V

    iget-object v3, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->r:Lc3/a;

    if-eqz v3, :cond_9

    .line 10
    iget-object v3, v3, Lc3/a;->a:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    .line 11
    invoke-virtual {v0, v3}, Lh/e;->setContentView(Landroid/view/View;)V
    # Dravion: apply system bar colors for the active theme.
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->onContent(Landroid/app/Activity;)V

    # Dravion Fix 13: transparent edge-to-edge status bar for the category artwork.
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v3
    const/4 v15, 0x0
    invoke-virtual {v3, v15}, Landroid/view/Window;->setStatusBarColor(I)V
    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v3
    invoke-virtual {v3}, Landroid/view/View;->getSystemUiVisibility()I
    move-result v15
    or-int/lit16 v15, v15, 0x500
    invoke-virtual {v3, v15}, Landroid/view/View;->setSystemUiVisibility(I)V

    invoke-virtual {v0, v8}, Lh/e;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, v3}, Lh/e;->u(Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual/range {p0 .. p0}, Lh/e;->s()Lh/a;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    # Dravion Fix 16: hide the toolbar's automatic back/up navigation icon.
    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Lh/a;->m(Z)V

    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v3

    const-string v8, "application"

    invoke-static {v3, v8}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v9, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;

    if-eqz v9, :cond_8

    .line 12
    invoke-virtual {v2, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    const-string v10, "Unknown ViewModel class"

    if-eqz v2, :cond_7

    new-instance v2, Li3/c;

    invoke-direct {v2, v3, v9}, Li3/c;-><init>(Landroid/app/Application;Ld3/b;)V

    .line 13
    iput-object v2, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->v:Li3/c;

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v2

    invoke-static {v2, v8}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;

    if-eqz v3, :cond_6

    .line 14
    iget v3, v3, Ld3/b;->e:I

    .line 15
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 16
    invoke-virtual {v1, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Li3/a;

    invoke-direct {v1, v2, v3}, Li3/a;-><init>(Landroid/app/Application;Ljava/lang/Integer;)V

    .line 17
    iput-object v1, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;

    iget-object v1, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->r:Lc3/a;

    if-eqz v1, :cond_4

    iget-object v1, v1, Lc3/a;->d:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    new-instance v2, Lb3/d;

    invoke-direct {v2, v0}, Lb3/d;-><init>(Lcom/rrs/dravion/views/CategoryDetailActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;

    if-eqz v1, :cond_3

    .line 18
    iget-object v1, v1, Li3/a;->g:Lz0/k;

    .line 19
    new-instance v2, Lk3/d;

    invoke-direct {v2, v0}, Lk3/d;-><init>(Lcom/rrs/dravion/views/CategoryDetailActivity;)V

    invoke-virtual {v1, v0, v2}, Landroidx/lifecycle/LiveData;->e(Lz0/h;Lz0/l;)V

    .line 20
    new-instance v1, Lb3/a;

    const/4 v2, 0x2

    invoke-direct {v1, v0, v7, v2}, Lb3/a;-><init>(Landroid/app/Activity;ZI)V

    iput-object v1, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->t:Lb3/a;

    iget-object v2, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->r:Lc3/a;

    if-eqz v2, :cond_2

    iget-object v2, v2, Lc3/a;->b:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v1, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->r:Lc3/a;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lc3/a;->b:Landroid/widget/ListView;

    new-instance v2, Lk3/a;

    invoke-direct {v2, v0}, Lk3/a;-><init>(Lcom/rrs/dravion/views/CategoryDetailActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void

    :cond_1
    invoke-static {v5}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    :cond_2
    invoke-static {v5}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    :cond_3
    const-string v0, "applicationsViewModel"

    .line 21
    invoke-static {v0}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    :cond_4
    invoke-static {v5}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    .line 22
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v10}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 23
    :cond_6
    invoke-static {v4}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    .line 24
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v10}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 25
    :cond_8
    invoke-static {v4}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    :cond_9
    invoke-static {v5}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    :cond_a
    invoke-static {v4}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    :cond_b
    invoke-static {v5}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    :cond_c
    invoke-static {v4}, Lx/d;->g(Ljava/lang/String;)V

    throw v6

    :cond_d
    move v5, v8

    .line 26
    :cond_e
    invoke-virtual {v3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 1
    iget-object p0, p0, Landroidx/activity/ComponentActivity;->j:Landroidx/activity/OnBackPressedDispatcher;

    invoke-virtual {p0}, Landroidx/activity/OnBackPressedDispatcher;->a()V

    const/4 p0, 0x1

    goto :goto_0

    .line 2
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public onResume()V
    .locals 1

    # Dravion: recreate when a visual preference changed while paused.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->ensureFresh(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :dr_cat_fresh
    return-void
    :dr_cat_fresh

    iget-object v0, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Li3/a;->d()V

    invoke-super {p0}, Lw0/i;->onResume()V

    return-void

    :cond_0
    const-string p0, "applicationsViewModel"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
