.class public Ly1/j;
.super Landroidx/recyclerview/widget/RecyclerView$q;
.source ""


# instance fields
.field public final synthetic a:Ly1/v;

.field public final synthetic b:Lcom/google/android/material/button/MaterialButton;

.field public final synthetic c:Ly1/g;


# direct methods
.method public constructor <init>(Ly1/g;Ly1/v;Lcom/google/android/material/button/MaterialButton;)V
    .locals 0

    iput-object p1, p0, Ly1/j;->c:Ly1/g;

    iput-object p2, p0, Ly1/j;->a:Ly1/v;

    iput-object p3, p0, Ly1/j;->b:Lcom/google/android/material/button/MaterialButton;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$q;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    if-nez p2, :cond_0

    iget-object p0, p0, Ly1/j;->b:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public b(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    iget-object p1, p0, Ly1/j;->c:Ly1/g;

    invoke-virtual {p1}, Ly1/g;->f0()Landroidx/recyclerview/widget/LinearLayoutManager;

    move-result-object p1

    if-gez p2, :cond_0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->U0()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->W0()I

    move-result p1

    :goto_0
    iget-object p2, p0, Ly1/j;->c:Ly1/g;

    iget-object p3, p0, Ly1/j;->a:Ly1/v;

    invoke-virtual {p3, p1}, Ly1/v;->g(I)Ly1/s;

    move-result-object p3

    .line 1
    iput-object p3, p2, Ly1/g;->c0:Ly1/s;

    .line 2
    iget-object p2, p0, Ly1/j;->b:Lcom/google/android/material/button/MaterialButton;

    iget-object p0, p0, Ly1/j;->a:Ly1/v;

    .line 3
    iget-object p3, p0, Ly1/v;->d:Ly1/a;

    .line 4
    iget-object p3, p3, Ly1/a;->d:Ly1/s;

    .line 5
    invoke-virtual {p3, p1}, Ly1/s;->o(I)Ly1/s;

    move-result-object p1

    .line 6
    iget-object p0, p0, Ly1/v;->c:Landroid/content/Context;

    invoke-virtual {p1, p0}, Ly1/s;->n(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 7
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
