.class public Ly1/u;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic d:Lcom/google/android/material/datepicker/MaterialCalendarGridView;

.field public final synthetic e:Ly1/v;


# direct methods
.method public constructor <init>(Ly1/v;Lcom/google/android/material/datepicker/MaterialCalendarGridView;)V
    .locals 0

    iput-object p1, p0, Ly1/u;->e:Ly1/v;

    iput-object p2, p0, Ly1/u;->d:Lcom/google/android/material/datepicker/MaterialCalendarGridView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget-object p1, p0, Ly1/u;->d:Lcom/google/android/material/datepicker/MaterialCalendarGridView;

    invoke-virtual {p1}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->a()Ly1/t;

    move-result-object p1

    .line 1
    invoke-virtual {p1}, Ly1/t;->b()I

    move-result p2

    if-lt p3, p2, :cond_0

    invoke-virtual {p1}, Ly1/t;->d()I

    move-result p1

    if-gt p3, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 2
    iget-object p1, p0, Ly1/u;->e:Ly1/v;

    .line 3
    iget-object p1, p1, Ly1/v;->f:Ly1/g$e;

    .line 4
    iget-object p0, p0, Ly1/u;->d:Lcom/google/android/material/datepicker/MaterialCalendarGridView;

    invoke-virtual {p0}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->a()Ly1/t;

    move-result-object p0

    invoke-virtual {p0, p3}, Ly1/t;->c(I)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    check-cast p1, Ly1/g$d;

    .line 5
    iget-object p0, p1, Ly1/g$d;->a:Ly1/g;

    .line 6
    iget-object p0, p0, Ly1/g;->b0:Ly1/a;

    .line 7
    iget-object p0, p0, Ly1/a;->f:Ly1/a$c;

    .line 8
    invoke-interface {p0, p2, p3}, Ly1/a$c;->f(J)Z

    move-result p0

    if-eqz p0, :cond_2

    iget-object p0, p1, Ly1/g$d;->a:Ly1/g;

    .line 9
    iget-object p0, p0, Ly1/g;->a0:Ly1/d;

    .line 10
    invoke-interface {p0, p2, p3}, Ly1/d;->h(J)V

    iget-object p0, p1, Ly1/g$d;->a:Ly1/g;

    iget-object p0, p0, Ly1/x;->Y:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ly1/w;

    iget-object p3, p1, Ly1/g$d;->a:Ly1/g;

    .line 11
    iget-object p3, p3, Ly1/g;->a0:Ly1/d;

    .line 12
    invoke-interface {p3}, Ly1/d;->a()Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p3}, Ly1/w;->a(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    iget-object p0, p1, Ly1/g$d;->a:Ly1/g;

    .line 13
    iget-object p0, p0, Ly1/g;->g0:Landroidx/recyclerview/widget/RecyclerView;

    .line 14
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$e;

    move-result-object p0

    .line 15
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$e;->a:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$f;->b()V

    .line 16
    iget-object p0, p1, Ly1/g$d;->a:Ly1/g;

    .line 17
    iget-object p0, p0, Ly1/g;->f0:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p0, :cond_2

    .line 18
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$e;

    move-result-object p0

    .line 19
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$e;->a:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$f;->b()V

    :cond_2
    return-void
.end method
