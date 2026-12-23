.class public Lb1/f$a;
.super Ll0/a;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb1/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lb1/f;


# direct methods
.method public constructor <init>(Lb1/f;)V
    .locals 0

    iput-object p1, p0, Lb1/f$a;->d:Lb1/f;

    invoke-direct {p0}, Ll0/a;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Landroid/view/View;Lm0/b;)V
    .locals 1

    iget-object v0, p0, Lb1/f$a;->d:Lb1/f;

    iget-object v0, v0, Lb1/f;->g:Ll0/a;

    invoke-virtual {v0, p1, p2}, Ll0/a;->d(Landroid/view/View;Lm0/b;)V

    iget-object v0, p0, Lb1/f$a;->d:Lb1/f;

    iget-object v0, v0, Lb1/f;->f:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->K(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$a0;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$a0;->e()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    .line 2
    :goto_0
    iget-object p0, p0, Lb1/f$a;->d:Lb1/f;

    iget-object p0, p0, Lb1/f;->f:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$e;

    move-result-object p0

    instance-of v0, p0, Landroidx/preference/c;

    if-nez v0, :cond_1

    return-void

    :cond_1
    check-cast p0, Landroidx/preference/c;

    invoke-virtual {p0, p1}, Landroidx/preference/c;->i(I)Landroidx/preference/Preference;

    move-result-object p0

    if-nez p0, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0, p2}, Landroidx/preference/Preference;->t(Lm0/b;)V

    return-void
.end method

.method public g(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 0

    iget-object p0, p0, Lb1/f$a;->d:Lb1/f;

    iget-object p0, p0, Lb1/f;->g:Ll0/a;

    invoke-virtual {p0, p1, p2, p3}, Ll0/a;->g(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method
