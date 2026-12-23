.class public Lv/k;
.super Lv/q;
.source ""


# direct methods
.method public constructor <init>(Lu/e;)V
    .locals 1

    invoke-direct {p0, p1}, Lv/q;-><init>(Lu/e;)V

    iget-object v0, p1, Lu/e;->d:Lv/m;

    invoke-virtual {v0}, Lv/m;->f()V

    iget-object v0, p1, Lu/e;->e:Lv/o;

    invoke-virtual {v0}, Lv/o;->f()V

    check-cast p1, Lu/g;

    .line 1
    iget p1, p1, Lu/g;->u0:I

    .line 2
    iput p1, p0, Lv/q;->f:I

    return-void
.end method


# virtual methods
.method public a(Lv/d;)V
    .locals 2

    iget-object p1, p0, Lv/q;->h:Lv/g;

    iget-boolean v0, p1, Lv/g;->c:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p1, Lv/g;->j:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object p1, p1, Lv/g;->l:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv/g;

    iget-object v0, p0, Lv/q;->b:Lu/e;

    check-cast v0, Lu/g;

    const/high16 v1, 0x3f000000    # 0.5f

    iget p1, p1, Lv/g;->g:I

    int-to-float p1, p1

    .line 1
    iget v0, v0, Lu/g;->q0:F

    mul-float/2addr p1, v0

    add-float/2addr p1, v1

    float-to-int p1, p1

    .line 2
    iget-object p0, p0, Lv/q;->h:Lv/g;

    invoke-virtual {p0, p1}, Lv/g;->c(I)V

    return-void
.end method

.method public d()V
    .locals 6

    iget-object v0, p0, Lv/q;->b:Lu/e;

    move-object v1, v0

    check-cast v1, Lu/g;

    .line 1
    iget v2, v1, Lu/g;->r0:I

    .line 2
    iget v3, v1, Lu/g;->s0:I

    .line 3
    iget v1, v1, Lu/g;->u0:I

    const/4 v4, 0x1

    const/4 v5, -0x1

    if-ne v1, v4, :cond_2

    .line 4
    iget-object v1, p0, Lv/q;->h:Lv/g;

    if-eq v2, v5, :cond_0

    iget-object v1, v1, Lv/g;->l:Ljava/util/List;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget-object v0, v0, Lv/q;->h:Lv/g;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget-object v0, v0, Lv/q;->h:Lv/g;

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->h:Lv/g;

    iput v2, v0, Lv/g;->f:I

    goto :goto_0

    :cond_0
    if-eq v3, v5, :cond_1

    iget-object v1, v1, Lv/g;->l:Ljava/util/List;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->h:Lv/g;

    neg-int v1, v3

    iput v1, v0, Lv/g;->f:I

    goto :goto_0

    :cond_1
    iput-boolean v4, v1, Lv/g;->b:Z

    iget-object v1, v1, Lv/g;->l:Ljava/util/List;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->d:Lv/m;

    iget-object v0, v0, Lv/q;->h:Lv/g;

    invoke-virtual {p0, v0}, Lv/k;->m(Lv/g;)V

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->d:Lv/m;

    goto :goto_2

    :cond_2
    iget-object v1, p0, Lv/q;->h:Lv/g;

    if-eq v2, v5, :cond_3

    iget-object v1, v1, Lv/g;->l:Ljava/util/List;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    iget-object v0, v0, Lv/q;->h:Lv/g;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    iget-object v0, v0, Lv/q;->h:Lv/g;

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->h:Lv/g;

    iput v2, v0, Lv/g;->f:I

    goto :goto_1

    :cond_3
    if-eq v3, v5, :cond_4

    iget-object v1, v1, Lv/g;->l:Ljava/util/List;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->h:Lv/g;

    neg-int v1, v3

    iput v1, v0, Lv/g;->f:I

    goto :goto_1

    :cond_4
    iput-boolean v4, v1, Lv/g;->b:Z

    iget-object v1, v1, Lv/g;->l:Ljava/util/List;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    iget-object v0, v0, Lv/q;->i:Lv/g;

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    iget-object v1, p0, Lv/q;->h:Lv/g;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    iget-object v0, v0, Lv/q;->h:Lv/g;

    invoke-virtual {p0, v0}, Lv/k;->m(Lv/g;)V

    iget-object v0, p0, Lv/q;->b:Lu/e;

    iget-object v0, v0, Lu/e;->e:Lv/o;

    :goto_2
    iget-object v0, v0, Lv/q;->i:Lv/g;

    invoke-virtual {p0, v0}, Lv/k;->m(Lv/g;)V

    return-void
.end method

.method public e()V
    .locals 3

    iget-object v0, p0, Lv/q;->b:Lu/e;

    move-object v1, v0

    check-cast v1, Lu/g;

    .line 1
    iget v1, v1, Lu/g;->u0:I

    const/4 v2, 0x1

    .line 2
    iget-object p0, p0, Lv/q;->h:Lv/g;

    iget p0, p0, Lv/g;->g:I

    if-ne v1, v2, :cond_0

    .line 3
    iput p0, v0, Lu/e;->Z:I

    goto :goto_0

    .line 4
    :cond_0
    iput p0, v0, Lu/e;->a0:I

    :goto_0
    return-void
.end method

.method public f()V
    .locals 0

    iget-object p0, p0, Lv/q;->h:Lv/g;

    invoke-virtual {p0}, Lv/g;->b()V

    return-void
.end method

.method public k()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final m(Lv/g;)V
    .locals 1

    iget-object v0, p0, Lv/q;->h:Lv/g;

    iget-object v0, v0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p1, Lv/g;->l:Ljava/util/List;

    iget-object p0, p0, Lv/q;->h:Lv/g;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
