.class public Landroidx/fragment/app/l$c;
.super Landroidx/fragment/app/l$d;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/fragment/app/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final h:Landroidx/fragment/app/k;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/l$d$c;Landroidx/fragment/app/l$d$b;Landroidx/fragment/app/k;Lh0/b;)V
    .locals 1

    .line 1
    iget-object v0, p3, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 2
    invoke-direct {p0, p1, p2, v0, p4}, Landroidx/fragment/app/l$d;-><init>(Landroidx/fragment/app/l$d$c;Landroidx/fragment/app/l$d$b;Lw0/f;Lh0/b;)V

    iput-object p3, p0, Landroidx/fragment/app/l$c;->h:Landroidx/fragment/app/k;

    return-void
.end method


# virtual methods
.method public b()V
    .locals 0

    invoke-super {p0}, Landroidx/fragment/app/l$d;->b()V

    iget-object p0, p0, Landroidx/fragment/app/l$c;->h:Landroidx/fragment/app/k;

    invoke-virtual {p0}, Landroidx/fragment/app/k;->k()V

    return-void
.end method

.method public d()V
    .locals 6

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/l$d;->b:Landroidx/fragment/app/l$d$b;

    .line 2
    sget-object v1, Landroidx/fragment/app/l$d$b;->e:Landroidx/fragment/app/l$d$b;

    const-string v2, " for Fragment "

    const-string v3, "FragmentManager"

    const/4 v4, 0x2

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Landroidx/fragment/app/l$c;->h:Landroidx/fragment/app/k;

    .line 3
    iget-object v0, v0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 4
    iget-object v1, v0, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 5
    invoke-virtual {v0}, Lw0/f;->f()Lw0/f$b;

    move-result-object v5

    iput-object v1, v5, Lw0/f$b;->m:Landroid/view/View;

    .line 6
    invoke-static {v4}, Lw0/q;->K(I)Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "requestFocus: Saved focused view "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    :cond_0
    iget-object v1, p0, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 8
    invoke-virtual {v1}, Lw0/f;->V()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    iget-object p0, p0, Landroidx/fragment/app/l$c;->h:Landroidx/fragment/app/k;

    invoke-virtual {p0}, Landroidx/fragment/app/k;->b()V

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result p0

    cmpl-float p0, p0, v3

    if-nez p0, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x4

    invoke-virtual {v1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 9
    :cond_2
    iget-object p0, v0, Lw0/f;->L:Lw0/f$b;

    if-nez p0, :cond_3

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_3
    iget p0, p0, Lw0/f$b;->l:F

    .line 10
    :goto_0
    invoke-virtual {v1, p0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1

    :cond_4
    sget-object v1, Landroidx/fragment/app/l$d$b;->f:Landroidx/fragment/app/l$d$b;

    if-ne v0, v1, :cond_6

    iget-object p0, p0, Landroidx/fragment/app/l$c;->h:Landroidx/fragment/app/k;

    .line 11
    iget-object p0, p0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 12
    invoke-virtual {p0}, Lw0/f;->V()Landroid/view/View;

    move-result-object v0

    invoke-static {v4}, Lw0/q;->K(I)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "Clearing focus "

    invoke-static {v1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " on view "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    :cond_6
    :goto_1
    return-void
.end method
