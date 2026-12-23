.class public Ly1/p;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic d:Ly1/o;


# direct methods
.method public constructor <init>(Ly1/o;)V
    .locals 0

    iput-object p1, p0, Ly1/p;->d:Ly1/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Ly1/p;->d:Ly1/o;

    .line 1
    iget-object v0, p1, Ly1/o;->E0:Landroid/widget/Button;

    .line 2
    iget-object p1, p1, Ly1/o;->t0:Ly1/d;

    .line 3
    invoke-interface {p1}, Ly1/d;->g()Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object p1, p0, Ly1/p;->d:Ly1/o;

    .line 4
    iget-object p1, p1, Ly1/o;->C0:Lcom/google/android/material/internal/CheckableImageButton;

    .line 5
    invoke-virtual {p1}, Lcom/google/android/material/internal/CheckableImageButton;->toggle()V

    iget-object p1, p0, Ly1/p;->d:Ly1/o;

    .line 6
    iget-object v0, p1, Ly1/o;->C0:Lcom/google/android/material/internal/CheckableImageButton;

    .line 7
    invoke-virtual {p1, v0}, Ly1/o;->o0(Lcom/google/android/material/internal/CheckableImageButton;)V

    .line 8
    iget-object p0, p0, Ly1/p;->d:Ly1/o;

    .line 9
    invoke-virtual {p0}, Ly1/o;->m0()V

    return-void
.end method
