.class public Ly1/b0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ly1/c0;


# direct methods
.method public constructor <init>(Ly1/c0;I)V
    .locals 0

    iput-object p1, p0, Ly1/b0;->e:Ly1/c0;

    iput p2, p0, Ly1/b0;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget p1, p0, Ly1/b0;->d:I

    iget-object v0, p0, Ly1/b0;->e:Ly1/c0;

    .line 1
    iget-object v0, v0, Ly1/c0;->c:Ly1/g;

    .line 2
    iget-object v0, v0, Ly1/g;->c0:Ly1/s;

    .line 3
    iget v0, v0, Ly1/s;->e:I

    invoke-static {p1, v0}, Ly1/s;->k(II)Ly1/s;

    move-result-object p1

    iget-object v0, p0, Ly1/b0;->e:Ly1/c0;

    .line 4
    iget-object v0, v0, Ly1/c0;->c:Ly1/g;

    .line 5
    iget-object v0, v0, Ly1/g;->b0:Ly1/a;

    .line 6
    iget-object v1, v0, Ly1/a;->d:Ly1/s;

    invoke-virtual {p1, v1}, Ly1/s;->j(Ly1/s;)I

    move-result v1

    if-gez v1, :cond_0

    iget-object p1, v0, Ly1/a;->d:Ly1/s;

    goto :goto_0

    :cond_0
    iget-object v1, v0, Ly1/a;->e:Ly1/s;

    invoke-virtual {p1, v1}, Ly1/s;->j(Ly1/s;)I

    move-result v1

    if-lez v1, :cond_1

    iget-object p1, v0, Ly1/a;->e:Ly1/s;

    .line 7
    :cond_1
    :goto_0
    iget-object v0, p0, Ly1/b0;->e:Ly1/c0;

    .line 8
    iget-object v0, v0, Ly1/c0;->c:Ly1/g;

    .line 9
    invoke-virtual {v0, p1}, Ly1/g;->h0(Ly1/s;)V

    iget-object p0, p0, Ly1/b0;->e:Ly1/c0;

    .line 10
    iget-object p0, p0, Ly1/c0;->c:Ly1/g;

    const/4 p1, 0x1

    .line 11
    invoke-virtual {p0, p1}, Ly1/g;->i0(I)V

    return-void
.end method
