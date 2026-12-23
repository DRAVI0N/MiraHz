.class public Ly1/c0;
.super Landroidx/recyclerview/widget/RecyclerView$e;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ly1/c0$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$e<",
        "Ly1/c0$a;",
        ">;"
    }
.end annotation


# instance fields
.field public final c:Ly1/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ly1/g<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ly1/g;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ly1/g<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$e;-><init>()V

    iput-object p1, p0, Ly1/c0;->c:Ly1/g;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 0

    iget-object p0, p0, Ly1/c0;->c:Ly1/g;

    .line 1
    iget-object p0, p0, Ly1/g;->b0:Ly1/a;

    .line 2
    iget p0, p0, Ly1/a;->h:I

    return p0
.end method

.method public d(Landroidx/recyclerview/widget/RecyclerView$a0;I)V
    .locals 7

    check-cast p1, Ly1/c0$a;

    .line 1
    iget-object v0, p0, Ly1/c0;->c:Ly1/g;

    .line 2
    iget-object v0, v0, Ly1/g;->b0:Ly1/a;

    .line 3
    iget-object v0, v0, Ly1/a;->d:Ly1/s;

    .line 4
    iget v0, v0, Ly1/s;->f:I

    add-int/2addr v0, p2

    .line 5
    iget-object p2, p1, Ly1/c0$a;->t:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p2

    const v1, 0x7f10009d

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object v1, p1, Ly1/c0$a;->t:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "%d"

    invoke-static {v2, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p1, Ly1/c0$a;->t:Landroid/widget/TextView;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v6

    invoke-static {p2, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Ly1/c0;->c:Ly1/g;

    .line 6
    iget-object p2, p2, Ly1/g;->e0:Ly1/c;

    .line 7
    invoke-static {}, Ly1/a0;->d()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v2, v0, :cond_0

    iget-object v2, p2, Ly1/c;->f:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v2, p2, Ly1/c;->d:Ljava/lang/Object;

    :goto_0
    check-cast v2, Ly1/b;

    iget-object v4, p0, Ly1/c0;->c:Ly1/g;

    .line 8
    iget-object v4, v4, Ly1/g;->a0:Ly1/d;

    .line 9
    invoke-interface {v4}, Ly1/d;->i()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v5

    if-ne v5, v0, :cond_1

    iget-object v2, p2, Ly1/c;->e:Ljava/lang/Object;

    check-cast v2, Ly1/b;

    goto :goto_1

    :cond_2
    iget-object p2, p1, Ly1/c0$a;->t:Landroid/widget/TextView;

    invoke-virtual {v2, p2}, Ly1/b;->b(Landroid/widget/TextView;)V

    iget-object p1, p1, Ly1/c0$a;->t:Landroid/widget/TextView;

    .line 10
    new-instance p2, Ly1/b0;

    invoke-direct {p2, p0, v0}, Ly1/b0;-><init>(Ly1/c0;I)V

    .line 11
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public e(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$a0;
    .locals 1

    .line 1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const p2, 0x7f0c0054

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    new-instance p1, Ly1/c0$a;

    invoke-direct {p1, p0}, Ly1/c0$a;-><init>(Landroid/widget/TextView;)V

    return-object p1
.end method

.method public g(I)I
    .locals 0

    iget-object p0, p0, Ly1/c0;->c:Ly1/g;

    .line 1
    iget-object p0, p0, Ly1/g;->b0:Ly1/a;

    .line 2
    iget-object p0, p0, Ly1/a;->d:Ly1/s;

    .line 3
    iget p0, p0, Ly1/s;->f:I

    sub-int/2addr p1, p0

    return p1
.end method
