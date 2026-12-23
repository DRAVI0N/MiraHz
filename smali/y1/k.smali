.class public Ly1/k;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic d:Ly1/g;


# direct methods
.method public constructor <init>(Ly1/g;)V
    .locals 0

    iput-object p1, p0, Ly1/k;->d:Ly1/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p0, p0, Ly1/k;->d:Ly1/g;

    .line 1
    iget p1, p0, Ly1/g;->d0:I

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    invoke-virtual {p0, v0}, Ly1/g;->i0(I)V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    invoke-virtual {p0, v1}, Ly1/g;->i0(I)V

    :cond_1
    :goto_0
    return-void
.end method
