.class public Lu/g;
.super Lu/e;
.source ""


# instance fields
.field public q0:F

.field public r0:I

.field public s0:I

.field public t0:Lu/d;

.field public u0:I

.field public v0:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Lu/e;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lu/g;->q0:F

    const/4 v0, -0x1

    iput v0, p0, Lu/g;->r0:I

    iput v0, p0, Lu/g;->s0:I

    iget-object v0, p0, Lu/e;->J:Lu/d;

    iput-object v0, p0, Lu/g;->t0:Lu/d;

    const/4 v0, 0x0

    iput v0, p0, Lu/g;->u0:I

    iget-object v1, p0, Lu/e;->R:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lu/e;->R:Ljava/util/ArrayList;

    iget-object v2, p0, Lu/g;->t0:Lu/d;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lu/e;->Q:[Lu/d;

    array-length v1, v1

    :goto_0
    if-ge v0, v1, :cond_0

    iget-object v2, p0, Lu/e;->Q:[Lu/d;

    iget-object v3, p0, Lu/g;->t0:Lu/d;

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public A()Z
    .locals 0

    iget-boolean p0, p0, Lu/g;->v0:Z

    return p0
.end method

.method public B()Z
    .locals 0

    iget-boolean p0, p0, Lu/g;->v0:Z

    return p0
.end method

.method public P(Ls/f;Z)V
    .locals 2

    .line 1
    iget-object p2, p0, Lu/e;->U:Lu/e;

    if-nez p2, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object p2, p0, Lu/g;->t0:Lu/d;

    invoke-virtual {p1, p2}, Ls/f;->o(Ljava/lang/Object;)I

    move-result p1

    iget p2, p0, Lu/g;->u0:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p2, v0, :cond_1

    .line 3
    iput p1, p0, Lu/e;->Z:I

    .line 4
    iput v1, p0, Lu/e;->a0:I

    .line 5
    iget-object p1, p0, Lu/e;->U:Lu/e;

    .line 6
    invoke-virtual {p1}, Lu/e;->l()I

    move-result p1

    invoke-virtual {p0, p1}, Lu/e;->I(I)V

    invoke-virtual {p0, v1}, Lu/e;->N(I)V

    goto :goto_0

    .line 7
    :cond_1
    iput v1, p0, Lu/e;->Z:I

    .line 8
    iput p1, p0, Lu/e;->a0:I

    .line 9
    iget-object p1, p0, Lu/e;->U:Lu/e;

    .line 10
    invoke-virtual {p1}, Lu/e;->r()I

    move-result p1

    invoke-virtual {p0, p1}, Lu/e;->N(I)V

    invoke-virtual {p0, v1}, Lu/e;->I(I)V

    :goto_0
    return-void
.end method

.method public Q(I)V
    .locals 1

    iget-object v0, p0, Lu/g;->t0:Lu/d;

    .line 1
    iput p1, v0, Lu/d;->b:I

    const/4 p1, 0x1

    iput-boolean p1, v0, Lu/d;->c:Z

    .line 2
    iput-boolean p1, p0, Lu/g;->v0:Z

    return-void
.end method

.method public R(I)V
    .locals 3

    iget v0, p0, Lu/g;->u0:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lu/g;->u0:I

    iget-object p1, p0, Lu/e;->R:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    iget p1, p0, Lu/g;->u0:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lu/e;->I:Lu/d;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lu/e;->J:Lu/d;

    :goto_0
    iput-object p1, p0, Lu/g;->t0:Lu/d;

    iget-object p1, p0, Lu/e;->R:Ljava/util/ArrayList;

    iget-object v0, p0, Lu/g;->t0:Lu/d;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lu/e;->Q:[Lu/d;

    array-length p1, p1

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_2

    iget-object v1, p0, Lu/e;->Q:[Lu/d;

    iget-object v2, p0, Lu/g;->t0:Lu/d;

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public d(Ls/f;Z)V
    .locals 7

    .line 1
    iget-object p2, p0, Lu/e;->U:Lu/e;

    .line 2
    check-cast p2, Lu/f;

    if-nez p2, :cond_0

    return-void

    :cond_0
    sget-object v0, Lu/d$a;->d:Lu/d$a;

    invoke-virtual {p2, v0}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v0

    sget-object v1, Lu/d$a;->f:Lu/d$a;

    invoke-virtual {p2, v1}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v1

    iget-object v2, p0, Lu/e;->U:Lu/e;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-eqz v2, :cond_1

    iget-object v2, v2, Lu/e;->T:[I

    aget v2, v2, v4

    if-ne v2, v5, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    move v2, v4

    :goto_0
    iget v6, p0, Lu/g;->u0:I

    if-nez v6, :cond_3

    sget-object v0, Lu/d$a;->e:Lu/d$a;

    invoke-virtual {p2, v0}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v0

    sget-object v1, Lu/d$a;->g:Lu/d$a;

    invoke-virtual {p2, v1}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v1

    iget-object p2, p0, Lu/e;->U:Lu/e;

    if-eqz p2, :cond_2

    iget-object p2, p2, Lu/e;->T:[I

    aget p2, p2, v3

    if-ne p2, v5, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    move v2, v3

    :cond_3
    iget-boolean p2, p0, Lu/g;->v0:Z

    const/4 v3, -0x1

    const/4 v5, 0x5

    if-eqz p2, :cond_6

    iget-object p2, p0, Lu/g;->t0:Lu/d;

    .line 3
    iget-boolean v6, p2, Lu/d;->c:Z

    if-eqz v6, :cond_6

    .line 4
    invoke-virtual {p1, p2}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object p2

    iget-object v6, p0, Lu/g;->t0:Lu/d;

    invoke-virtual {v6}, Lu/d;->c()I

    move-result v6

    invoke-virtual {p1, p2, v6}, Ls/f;->e(Ls/j;I)V

    iget v6, p0, Lu/g;->r0:I

    if-eq v6, v3, :cond_4

    if-eqz v2, :cond_5

    invoke-virtual {p1, v1}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object v0

    goto :goto_2

    :cond_4
    iget v6, p0, Lu/g;->s0:I

    if-eq v6, v3, :cond_5

    if-eqz v2, :cond_5

    invoke-virtual {p1, v1}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object v1

    invoke-virtual {p1, v0}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object v0

    invoke-virtual {p1, p2, v0, v4, v5}, Ls/f;->f(Ls/j;Ls/j;II)V

    move-object v0, v1

    :goto_2
    invoke-virtual {p1, v0, p2, v4, v5}, Ls/f;->f(Ls/j;Ls/j;II)V

    :cond_5
    iput-boolean v4, p0, Lu/g;->v0:Z

    return-void

    :cond_6
    iget p2, p0, Lu/g;->r0:I

    const/16 v6, 0x8

    if-eq p2, v3, :cond_7

    iget-object p2, p0, Lu/g;->t0:Lu/d;

    invoke-virtual {p1, p2}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object p2

    invoke-virtual {p1, v0}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object v0

    iget p0, p0, Lu/g;->r0:I

    invoke-virtual {p1, p2, v0, p0, v6}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    if-eqz v2, :cond_9

    invoke-virtual {p1, v1}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object p0

    invoke-virtual {p1, p0, p2, v4, v5}, Ls/f;->f(Ls/j;Ls/j;II)V

    goto :goto_3

    :cond_7
    iget p2, p0, Lu/g;->s0:I

    if-eq p2, v3, :cond_8

    iget-object p2, p0, Lu/g;->t0:Lu/d;

    invoke-virtual {p1, p2}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object p2

    invoke-virtual {p1, v1}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object v1

    iget p0, p0, Lu/g;->s0:I

    neg-int p0, p0

    invoke-virtual {p1, p2, v1, p0, v6}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    if-eqz v2, :cond_9

    invoke-virtual {p1, v0}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object p0

    invoke-virtual {p1, p2, p0, v4, v5}, Ls/f;->f(Ls/j;Ls/j;II)V

    invoke-virtual {p1, v1, p2, v4, v5}, Ls/f;->f(Ls/j;Ls/j;II)V

    goto :goto_3

    :cond_8
    iget p2, p0, Lu/g;->q0:F

    const/high16 v0, -0x40800000    # -1.0f

    cmpl-float p2, p2, v0

    if-eqz p2, :cond_9

    iget-object p2, p0, Lu/g;->t0:Lu/d;

    invoke-virtual {p1, p2}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object p2

    invoke-virtual {p1, v1}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object v1

    iget p0, p0, Lu/g;->q0:F

    .line 5
    invoke-virtual {p1}, Ls/f;->m()Ls/c;

    move-result-object v2

    .line 6
    iget-object v3, v2, Ls/c;->d:Ls/c$a;

    invoke-interface {v3, p2, v0}, Ls/c$a;->i(Ls/j;F)V

    iget-object p2, v2, Ls/c;->d:Ls/c$a;

    invoke-interface {p2, v1, p0}, Ls/c$a;->i(Ls/j;F)V

    .line 7
    invoke-virtual {p1, v2}, Ls/f;->c(Ls/c;)V

    :cond_9
    :goto_3
    return-void
.end method

.method public e()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public i(Lu/d$a;)Lu/d;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p0, Lu/g;->u0:I

    if-nez p1, :cond_2

    iget-object p0, p0, Lu/g;->t0:Lu/d;

    return-object p0

    :cond_1
    iget p1, p0, Lu/g;->u0:I

    if-ne p1, v0, :cond_2

    iget-object p0, p0, Lu/g;->t0:Lu/d;

    return-object p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method
