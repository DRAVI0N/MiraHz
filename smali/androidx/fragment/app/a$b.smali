.class public Landroidx/fragment/app/a$b;
.super Landroidx/fragment/app/a$c;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/fragment/app/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public c:Z

.field public d:Z

.field public e:Landroidx/fragment/app/j$a;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/l$d;Lh0/b;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroidx/fragment/app/a$c;-><init>(Landroidx/fragment/app/l$d;Lh0/b;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/fragment/app/a$b;->d:Z

    iput-boolean p3, p0, Landroidx/fragment/app/a$b;->c:Z

    return-void
.end method


# virtual methods
.method public c(Landroid/content/Context;)Landroidx/fragment/app/j$a;
    .locals 9

    iget-boolean v0, p0, Landroidx/fragment/app/a$b;->d:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/fragment/app/a$b;->e:Landroidx/fragment/app/j$a;

    return-object p0

    .line 1
    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/a$c;->a:Landroidx/fragment/app/l$d;

    .line 2
    iget-object v1, v0, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 3
    iget-object v0, v0, Landroidx/fragment/app/l$d;->a:Landroidx/fragment/app/l$d$c;

    .line 4
    sget-object v2, Landroidx/fragment/app/l$d$c;->e:Landroidx/fragment/app/l$d$c;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v2, :cond_1

    move v0, v4

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    iget-boolean v2, p0, Landroidx/fragment/app/a$b;->c:Z

    .line 5
    iget-object v5, v1, Lw0/f;->L:Lw0/f$b;

    if-nez v5, :cond_2

    move v5, v3

    goto :goto_1

    :cond_2
    iget v5, v5, Lw0/f$b;->f:I

    :goto_1
    if-eqz v2, :cond_4

    if-eqz v0, :cond_3

    .line 6
    invoke-virtual {v1}, Lw0/f;->q()I

    move-result v2

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Lw0/f;->r()I

    move-result v2

    goto :goto_2

    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {v1}, Lw0/f;->k()I

    move-result v2

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Lw0/f;->m()I

    move-result v2

    .line 7
    :goto_2
    invoke-virtual {v1, v3, v3, v3, v3}, Lw0/f;->W(IIII)V

    iget-object v6, v1, Lw0/f;->H:Landroid/view/ViewGroup;

    const/4 v7, 0x0

    if-eqz v6, :cond_6

    const v8, 0x7f090204

    invoke-virtual {v6, v8}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_6

    iget-object v6, v1, Lw0/f;->H:Landroid/view/ViewGroup;

    invoke-virtual {v6, v8, v7}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    :cond_6
    iget-object v1, v1, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v1

    if-eqz v1, :cond_7

    goto/16 :goto_6

    :cond_7
    if-nez v2, :cond_12

    if-eqz v5, :cond_12

    const/16 v1, 0x1001

    if-eq v5, v1, :cond_10

    const/16 v1, 0x2002

    if-eq v5, v1, :cond_e

    const/16 v1, 0x2005

    if-eq v5, v1, :cond_c

    const/16 v1, 0x1003

    if-eq v5, v1, :cond_a

    const/16 v1, 0x1004

    if-eq v5, v1, :cond_8

    const/4 v0, -0x1

    goto :goto_4

    :cond_8
    if-eqz v0, :cond_9

    const v0, 0x10100b8

    goto :goto_3

    :cond_9
    const v0, 0x10100b9

    goto :goto_3

    :cond_a
    if-eqz v0, :cond_b

    const v0, 0x7f020005

    goto :goto_4

    :cond_b
    const v0, 0x7f020006

    goto :goto_4

    :cond_c
    if-eqz v0, :cond_d

    const v0, 0x10100ba

    goto :goto_3

    :cond_d
    const v0, 0x10100bb

    .line 8
    :goto_3
    invoke-static {p1, v0}, Landroidx/fragment/app/j;->a(Landroid/content/Context;I)I

    move-result v0

    goto :goto_4

    :cond_e
    if-eqz v0, :cond_f

    const v0, 0x7f020003

    goto :goto_4

    :cond_f
    const v0, 0x7f020004

    goto :goto_4

    :cond_10
    if-eqz v0, :cond_11

    const v0, 0x7f020007

    goto :goto_4

    :cond_11
    const v0, 0x7f020008

    :goto_4
    move v2, v0

    :cond_12
    if-eqz v2, :cond_16

    .line 9
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "anim"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    :try_start_0
    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    if-eqz v1, :cond_13

    new-instance v5, Landroidx/fragment/app/j$a;

    invoke-direct {v5, v1}, Landroidx/fragment/app/j$a;-><init>(Landroid/view/animation/Animation;)V
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v7, v5

    goto :goto_6

    :cond_13
    move v3, v4

    goto :goto_5

    :catch_0
    move-exception p0

    throw p0

    :catch_1
    :cond_14
    :goto_5
    if-nez v3, :cond_16

    :try_start_1
    invoke-static {p1, v2}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v1

    if-eqz v1, :cond_16

    new-instance v3, Landroidx/fragment/app/j$a;

    invoke-direct {v3, v1}, Landroidx/fragment/app/j$a;-><init>(Landroid/animation/Animator;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    move-object v7, v3

    goto :goto_6

    :catch_2
    move-exception v1

    if-nez v0, :cond_15

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    if-eqz p1, :cond_16

    new-instance v7, Landroidx/fragment/app/j$a;

    invoke-direct {v7, p1}, Landroidx/fragment/app/j$a;-><init>(Landroid/view/animation/Animation;)V

    goto :goto_6

    :cond_15
    throw v1

    .line 10
    :cond_16
    :goto_6
    iput-object v7, p0, Landroidx/fragment/app/a$b;->e:Landroidx/fragment/app/j$a;

    iput-boolean v4, p0, Landroidx/fragment/app/a$b;->d:Z

    return-object v7
.end method
