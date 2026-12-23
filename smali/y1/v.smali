.class public Ly1/v;
.super Landroidx/recyclerview/widget/RecyclerView$e;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ly1/v$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$e<",
        "Ly1/v$a;",
        ">;"
    }
.end annotation


# instance fields
.field public final c:Landroid/content/Context;

.field public final d:Ly1/a;

.field public final e:Ly1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ly1/d<",
            "*>;"
        }
    .end annotation
.end field

.field public final f:Ly1/g$e;

.field public final g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ly1/d;Ly1/a;Ly1/g$e;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ly1/d<",
            "*>;",
            "Ly1/a;",
            "Ly1/g$e;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$e;-><init>()V

    .line 1
    iget-object v0, p3, Ly1/a;->d:Ly1/s;

    .line 2
    iget-object v1, p3, Ly1/a;->e:Ly1/s;

    .line 3
    iget-object v2, p3, Ly1/a;->g:Ly1/s;

    .line 4
    invoke-virtual {v0, v2}, Ly1/s;->j(Ly1/s;)I

    move-result v0

    if-gtz v0, :cond_2

    invoke-virtual {v2, v1}, Ly1/s;->j(Ly1/s;)I

    move-result v0

    if-gtz v0, :cond_1

    sget v0, Ly1/t;->i:I

    sget v1, Ly1/g;->j0:I

    .line 5
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700f7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    mul-int/2addr v0, v1

    .line 6
    invoke-static {p1}, Ly1/o;->k0(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 7
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 8
    :goto_0
    iput-object p1, p0, Ly1/v;->c:Landroid/content/Context;

    add-int/2addr v0, v1

    iput v0, p0, Ly1/v;->g:I

    iput-object p3, p0, Ly1/v;->d:Ly1/a;

    iput-object p2, p0, Ly1/v;->e:Ly1/d;

    iput-object p4, p0, Ly1/v;->f:Ly1/g$e;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$e;->f(Z)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "currentPage cannot be after lastPage"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "firstPage cannot be after currentPage"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public a()I
    .locals 0

    iget-object p0, p0, Ly1/v;->d:Ly1/a;

    .line 1
    iget p0, p0, Ly1/a;->i:I

    return p0
.end method

.method public b(I)J
    .locals 0

    iget-object p0, p0, Ly1/v;->d:Ly1/a;

    .line 1
    iget-object p0, p0, Ly1/a;->d:Ly1/s;

    .line 2
    invoke-virtual {p0, p1}, Ly1/s;->o(I)Ly1/s;

    move-result-object p0

    .line 3
    iget-object p0, p0, Ly1/s;->d:Ljava/util/Calendar;

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    return-wide p0
.end method

.method public d(Landroidx/recyclerview/widget/RecyclerView$a0;I)V
    .locals 3

    check-cast p1, Ly1/v$a;

    .line 1
    iget-object v0, p0, Ly1/v;->d:Ly1/a;

    .line 2
    iget-object v0, v0, Ly1/a;->d:Ly1/s;

    .line 3
    invoke-virtual {v0, p2}, Ly1/s;->o(I)Ly1/s;

    move-result-object p2

    iget-object v0, p1, Ly1/v$a;->t:Landroid/widget/TextView;

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$a0;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p2, v1}, Ly1/s;->n(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p1, Ly1/v$a;->u:Lcom/google/android/material/datepicker/MaterialCalendarGridView;

    const v0, 0x7f090121

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/datepicker/MaterialCalendarGridView;

    invoke-virtual {p1}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->a()Ly1/t;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->a()Ly1/t;

    move-result-object v0

    iget-object v0, v0, Ly1/t;->d:Ly1/s;

    invoke-virtual {p2, v0}, Ly1/s;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/widget/GridView;->invalidate()V

    invoke-virtual {p1}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->a()Ly1/t;

    move-result-object p2

    .line 4
    iget-object v0, p2, Ly1/t;->f:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p2, p1, v1, v2}, Ly1/t;->f(Lcom/google/android/material/datepicker/MaterialCalendarGridView;J)V

    goto :goto_0

    :cond_0
    iget-object v0, p2, Ly1/t;->e:Ly1/d;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ly1/d;->i()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p2, p1, v1, v2}, Ly1/t;->f(Lcom/google/android/material/datepicker/MaterialCalendarGridView;J)V

    goto :goto_1

    :cond_1
    iget-object v0, p2, Ly1/t;->e:Ly1/d;

    invoke-interface {v0}, Ly1/d;->i()Ljava/util/Collection;

    move-result-object v0

    iput-object v0, p2, Ly1/t;->f:Ljava/util/Collection;

    goto :goto_2

    .line 5
    :cond_2
    new-instance v0, Ly1/t;

    iget-object v1, p0, Ly1/v;->e:Ly1/d;

    iget-object v2, p0, Ly1/v;->d:Ly1/a;

    invoke-direct {v0, p2, v1, v2}, Ly1/t;-><init>(Ly1/s;Ly1/d;Ly1/a;)V

    iget p2, p2, Ly1/s;->g:I

    invoke-virtual {p1, p2}, Landroid/widget/GridView;->setNumColumns(I)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_3
    :goto_2
    new-instance p2, Ly1/u;

    invoke-direct {p2, p0, p1}, Ly1/u;-><init>(Ly1/v;Lcom/google/android/material/datepicker/MaterialCalendarGridView;)V

    invoke-virtual {p1, p2}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method public e(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$a0;
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0050

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ly1/o;->k0(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Landroidx/recyclerview/widget/RecyclerView$n;

    const/4 v0, -0x1

    iget p0, p0, Ly1/v;->g:I

    invoke-direct {p1, v0, p0}, Landroidx/recyclerview/widget/RecyclerView$n;-><init>(II)V

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Ly1/v$a;

    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Ly1/v$a;-><init>(Landroid/widget/LinearLayout;Z)V

    goto :goto_0

    :cond_0
    new-instance p0, Ly1/v$a;

    invoke-direct {p0, p2, v1}, Ly1/v$a;-><init>(Landroid/widget/LinearLayout;Z)V

    :goto_0
    return-object p0
.end method

.method public g(I)Ly1/s;
    .locals 0

    iget-object p0, p0, Ly1/v;->d:Ly1/a;

    .line 1
    iget-object p0, p0, Ly1/a;->d:Ly1/s;

    .line 2
    invoke-virtual {p0, p1}, Ly1/s;->o(I)Ly1/s;

    move-result-object p0

    return-object p0
.end method

.method public h(Ly1/s;)I
    .locals 0

    iget-object p0, p0, Ly1/v;->d:Ly1/a;

    .line 1
    iget-object p0, p0, Ly1/a;->d:Ly1/s;

    .line 2
    invoke-virtual {p0, p1}, Ly1/s;->p(Ly1/s;)I

    move-result p0

    return p0
.end method
