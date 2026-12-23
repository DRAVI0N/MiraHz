.class public final Lcom/rrs/dravion/views/TutorialActivity;
.super Lh/e;
.source ""


# static fields
.field public static final synthetic t:I


# instance fields
.field public r:Lc3/c;

.field public s:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh/e;-><init>()V

    return-void
.end method

.method public static final v(Lcom/rrs/dravion/views/TutorialActivity;Z)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v0

    iget-object v0, v0, Lc3/c;->d:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object p1

    iget-object p1, p1, Lc3/c;->d:Lcom/google/android/material/button/MaterialButton;

    const v0, 0x7f0600e5

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object p1

    iget-object p1, p1, Lc3/c;->d:Lcom/google/android/material/button/MaterialButton;

    const v0, 0x7f06005d

    :goto_0
    sget-object v1, Lc0/a;->a:Ljava/lang/Object;

    .line 2
    invoke-static {p0, v0}, Lc0/a$c;->a(Landroid/content/Context;I)I

    move-result p0

    .line 3
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setTextColor(I)V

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
.method public onBackPressed()V
    .locals 1

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v0

    iget-object v0, v0, Lc3/c;->f:Ljava/lang/Object;

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object p0

    iget-object p0, p0, Lc3/c;->e:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButton;->performClick()Z

    goto :goto_0

    .line 1
    :cond_0
    iget-object p0, p0, Landroidx/activity/ComponentActivity;->j:Landroidx/activity/OnBackPressedDispatcher;

    invoke-virtual {p0}, Landroidx/activity/OnBackPressedDispatcher;->a()V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 21

    move-object/from16 v0, p0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->applyBeforeCreate(Landroid/app/Activity;)V

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Lw0/i;->onCreate(Landroid/os/Bundle;)V

    move-object/from16 v0, p0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->applyAfterCreate(Landroid/app/Activity;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c001f

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1
    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f09006e

    .line 2
    invoke-static {v1, v2}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_1

    const v2, 0x7f090103

    invoke-static {v1, v2}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v8, :cond_1

    const v2, 0x7f090149

    invoke-static {v1, v2}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/google/android/material/button/MaterialButton;

    if-eqz v9, :cond_1

    const v2, 0x7f09016a

    invoke-static {v1, v2}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lcom/google/android/material/button/MaterialButton;

    if-eqz v10, :cond_1

    const v2, 0x7f0901fe

    invoke-static {v1, v2}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Landroidx/viewpager/widget/ViewPager;

    if-eqz v11, :cond_1

    new-instance v2, Lc3/c;

    move-object v6, v1

    check-cast v6, Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lc3/c;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/LinearLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroidx/viewpager/widget/ViewPager;)V

    .line 3
    iput-object v2, v0, Lcom/rrs/dravion/views/TutorialActivity;->r:Lc3/c;

    .line 4
    invoke-virtual/range {p0 .. p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v1

    iget v2, v1, Lc3/c;->a:I

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 5
    :pswitch_0
    iget-object v1, v1, Lc3/c;->b:Landroidx/constraintlayout/widget/ConstraintLayout;

    goto :goto_1

    .line 6
    :goto_0
    iget-object v1, v1, Lc3/c;->b:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 7
    :goto_1
    invoke-virtual {v0, v1}, Lh/e;->setContentView(Landroid/view/View;)V
    # Dravion: apply system bar colors for the active theme.
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->onContent(Landroid/app/Activity;)V

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "dimen"

    const-string v3, "android"

    const-string v5, "status_bar_height"

    invoke-virtual {v1, v5, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "navigation_bar_height"

    invoke-virtual {v5, v6, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    goto :goto_2

    :cond_0
    move v2, v4

    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v3

    iget-object v3, v3, Lc3/c;->c:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4, v4, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual/range {p0 .. p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v2

    iget-object v2, v2, Lc3/c;->f:Ljava/lang/Object;

    check-cast v2, Landroidx/viewpager/widget/ViewPager;

    const-string v3, "binding.viewPager"

    invoke-static {v2, v3}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Ld3/c;

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1000e0

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v5, "context.resources.getStr\u2026ing.tutorial_first_title)"

    invoke-static {v6, v5}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f1000df

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v7

    const-string v5, "context.resources.getTex\u2026torial_first_description)"

    invoke-static {v7, v5}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Lc0/a;->a:Ljava/lang/Object;

    const v5, 0x7f0600e1

    .line 9
    invoke-static {v0, v5}, Lc0/a$c;->a(Landroid/content/Context;I)I

    move-result v8

    const v5, 0x7f0800b0

    .line 10
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x0

    const/16 v11, 0x10

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Ld3/c;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;ILjava/lang/Integer;Ljava/lang/String;I)V

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Ld3/c;

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f1000e4

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v14

    const-string v6, "context.resources.getStr\u2026ng.tutorial_second_title)"

    invoke-static {v14, v6}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f1000e3

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v15

    const-string v6, "context.resources.getTex\u2026orial_second_description)"

    invoke-static {v15, v6}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const v6, 0x7f0600e3

    .line 11
    invoke-static {v0, v6}, Lc0/a$c;->a(Landroid/content/Context;I)I

    move-result v16

    const v7, 0x7f08006d

    .line 12
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x10

    move-object v13, v5

    invoke-direct/range {v13 .. v19}, Ld3/c;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;ILjava/lang/Integer;Ljava/lang/String;I)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Ld3/c;

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f1000e6

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-string v7, "context.resources.getStr\u2026ing.tutorial_third_title)"

    invoke-static {v8, v7}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v9, 0x7f1000e5

    invoke-virtual {v7, v9}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v9

    const-string v7, "context.resources.getTex\u2026torial_third_description)"

    invoke-static {v9, v7}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const v7, 0x7f0600e4

    .line 13
    invoke-static {v0, v7}, Lc0/a$c;->a(Landroid/content/Context;I)I

    move-result v10

    const v7, 0x7f080064

    .line 14
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, 0x0

    const/16 v13, 0x10

    move-object v7, v5

    invoke-direct/range {v7 .. v13}, Ld3/c;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;ILjava/lang/Integer;Ljava/lang/String;I)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Ld3/c;

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f1000e2

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v15

    const-string v7, "context.resources.getStr\u2026ng.tutorial_fourth_title)"

    invoke-static {v15, v7}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f1000e1

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v7

    const-string v8, "context.resources.getTex\u2026orial_fourth_description)"

    invoke-static {v7, v8}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const v8, 0x7f0600e2

    .line 15
    invoke-static {v0, v8}, Lc0/a$c;->a(Landroid/content/Context;I)I

    move-result v17

    const v8, 0x7f08006c

    .line 16
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v19, 0x0

    const/16 v20, 0x10

    move-object v14, v5

    move-object/from16 v16, v7

    invoke-direct/range {v14 .. v20}, Ld3/c;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;ILjava/lang/Integer;Ljava/lang/String;I)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Ld3/c;

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f1000de

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-string v7, "context.resources.getStr\u2026ing.tutorial_fifth_title)"

    invoke-static {v9, v7}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f10001d

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v10

    const-string v7, "context.resources.getTex\u2026ccessibility_explanation)"

    invoke-static {v10, v7}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-static {v0, v6}, Lc0/a$c;->a(Landroid/content/Context;I)I

    move-result v11

    const v6, 0x7f080088

    .line 18
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual/range {p0 .. p0}, Lh/e;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f10001b

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object v8, v5

    invoke-direct/range {v8 .. v13}, Ld3/c;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;ILjava/lang/Integer;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 19
    invoke-virtual/range {p0 .. p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v5

    iget-object v5, v5, Lc3/c;->c:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ld3/c;

    .line 20
    iget v4, v4, Ld3/c;->c:I

    .line 21
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v4, Lb3/f;

    new-instance v5, Lcom/rrs/dravion/views/TutorialActivity$a;

    invoke-direct {v5, v0}, Lcom/rrs/dravion/views/TutorialActivity$a;-><init>(Lcom/rrs/dravion/views/TutorialActivity;)V

    new-instance v6, Lcom/rrs/dravion/views/TutorialActivity$b;

    invoke-direct {v6, v0}, Lcom/rrs/dravion/views/TutorialActivity$b;-><init>(Lcom/rrs/dravion/views/TutorialActivity;)V

    invoke-direct {v4, v3, v1, v5, v6}, Lb3/f;-><init>(Ljava/util/List;ILz3/l;Lz3/a;)V

    invoke-virtual {v2, v4}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Lj1/a;)V

    new-instance v1, Lcom/rrs/dravion/views/TutorialActivity$c;

    invoke-direct {v1, v0, v3}, Lcom/rrs/dravion/views/TutorialActivity$c;-><init>(Lcom/rrs/dravion/views/TutorialActivity;Ljava/util/List;)V

    invoke-virtual {v2, v1}, Landroidx/viewpager/widget/ViewPager;->b(Landroidx/viewpager/widget/ViewPager$i;)V

    invoke-virtual/range {p0 .. p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v1

    iget-object v1, v1, Lc3/c;->d:Lcom/google/android/material/button/MaterialButton;

    new-instance v4, Lk3/p;

    invoke-direct {v4, v2, v3, v0}, Lk3/p;-><init>(Landroidx/viewpager/widget/ViewPager;Ljava/util/List;Lcom/rrs/dravion/views/TutorialActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual/range {p0 .. p0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v0

    iget-object v0, v0, Lc3/c;->e:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/button/MaterialButton;

    new-instance v1, Lb3/d;

    invoke-direct {v1, v2}, Lb3/d;-><init>(Landroidx/viewpager/widget/ViewPager;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 22
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final w()Lc3/c;
    .locals 0

    iget-object p0, p0, Lcom/rrs/dravion/views/TutorialActivity;->r:Lc3/c;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "binding"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
