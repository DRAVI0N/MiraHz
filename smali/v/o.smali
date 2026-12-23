.class public Lv/o;
.super Lv/q;
.source ""


# instance fields
.field public k:Lv/g;

.field public l:Lv/h;


# direct methods
.method public constructor <init>(Lu/e;)V
    .locals 2

    invoke-direct {p0, p1}, Lv/q;-><init>(Lu/e;)V

    new-instance p1, Lv/g;

    invoke-direct {p1, p0}, Lv/g;-><init>(Lv/q;)V

    iput-object p1, p0, Lv/o;->k:Lv/g;

    const/4 v0, 0x0

    iput-object v0, p0, Lv/o;->l:Lv/h;

    iget-object v0, p0, Lv/q;->h:Lv/g;

    sget-object v1, Lv/g$a;->i:Lv/g$a;

    iput-object v1, v0, Lv/g;->e:Lv/g$a;

    iget-object v0, p0, Lv/q;->i:Lv/g;

    sget-object v1, Lv/g$a;->j:Lv/g$a;

    iput-object v1, v0, Lv/g;->e:Lv/g$a;

    sget-object v0, Lv/g$a;->k:Lv/g$a;

    iput-object v0, p1, Lv/g;->e:Lv/g$a;

    const/4 p1, 0x1

    iput p1, p0, Lv/q;->f:I

    return-void
.end method


# virtual methods
.method public a(Lv/d;)V
    .locals 8

    iget p1, p0, Lv/q;->j:I

    invoke-static {p1}, Ls/i;->a(I)I

    move-result p1

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eq p1, v0, :cond_d

    iget-object p1, p0, Lv/q;->e:Lv/h;

    iget-boolean v2, p1, Lv/g;->c:Z

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    iget-boolean v2, p1, Lv/g;->j:Z

    if-nez v2, :cond_4

    iget v2, p0, Lv/q;->d:I

    if-ne v2, v0, :cond_4

    iget-object v2, p0, Lv/q;->b:Lu/e;

    iget v5, v2, Lu/e;->r:I

    const/4 v6, 0x2

    if-eq v5, v6, :cond_3

    if-eq v5, v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v5, v2, Lu/e;->d:Lv/m;

    iget-object v5, v5, Lv/q;->e:Lv/h;

    iget-boolean v6, v5, Lv/g;->j:Z

    if-eqz v6, :cond_4

    .line 1
    iget v6, v2, Lu/e;->Y:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_2

    if-eqz v6, :cond_1

    if-eq v6, v1, :cond_2

    move v2, v4

    goto :goto_1

    .line 2
    :cond_1
    iget v5, v5, Lv/g;->g:I

    int-to-float v5, v5

    .line 3
    iget v2, v2, Lu/e;->X:F

    mul-float/2addr v5, v2

    goto :goto_0

    .line 4
    :cond_2
    iget v5, v5, Lv/g;->g:I

    int-to-float v5, v5

    .line 5
    iget v2, v2, Lu/e;->X:F

    div-float/2addr v5, v2

    goto :goto_0

    .line 6
    :cond_3
    iget-object v5, v2, Lu/e;->U:Lu/e;

    if-eqz v5, :cond_4

    .line 7
    iget-object v5, v5, Lu/e;->e:Lv/o;

    iget-object v5, v5, Lv/q;->e:Lv/h;

    iget-boolean v6, v5, Lv/g;->j:Z

    if-eqz v6, :cond_4

    iget v2, v2, Lu/e;->y:F

    iget v5, v5, Lv/g;->g:I

    int-to-float v5, v5

    mul-float/2addr v5, v2

    :goto_0
    add-float/2addr v5, v3

    float-to-int v2, v5

    :goto_1
    invoke-virtual {p1, v2}, Lv/h;->c(I)V

    :cond_4
    :goto_2
    iget-object p1, p0, Lv/q;->h:Lv/g;

    iget-boolean v2, p1, Lv/g;->c:Z

    if-eqz v2, :cond_c

    iget-object v2, p0, Lv/q;->i:Lv/g;

    iget-boolean v5, v2, Lv/g;->c:Z

    if-nez v5, :cond_5

    goto/16 :goto_5

    :cond_5
    iget-boolean p1, p1, Lv/g;->j:Z

    if-eqz p1, :cond_6

    iget-boolean p1, v2, Lv/g;->j:Z

    if-eqz p1, :cond_6

    iget-object p1, p0, Lv/q;->e:Lv/h;

    iget-boolean p1, p1, Lv/g;->j:Z

    if-eqz p1, :cond_6

    return-void

    :cond_6
    iget-object p1, p0, Lv/q;->e:Lv/h;

    iget-boolean p1, p1, Lv/g;->j:Z

    if-nez p1, :cond_7

    iget p1, p0, Lv/q;->d:I

    if-ne p1, v0, :cond_7

    iget-object p1, p0, Lv/q;->b:Lu/e;

    iget v2, p1, Lu/e;->q:I

    if-nez v2, :cond_7

    invoke-virtual {p1}, Lu/e;->y()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lv/q;->h:Lv/g;

    iget-object p1, p1, Lv/g;->l:Ljava/util/List;

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv/g;

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v0, v0, Lv/g;->l:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/g;

    iget p1, p1, Lv/g;->g:I

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iget v2, v1, Lv/g;->f:I

    add-int/2addr p1, v2

    iget v0, v0, Lv/g;->g:I

    iget-object v2, p0, Lv/q;->i:Lv/g;

    iget v2, v2, Lv/g;->f:I

    add-int/2addr v0, v2

    sub-int v2, v0, p1

    invoke-virtual {v1, p1}, Lv/g;->c(I)V

    iget-object p1, p0, Lv/q;->i:Lv/g;

    invoke-virtual {p1, v0}, Lv/g;->c(I)V

    iget-object p0, p0, Lv/q;->e:Lv/h;

    invoke-virtual {p0, v2}, Lv/h;->c(I)V

    return-void

    :cond_7
    iget-object p1, p0, Lv/q;->e:Lv/h;

    iget-boolean p1, p1, Lv/g;->j:Z

    if-nez p1, :cond_9

    iget p1, p0, Lv/q;->d:I

    if-ne p1, v0, :cond_9

    iget p1, p0, Lv/q;->a:I

    if-ne p1, v1, :cond_9

    iget-object p1, p0, Lv/q;->h:Lv/g;

    iget-object p1, p1, Lv/g;->l:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_9

    iget-object p1, p0, Lv/q;->i:Lv/g;

    iget-object p1, p1, Lv/g;->l:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_9

    iget-object p1, p0, Lv/q;->h:Lv/g;

    iget-object p1, p1, Lv/g;->l:Ljava/util/List;

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv/g;

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v0, v0, Lv/g;->l:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/g;

    iget p1, p1, Lv/g;->g:I

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iget v1, v1, Lv/g;->f:I

    add-int/2addr p1, v1

    iget v0, v0, Lv/g;->g:I

    iget-object v1, p0, Lv/q;->i:Lv/g;

    iget v1, v1, Lv/g;->f:I

    add-int/2addr v0, v1

    sub-int/2addr v0, p1

    iget-object p1, p0, Lv/q;->e:Lv/h;

    iget v1, p1, Lv/h;->m:I

    if-ge v0, v1, :cond_8

    invoke-virtual {p1, v0}, Lv/h;->c(I)V

    goto :goto_3

    :cond_8
    invoke-virtual {p1, v1}, Lv/h;->c(I)V

    :cond_9
    :goto_3
    iget-object p1, p0, Lv/q;->e:Lv/h;

    iget-boolean p1, p1, Lv/g;->j:Z

    if-nez p1, :cond_a

    return-void

    :cond_a
    iget-object p1, p0, Lv/q;->h:Lv/g;

    iget-object p1, p1, Lv/g;->l:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_c

    iget-object p1, p0, Lv/q;->i:Lv/g;

    iget-object p1, p1, Lv/g;->l:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_c

    iget-object p1, p0, Lv/q;->h:Lv/g;

    iget-object p1, p1, Lv/g;->l:Ljava/util/List;

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv/g;

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v0, v0, Lv/g;->l:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/g;

    iget v1, p1, Lv/g;->g:I

    iget-object v2, p0, Lv/q;->h:Lv/g;

    iget v4, v2, Lv/g;->f:I

    add-int/2addr v4, v1

    iget v5, v0, Lv/g;->g:I

    iget-object v6, p0, Lv/q;->i:Lv/g;

    iget v6, v6, Lv/g;->f:I

    add-int/2addr v6, v5

    iget-object v7, p0, Lv/q;->b:Lu/e;

    .line 8
    iget v7, v7, Lu/e;->f0:F

    if-ne p1, v0, :cond_b

    move v7, v3

    goto :goto_4

    :cond_b
    move v1, v4

    move v5, v6

    :goto_4
    sub-int/2addr v5, v1

    .line 9
    iget-object p1, p0, Lv/q;->e:Lv/h;

    iget p1, p1, Lv/g;->g:I

    sub-int/2addr v5, p1

    int-to-float p1, v1

    add-float/2addr p1, v3

    int-to-float v0, v5

    mul-float/2addr v0, v7

    add-float/2addr v0, p1

    float-to-int p1, v0

    invoke-virtual {v2, p1}, Lv/g;->c(I)V

    iget-object p1, p0, Lv/q;->i:Lv/g;

    iget-object v0, p0, Lv/q;->h:Lv/g;

    iget v0, v0, Lv/g;->g:I

    iget-object p0, p0, Lv/q;->e:Lv/h;

    iget p0, p0, Lv/g;->g:I

    add-int/2addr v0, p0

    invoke-virtual {p1, v0}, Lv/g;->c(I)V

    :cond_c
    :goto_5
    return-void

    :cond_d
    iget-object p1, p0, Lv/q;->b:Lu/e;

    iget-object v0, p1, Lu/e;->J:Lu/d;

    iget-object p1, p1, Lu/e;->L:Lu/d;

    invoke-virtual {p0, v0, p1, v1}, Lv/q;->l(Lu/d;Lu/d;I)V

    return-void
.end method

.method public d()V
    .locals 9

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-boolean v1, v0, Lu/e;->a:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lv/q;->e:Lv/h;

    invoke-virtual {v0}, Lu/e;->l()I

    move-result v0

    invoke-virtual {v1, v0}, Lv/h;->c(I)V

    :cond_0
    iget-object v0, p0, Lv/q;->e:Lv/h;

    iget-boolean v0, v0, Lv/g;->j:Z

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-nez v0, :cond_3

    iget-object v0, p0, Lv/q;->b:Lu/e;

    invoke-virtual {v0}, Lu/e;->q()I

    move-result v0

    iput v0, p0, Lv/q;->d:I

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 1
    iget-boolean v0, v0, Lu/e;->D:Z

    if-eqz v0, :cond_1

    .line 2
    new-instance v0, Lv/a;

    invoke-direct {v0, p0}, Lv/a;-><init>(Lv/q;)V

    iput-object v0, p0, Lv/o;->l:Lv/h;

    :cond_1
    iget v0, p0, Lv/q;->d:I

    if-eq v0, v1, :cond_4

    if-ne v0, v3, :cond_2

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 3
    iget-object v0, v0, Lu/e;->U:Lu/e;

    if-eqz v0, :cond_2

    .line 4
    invoke-virtual {v0}, Lu/e;->q()I

    move-result v4

    if-ne v4, v2, :cond_2

    invoke-virtual {v0}, Lu/e;->l()I

    move-result v1

    iget-object v2, p0, Lv/q;->b:Lu/e;

    iget-object v2, v2, Lu/e;->J:Lu/d;

    invoke-virtual {v2}, Lu/d;->d()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lv/q;->b:Lu/e;

    iget-object v2, v2, Lu/e;->L:Lu/d;

    invoke-virtual {v2}, Lu/d;->d()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lv/q;->h:Lv/g;

    iget-object v3, v0, Lu/e;->e:Lv/o;

    iget-object v3, v3, Lv/q;->h:Lv/g;

    iget-object v4, p0, Lv/q;->b:Lu/e;

    iget-object v4, v4, Lu/e;->J:Lu/d;

    invoke-virtual {v4}, Lu/d;->d()I

    move-result v4

    invoke-virtual {p0, v2, v3, v4}, Lv/q;->b(Lv/g;Lv/g;I)V

    iget-object v2, p0, Lv/q;->i:Lv/g;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    iget-object v3, p0, Lv/q;->b:Lu/e;

    iget-object v3, v3, Lu/e;->L:Lu/d;

    invoke-virtual {v3}, Lu/d;->d()I

    move-result v3

    neg-int v3, v3

    invoke-virtual {p0, v2, v0, v3}, Lv/q;->b(Lv/g;Lv/g;I)V

    iget-object p0, p0, Lv/q;->e:Lv/h;

    invoke-virtual {p0, v1}, Lv/h;->c(I)V

    return-void

    :cond_2
    iget v0, p0, Lv/q;->d:I

    if-ne v0, v2, :cond_4

    iget-object v0, p0, Lv/q;->e:Lv/h;

    iget-object v4, p0, Lv/q;->b:Lu/e;

    invoke-virtual {v4}, Lu/e;->l()I

    move-result v4

    invoke-virtual {v0, v4}, Lv/h;->c(I)V

    goto :goto_0

    :cond_3
    iget v0, p0, Lv/q;->d:I

    if-ne v0, v3, :cond_4

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 5
    iget-object v0, v0, Lu/e;->U:Lu/e;

    if-eqz v0, :cond_4

    .line 6
    invoke-virtual {v0}, Lu/e;->q()I

    move-result v4

    if-ne v4, v2, :cond_4

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iget-object v2, v0, Lu/e;->e:Lv/o;

    iget-object v2, v2, Lv/q;->h:Lv/g;

    iget-object v3, p0, Lv/q;->b:Lu/e;

    iget-object v3, v3, Lu/e;->J:Lu/d;

    invoke-virtual {v3}, Lu/d;->d()I

    move-result v3

    invoke-virtual {p0, v1, v2, v3}, Lv/q;->b(Lv/g;Lv/g;I)V

    iget-object v1, p0, Lv/q;->i:Lv/g;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    iget-object v2, p0, Lv/q;->b:Lu/e;

    iget-object v2, v2, Lu/e;->L:Lu/d;

    invoke-virtual {v2}, Lu/d;->d()I

    move-result v2

    neg-int v2, v2

    invoke-virtual {p0, v1, v0, v2}, Lv/q;->b(Lv/g;Lv/g;I)V

    return-void

    :cond_4
    :goto_0
    iget-object v0, p0, Lv/q;->e:Lv/h;

    iget-boolean v4, v0, Lv/g;->j:Z

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-eqz v4, :cond_d

    iget-object v7, p0, Lv/q;->b:Lu/e;

    iget-boolean v8, v7, Lu/e;->a:Z

    if-eqz v8, :cond_d

    iget-object v0, v7, Lu/e;->Q:[Lu/d;

    aget-object v4, v0, v6

    iget-object v4, v4, Lu/d;->f:Lu/d;

    if-eqz v4, :cond_8

    aget-object v4, v0, v1

    iget-object v4, v4, Lu/d;->f:Lu/d;

    if-eqz v4, :cond_8

    invoke-virtual {v7}, Lu/e;->y()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lv/q;->h:Lv/g;

    iget-object v2, p0, Lv/q;->b:Lu/e;

    iget-object v2, v2, Lu/e;->Q:[Lu/d;

    aget-object v2, v2, v6

    invoke-virtual {v2}, Lu/d;->d()I

    move-result v2

    iput v2, v0, Lv/g;->f:I

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v2, p0, Lv/q;->b:Lu/e;

    iget-object v2, v2, Lu/e;->Q:[Lu/d;

    aget-object v1, v2, v1

    invoke-virtual {v1}, Lu/d;->d()I

    move-result v1

    neg-int v1, v1

    iput v1, v0, Lv/g;->f:I

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->Q:[Lu/d;

    aget-object v0, v0, v6

    invoke-virtual {p0, v0}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v3, p0, Lv/q;->h:Lv/g;

    iget-object v4, p0, Lv/q;->b:Lu/e;

    iget-object v4, v4, Lu/e;->Q:[Lu/d;

    aget-object v4, v4, v6

    invoke-virtual {v4}, Lu/d;->d()I

    move-result v4

    .line 7
    iget-object v5, v3, Lv/g;->l:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput v4, v3, Lv/g;->f:I

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8
    :cond_6
    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->Q:[Lu/d;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v3, p0, Lv/q;->i:Lv/g;

    iget-object v4, p0, Lv/q;->b:Lu/e;

    iget-object v4, v4, Lu/e;->Q:[Lu/d;

    aget-object v1, v4, v1

    invoke-virtual {v1}, Lu/d;->d()I

    move-result v1

    neg-int v1, v1

    .line 9
    iget-object v4, v3, Lv/g;->l:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput v1, v3, Lv/g;->f:I

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 10
    :cond_7
    iget-object v0, p0, Lv/q;->h:Lv/g;

    iput-boolean v2, v0, Lv/g;->b:Z

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iput-boolean v2, v0, Lv/g;->b:Z

    :goto_1
    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 11
    iget-boolean v1, v0, Lu/e;->D:Z

    if-eqz v1, :cond_1e

    goto :goto_2

    .line 12
    :cond_8
    aget-object v2, v0, v6

    iget-object v2, v2, Lu/d;->f:Lu/d;

    if-eqz v2, :cond_9

    aget-object v0, v0, v6

    invoke-virtual {p0, v0}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iget-object v2, p0, Lv/q;->b:Lu/e;

    iget-object v2, v2, Lu/e;->Q:[Lu/d;

    aget-object v2, v2, v6

    invoke-virtual {v2}, Lu/d;->d()I

    move-result v2

    .line 13
    iget-object v3, v1, Lv/g;->l:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput v2, v1, Lv/g;->f:I

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 14
    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iget-object v2, p0, Lv/q;->e:Lv/h;

    iget v2, v2, Lv/g;->g:I

    invoke-virtual {p0, v0, v1, v2}, Lv/q;->b(Lv/g;Lv/g;I)V

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 15
    iget-boolean v1, v0, Lu/e;->D:Z

    if-eqz v1, :cond_1e

    .line 16
    :goto_2
    iget-object v1, p0, Lv/o;->k:Lv/g;

    iget-object v2, p0, Lv/q;->h:Lv/g;

    goto/16 :goto_3

    :cond_9
    aget-object v2, v0, v1

    iget-object v2, v2, Lu/d;->f:Lu/d;

    if-eqz v2, :cond_b

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v2, p0, Lv/q;->i:Lv/g;

    iget-object v3, p0, Lv/q;->b:Lu/e;

    iget-object v3, v3, Lu/e;->Q:[Lu/d;

    aget-object v1, v3, v1

    invoke-virtual {v1}, Lu/d;->d()I

    move-result v1

    neg-int v1, v1

    .line 17
    iget-object v3, v2, Lv/g;->l:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput v1, v2, Lv/g;->f:I

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 18
    iget-object v0, p0, Lv/q;->h:Lv/g;

    iget-object v1, p0, Lv/q;->i:Lv/g;

    iget-object v2, p0, Lv/q;->e:Lv/h;

    iget v2, v2, Lv/g;->g:I

    neg-int v2, v2

    invoke-virtual {p0, v0, v1, v2}, Lv/q;->b(Lv/g;Lv/g;I)V

    :cond_a
    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 19
    iget-boolean v1, v0, Lu/e;->D:Z

    if-eqz v1, :cond_1e

    goto :goto_2

    .line 20
    :cond_b
    aget-object v1, v0, v3

    iget-object v1, v1, Lu/d;->f:Lu/d;

    if-eqz v1, :cond_c

    aget-object v0, v0, v3

    invoke-virtual {p0, v0}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-object v1, p0, Lv/o;->k:Lv/g;

    .line 21
    iget-object v2, v1, Lv/g;->l:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput v5, v1, Lv/g;->f:I

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 22
    iget-object v0, p0, Lv/q;->h:Lv/g;

    iget-object v1, p0, Lv/o;->k:Lv/g;

    iget-object v2, p0, Lv/q;->b:Lu/e;

    .line 23
    iget v2, v2, Lu/e;->b0:I

    neg-int v2, v2

    .line 24
    invoke-virtual {p0, v0, v1, v2}, Lv/q;->b(Lv/g;Lv/g;I)V

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iget-object v2, p0, Lv/q;->e:Lv/h;

    iget v2, v2, Lv/g;->g:I

    invoke-virtual {p0, v0, v1, v2}, Lv/q;->b(Lv/g;Lv/g;I)V

    goto/16 :goto_b

    :cond_c
    instance-of v0, v7, Lu/h;

    if-nez v0, :cond_1e

    .line 25
    iget-object v0, v7, Lu/e;->U:Lu/e;

    if-eqz v0, :cond_1e

    .line 26
    sget-object v0, Lu/d$a;->i:Lu/d$a;

    invoke-virtual {v7, v0}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v0

    iget-object v0, v0, Lu/d;->f:Lu/d;

    if-nez v0, :cond_1e

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 27
    iget-object v1, v0, Lu/e;->U:Lu/e;

    .line 28
    iget-object v1, v1, Lu/e;->e:Lv/o;

    iget-object v1, v1, Lv/q;->h:Lv/g;

    iget-object v2, p0, Lv/q;->h:Lv/g;

    invoke-virtual {v0}, Lu/e;->t()I

    move-result v0

    invoke-virtual {p0, v2, v1, v0}, Lv/q;->b(Lv/g;Lv/g;I)V

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iget-object v2, p0, Lv/q;->e:Lv/h;

    iget v2, v2, Lv/g;->g:I

    invoke-virtual {p0, v0, v1, v2}, Lv/q;->b(Lv/g;Lv/g;I)V

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 29
    iget-boolean v1, v0, Lu/e;->D:Z

    if-eqz v1, :cond_1e

    goto/16 :goto_2

    .line 30
    :goto_3
    iget v0, v0, Lu/e;->b0:I

    .line 31
    invoke-virtual {p0, v1, v2, v0}, Lv/q;->b(Lv/g;Lv/g;I)V

    goto/16 :goto_b

    :cond_d
    if-nez v4, :cond_12

    iget v4, p0, Lv/q;->d:I

    if-ne v4, v1, :cond_12

    iget-object v4, p0, Lv/q;->b:Lu/e;

    iget v7, v4, Lu/e;->r:I

    if-eq v7, v6, :cond_10

    if-eq v7, v1, :cond_e

    goto :goto_5

    :cond_e
    invoke-virtual {v4}, Lu/e;->y()Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget v4, v0, Lu/e;->q:I

    if-ne v4, v1, :cond_f

    goto :goto_5

    :cond_f
    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget-object v0, v0, Lv/q;->e:Lv/h;

    iget-object v4, p0, Lv/q;->e:Lv/h;

    iget-object v4, v4, Lv/g;->l:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    goto :goto_4

    .line 32
    :cond_10
    iget-object v4, v4, Lu/e;->U:Lu/e;

    if-nez v4, :cond_11

    goto :goto_5

    .line 33
    :cond_11
    iget-object v4, v4, Lu/e;->e:Lv/o;

    iget-object v4, v4, Lv/q;->e:Lv/h;

    iget-object v0, v0, Lv/g;->l:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, v4, Lv/g;->k:Ljava/util/List;

    :goto_4
    iget-object v4, p0, Lv/q;->e:Lv/h;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->e:Lv/h;

    iput-boolean v2, v0, Lv/g;->b:Z

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    iget-object v4, p0, Lv/q;->h:Lv/g;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->e:Lv/h;

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    iget-object v4, p0, Lv/q;->i:Lv/g;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 34
    :cond_12
    iget-object v4, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v4, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-boolean v0, v0, Lv/g;->j:Z

    if-eqz v0, :cond_13

    invoke-virtual {p0, p0}, Lv/o;->a(Lv/d;)V

    .line 35
    :cond_13
    :goto_5
    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v4, v0, Lu/e;->Q:[Lu/d;

    aget-object v7, v4, v6

    iget-object v7, v7, Lu/d;->f:Lu/d;

    if-eqz v7, :cond_17

    aget-object v7, v4, v1

    iget-object v7, v7, Lu/d;->f:Lu/d;

    if-eqz v7, :cond_17

    invoke-virtual {v0}, Lu/e;->y()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lv/q;->h:Lv/g;

    iget-object v3, p0, Lv/q;->b:Lu/e;

    iget-object v3, v3, Lu/e;->Q:[Lu/d;

    aget-object v3, v3, v6

    invoke-virtual {v3}, Lu/d;->d()I

    move-result v3

    iput v3, v0, Lv/g;->f:I

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v3, p0, Lv/q;->b:Lu/e;

    iget-object v3, v3, Lu/e;->Q:[Lu/d;

    aget-object v1, v3, v1

    invoke-virtual {v1}, Lu/d;->d()I

    move-result v1

    neg-int v1, v1

    iput v1, v0, Lv/g;->f:I

    goto :goto_6

    :cond_14
    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->Q:[Lu/d;

    aget-object v0, v0, v6

    invoke-virtual {p0, v0}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    iget-object v4, p0, Lv/q;->b:Lu/e;

    iget-object v4, v4, Lu/e;->Q:[Lu/d;

    aget-object v1, v4, v1

    invoke-virtual {p0, v1}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v1

    if-eqz v0, :cond_15

    .line 36
    iget-object v4, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v4, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-boolean v0, v0, Lv/g;->j:Z

    if-eqz v0, :cond_15

    invoke-virtual {p0, p0}, Lv/o;->a(Lv/d;)V

    :cond_15
    if-eqz v1, :cond_16

    iget-object v0, v1, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-boolean v0, v1, Lv/g;->j:Z

    if-eqz v0, :cond_16

    invoke-virtual {p0, p0}, Lv/o;->a(Lv/d;)V

    .line 37
    :cond_16
    iput v3, p0, Lv/q;->j:I

    :goto_6
    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 38
    iget-boolean v0, v0, Lu/e;->D:Z

    if-eqz v0, :cond_1d

    goto/16 :goto_7

    .line 39
    :cond_17
    aget-object v7, v4, v6

    iget-object v7, v7, Lu/d;->f:Lu/d;

    const/4 v8, 0x0

    if-eqz v7, :cond_19

    aget-object v0, v4, v6

    invoke-virtual {p0, v0}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v3, p0, Lv/q;->h:Lv/g;

    iget-object v4, p0, Lv/q;->b:Lu/e;

    iget-object v4, v4, Lu/e;->Q:[Lu/d;

    aget-object v4, v4, v6

    invoke-virtual {v4}, Lu/d;->d()I

    move-result v4

    .line 40
    iget-object v5, v3, Lv/g;->l:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput v4, v3, Lv/g;->f:I

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 41
    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v3, p0, Lv/q;->h:Lv/g;

    iget-object v4, p0, Lv/q;->e:Lv/h;

    invoke-virtual {p0, v0, v3, v2, v4}, Lv/q;->c(Lv/g;Lv/g;ILv/h;)V

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 42
    iget-boolean v0, v0, Lu/e;->D:Z

    if-eqz v0, :cond_18

    .line 43
    iget-object v0, p0, Lv/o;->k:Lv/g;

    iget-object v3, p0, Lv/q;->h:Lv/g;

    iget-object v4, p0, Lv/o;->l:Lv/h;

    invoke-virtual {p0, v0, v3, v2, v4}, Lv/q;->c(Lv/g;Lv/g;ILv/h;)V

    :cond_18
    iget v0, p0, Lv/q;->d:I

    if-ne v0, v1, :cond_1d

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 44
    iget v3, v0, Lu/e;->X:F

    cmpl-float v3, v3, v8

    if-lez v3, :cond_1d

    .line 45
    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget v3, v0, Lv/q;->d:I

    if-ne v3, v1, :cond_1d

    goto/16 :goto_9

    :cond_19
    aget-object v6, v4, v1

    iget-object v6, v6, Lu/d;->f:Lu/d;

    const/4 v7, -0x1

    if-eqz v6, :cond_1a

    aget-object v0, v4, v1

    invoke-virtual {p0, v0}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v3, p0, Lv/q;->i:Lv/g;

    iget-object v4, p0, Lv/q;->b:Lu/e;

    iget-object v4, v4, Lu/e;->Q:[Lu/d;

    aget-object v1, v4, v1

    invoke-virtual {v1}, Lu/d;->d()I

    move-result v1

    neg-int v1, v1

    .line 46
    iget-object v4, v3, Lv/g;->l:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput v1, v3, Lv/g;->f:I

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    iget-object v0, p0, Lv/q;->h:Lv/g;

    iget-object v1, p0, Lv/q;->i:Lv/g;

    iget-object v3, p0, Lv/q;->e:Lv/h;

    invoke-virtual {p0, v0, v1, v7, v3}, Lv/q;->c(Lv/g;Lv/g;ILv/h;)V

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 48
    iget-boolean v0, v0, Lu/e;->D:Z

    if-eqz v0, :cond_1d

    .line 49
    :goto_7
    iget-object v0, p0, Lv/o;->k:Lv/g;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iget-object v3, p0, Lv/o;->l:Lv/h;

    goto :goto_8

    :cond_1a
    aget-object v6, v4, v3

    iget-object v6, v6, Lu/d;->f:Lu/d;

    if-eqz v6, :cond_1b

    aget-object v0, v4, v3

    invoke-virtual {p0, v0}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v1, p0, Lv/o;->k:Lv/g;

    .line 50
    iget-object v3, v1, Lv/g;->l:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput v5, v1, Lv/g;->f:I

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    iget-object v0, p0, Lv/q;->h:Lv/g;

    iget-object v1, p0, Lv/o;->k:Lv/g;

    iget-object v3, p0, Lv/o;->l:Lv/h;

    invoke-virtual {p0, v0, v1, v7, v3}, Lv/q;->c(Lv/g;Lv/g;ILv/h;)V

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iget-object v3, p0, Lv/q;->e:Lv/h;

    :goto_8
    invoke-virtual {p0, v0, v1, v2, v3}, Lv/q;->c(Lv/g;Lv/g;ILv/h;)V

    goto :goto_a

    :cond_1b
    instance-of v3, v0, Lu/h;

    if-nez v3, :cond_1d

    .line 52
    iget-object v3, v0, Lu/e;->U:Lu/e;

    if-eqz v3, :cond_1d

    .line 53
    iget-object v3, v3, Lu/e;->e:Lv/o;

    iget-object v3, v3, Lv/q;->h:Lv/g;

    iget-object v4, p0, Lv/q;->h:Lv/g;

    invoke-virtual {v0}, Lu/e;->t()I

    move-result v0

    invoke-virtual {p0, v4, v3, v0}, Lv/q;->b(Lv/g;Lv/g;I)V

    iget-object v0, p0, Lv/q;->i:Lv/g;

    iget-object v3, p0, Lv/q;->h:Lv/g;

    iget-object v4, p0, Lv/q;->e:Lv/h;

    invoke-virtual {p0, v0, v3, v2, v4}, Lv/q;->c(Lv/g;Lv/g;ILv/h;)V

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 54
    iget-boolean v0, v0, Lu/e;->D:Z

    if-eqz v0, :cond_1c

    .line 55
    iget-object v0, p0, Lv/o;->k:Lv/g;

    iget-object v3, p0, Lv/q;->h:Lv/g;

    iget-object v4, p0, Lv/o;->l:Lv/h;

    invoke-virtual {p0, v0, v3, v2, v4}, Lv/q;->c(Lv/g;Lv/g;ILv/h;)V

    :cond_1c
    iget v0, p0, Lv/q;->d:I

    if-ne v0, v1, :cond_1d

    iget-object v0, p0, Lv/q;->b:Lu/e;

    .line 56
    iget v3, v0, Lu/e;->X:F

    cmpl-float v3, v3, v8

    if-lez v3, :cond_1d

    .line 57
    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget v3, v0, Lv/q;->d:I

    if-ne v3, v1, :cond_1d

    :goto_9
    iget-object v0, v0, Lv/q;->e:Lv/h;

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    iget-object v1, p0, Lv/q;->e:Lv/h;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->e:Lv/h;

    iget-object v0, v0, Lv/g;->l:Ljava/util/List;

    iget-object v1, p0, Lv/q;->b:Lu/e;

    iget-object v1, v1, Lu/e;->d:Lv/m;

    iget-object v1, v1, Lv/q;->e:Lv/h;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->e:Lv/h;

    iput-object p0, v0, Lv/g;->a:Lv/d;

    :cond_1d
    :goto_a
    iget-object v0, p0, Lv/q;->e:Lv/h;

    iget-object v0, v0, Lv/g;->l:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1e

    iget-object p0, p0, Lv/q;->e:Lv/h;

    iput-boolean v2, p0, Lv/g;->c:Z

    :cond_1e
    :goto_b
    return-void
.end method

.method public e()V
    .locals 2

    iget-object v0, p0, Lv/q;->h:Lv/g;

    iget-boolean v1, v0, Lv/g;->j:Z

    if-eqz v1, :cond_0

    iget-object p0, p0, Lv/q;->b:Lu/e;

    iget v0, v0, Lv/g;->g:I

    .line 1
    iput v0, p0, Lu/e;->a0:I

    :cond_0
    return-void
.end method

.method public f()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lv/q;->c:Lv/n;

    iget-object v0, p0, Lv/q;->h:Lv/g;

    invoke-virtual {v0}, Lv/g;->b()V

    iget-object v0, p0, Lv/q;->i:Lv/g;

    invoke-virtual {v0}, Lv/g;->b()V

    iget-object v0, p0, Lv/o;->k:Lv/g;

    invoke-virtual {v0}, Lv/g;->b()V

    iget-object v0, p0, Lv/q;->e:Lv/h;

    invoke-virtual {v0}, Lv/g;->b()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv/q;->g:Z

    return-void
.end method

.method public k()Z
    .locals 3

    iget v0, p0, Lv/q;->d:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    iget-object p0, p0, Lv/q;->b:Lu/e;

    iget p0, p0, Lu/e;->r:I

    if-nez p0, :cond_0

    return v2

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    return v2
.end method

.method public m()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv/q;->g:Z

    iget-object v1, p0, Lv/q;->h:Lv/g;

    invoke-virtual {v1}, Lv/g;->b()V

    iget-object v1, p0, Lv/q;->h:Lv/g;

    iput-boolean v0, v1, Lv/g;->j:Z

    iget-object v1, p0, Lv/q;->i:Lv/g;

    invoke-virtual {v1}, Lv/g;->b()V

    iget-object v1, p0, Lv/q;->i:Lv/g;

    iput-boolean v0, v1, Lv/g;->j:Z

    iget-object v1, p0, Lv/o;->k:Lv/g;

    invoke-virtual {v1}, Lv/g;->b()V

    iget-object v1, p0, Lv/o;->k:Lv/g;

    iput-boolean v0, v1, Lv/g;->j:Z

    iget-object p0, p0, Lv/q;->e:Lv/h;

    iput-boolean v0, p0, Lv/g;->j:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, "VerticalRun "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lv/q;->b:Lu/e;

    .line 1
    iget-object p0, p0, Lu/e;->i0:Ljava/lang/String;

    .line 2
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
