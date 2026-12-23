.class public final synthetic Lb3/d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/viewpager/widget/ViewPager;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lb3/d;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb3/d;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lb3/f;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lb3/d;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb3/d;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/google/android/material/snackbar/Snackbar;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lb3/d;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb3/d;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/rrs/dravion/views/CategoryDetailActivity;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lb3/d;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb3/d;->e:Ljava/lang/Object;

    return-void
.end method




# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    iget p1, p0, Lb3/d;->d:I

    const-string v0, "this$0"

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p0, p0, Lb3/d;->e:Ljava/lang/Object;

    check-cast p0, Landroidx/viewpager/widget/ViewPager;

    sget p1, Lcom/rrs/dravion/views/TutorialActivity;->t:I

    const-string p1, "$viewPager"

    .line 1
    invoke-static {p0, p1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void

    .line 2
    :pswitch_1
    iget-object p0, p0, Lb3/d;->e:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/snackbar/Snackbar;

    sget p1, Lcom/rrs/dravion/views/TabActivity;->z:I

    const-string p1, "$snackBar"

    .line 3
    invoke-static {p0, p1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x3

    .line 4
    invoke-virtual {p0, p1}, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->b(I)V

    return-void

    .line 5
    :pswitch_2
    iget-object p0, p0, Lb3/d;->e:Ljava/lang/Object;

    check-cast p0, Lcom/rrs/dravion/views/CategoryDetailActivity;

    sget p1, Lcom/rrs/dravion/views/CategoryDetailActivity;->w:I

    .line 6
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lm3/c;

    iget-object v0, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->v:Li3/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 7
    iget-object v0, v0, Li3/c;->e:Lz0/k;

    .line 8
    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld3/b;

    if-nez v0, :cond_0

    goto :goto_0

    .line 9
    :cond_0
    iget v0, v0, Ld3/b;->g:I

    .line 10
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_0
    invoke-static {v1}, Lx/d;->b(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    invoke-direct {p1, v0, v1, v2, v3}, Lm3/c;-><init>(IIZI)V

    new-instance v0, Lk3/c;

    invoke-direct {v0, p0, p1}, Lk3/c;-><init>(Lcom/rrs/dravion/views/CategoryDetailActivity;Lm3/c;)V

    invoke-virtual {p1, v0}, Lm3/c;->l0(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    invoke-virtual {p0}, Lw0/i;->o()Lw0/q;

    move-result-object p0

    const-string v0, "ModalBottomSheet"

    invoke-virtual {p1, p0, v0}, Lw0/d;->i0(Lw0/q;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p0, "categoryViewModel"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    throw v1

    .line 11
    :pswitch_3
    iget-object p0, p0, Lb3/d;->e:Ljava/lang/Object;

    check-cast p0, Lb3/f;

    .line 12
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lb3/f;->e:Lz3/a;

    invoke-interface {p0}, Lz3/a;->a()Ljava/lang/Object;

    return-void

    .line 13
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
