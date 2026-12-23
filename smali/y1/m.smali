.class public Ly1/m;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic d:Ly1/v;

.field public final synthetic e:Ly1/g;


# direct methods
.method public constructor <init>(Ly1/g;Ly1/v;)V
    .locals 0

    iput-object p1, p0, Ly1/m;->e:Ly1/g;

    iput-object p2, p0, Ly1/m;->d:Ly1/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Ly1/m;->e:Ly1/g;

    invoke-virtual {p1}, Ly1/g;->f0()Landroidx/recyclerview/widget/LinearLayoutManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->W0()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_0

    iget-object v0, p0, Ly1/m;->e:Ly1/g;

    iget-object p0, p0, Ly1/m;->d:Ly1/v;

    invoke-virtual {p0, p1}, Ly1/v;->g(I)Ly1/s;

    move-result-object p0

    invoke-virtual {v0, p0}, Ly1/g;->h0(Ly1/s;)V

    :cond_0
    return-void
.end method
