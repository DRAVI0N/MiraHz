.class public Lu/a;
.super Lu/i;
.source ""


# instance fields
.field public s0:I

.field public t0:Z

.field public u0:I

.field public v0:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lu/i;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lu/a;->s0:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lu/a;->t0:Z

    iput v0, p0, Lu/a;->u0:I

    iput-boolean v0, p0, Lu/a;->v0:Z

    return-void
.end method


# virtual methods
.method public A()Z
    .locals 0

    iget-boolean p0, p0, Lu/a;->v0:Z

    return p0
.end method

.method public B()Z
    .locals 0

    iget-boolean p0, p0, Lu/a;->v0:Z

    return p0
.end method

.method public R()Z
    .locals 12

    sget-object v0, Lu/d$a;->g:Lu/d$a;

    sget-object v1, Lu/d$a;->e:Lu/d$a;

    sget-object v2, Lu/d$a;->f:Lu/d$a;

    sget-object v3, Lu/d$a;->d:Lu/d$a;

    const/4 v4, 0x0

    const/4 v5, 0x1

    move v6, v4

    move v7, v5

    :goto_0
    iget v8, p0, Lu/i;->r0:I

    const/4 v9, 0x3

    const/4 v10, 0x2

    if-ge v6, v8, :cond_5

    iget-object v8, p0, Lu/i;->q0:[Lu/e;

    aget-object v8, v8, v6

    iget-boolean v11, p0, Lu/a;->t0:Z

    if-nez v11, :cond_0

    invoke-virtual {v8}, Lu/e;->e()Z

    move-result v11

    if-nez v11, :cond_0

    goto :goto_2

    :cond_0
    iget v11, p0, Lu/a;->s0:I

    if-eqz v11, :cond_1

    if-ne v11, v5, :cond_2

    :cond_1
    invoke-virtual {v8}, Lu/e;->A()Z

    move-result v11

    if-nez v11, :cond_2

    :goto_1
    move v7, v4

    goto :goto_2

    :cond_2
    iget v11, p0, Lu/a;->s0:I

    if-eq v11, v10, :cond_3

    if-ne v11, v9, :cond_4

    :cond_3
    invoke-virtual {v8}, Lu/e;->B()Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_1

    :cond_4
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_5
    if-eqz v7, :cond_13

    if-lez v8, :cond_13

    move v6, v4

    move v7, v6

    :goto_3
    iget v8, p0, Lu/i;->r0:I

    if-ge v4, v8, :cond_10

    iget-object v8, p0, Lu/i;->q0:[Lu/e;

    aget-object v8, v8, v4

    iget-boolean v11, p0, Lu/a;->t0:Z

    if-nez v11, :cond_6

    invoke-virtual {v8}, Lu/e;->e()Z

    move-result v11

    if-nez v11, :cond_6

    goto :goto_8

    :cond_6
    if-nez v7, :cond_b

    iget v7, p0, Lu/a;->s0:I

    if-nez v7, :cond_7

    invoke-virtual {v8, v3}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v6

    :goto_4
    invoke-virtual {v6}, Lu/d;->c()I

    move-result v6

    goto :goto_5

    :cond_7
    if-ne v7, v5, :cond_8

    invoke-virtual {v8, v2}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v6

    goto :goto_4

    :cond_8
    if-ne v7, v10, :cond_9

    invoke-virtual {v8, v1}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v6

    goto :goto_4

    :cond_9
    if-ne v7, v9, :cond_a

    invoke-virtual {v8, v0}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v6

    goto :goto_4

    :cond_a
    :goto_5
    move v7, v5

    :cond_b
    iget v11, p0, Lu/a;->s0:I

    if-nez v11, :cond_c

    invoke-virtual {v8, v3}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v8

    :goto_6
    invoke-virtual {v8}, Lu/d;->c()I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_8

    :cond_c
    if-ne v11, v5, :cond_d

    invoke-virtual {v8, v2}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v8

    :goto_7
    invoke-virtual {v8}, Lu/d;->c()I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_8

    :cond_d
    if-ne v11, v10, :cond_e

    invoke-virtual {v8, v1}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v8

    goto :goto_6

    :cond_e
    if-ne v11, v9, :cond_f

    invoke-virtual {v8, v0}, Lu/e;->i(Lu/d$a;)Lu/d;

    move-result-object v8

    goto :goto_7

    :cond_f
    :goto_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_10
    iget v0, p0, Lu/a;->u0:I

    add-int/2addr v6, v0

    iget v0, p0, Lu/a;->s0:I

    if-eqz v0, :cond_12

    if-ne v0, v5, :cond_11

    goto :goto_9

    :cond_11
    invoke-virtual {p0, v6, v6}, Lu/e;->H(II)V

    goto :goto_a

    :cond_12
    :goto_9
    invoke-virtual {p0, v6, v6}, Lu/e;->G(II)V

    :goto_a
    iput-boolean v5, p0, Lu/a;->v0:Z

    return v5

    :cond_13
    return v4
.end method

.method public S()I
    .locals 2

    iget p0, p0, Lu/a;->s0:I

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public d(Ls/f;Z)V
    .locals 13

    iget-object p2, p0, Lu/e;->Q:[Lu/d;

    iget-object v0, p0, Lu/e;->I:Lu/d;

    const/4 v1, 0x0

    aput-object v0, p2, v1

    iget-object v0, p0, Lu/e;->J:Lu/d;

    const/4 v2, 0x2

    aput-object v0, p2, v2

    iget-object v0, p0, Lu/e;->K:Lu/d;

    const/4 v3, 0x1

    aput-object v0, p2, v3

    iget-object v0, p0, Lu/e;->L:Lu/d;

    const/4 v4, 0x3

    aput-object v0, p2, v4

    move p2, v1

    :goto_0
    iget-object v0, p0, Lu/e;->Q:[Lu/d;

    array-length v5, v0

    if-ge p2, v5, :cond_0

    aget-object v5, v0, p2

    aget-object v0, v0, p2

    invoke-virtual {p1, v0}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object v0

    iput-object v0, v5, Lu/d;->i:Ls/j;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    iget p2, p0, Lu/a;->s0:I

    if-ltz p2, :cond_1f

    const/4 v5, 0x4

    if-ge p2, v5, :cond_1f

    aget-object p2, v0, p2

    iget-boolean v0, p0, Lu/a;->v0:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lu/a;->R()Z

    :cond_1
    iget-boolean v0, p0, Lu/a;->v0:Z

    if-eqz v0, :cond_6

    iput-boolean v1, p0, Lu/a;->v0:Z

    iget p2, p0, Lu/a;->s0:I

    if-eqz p2, :cond_4

    if-ne p2, v3, :cond_2

    goto :goto_1

    :cond_2
    if-eq p2, v2, :cond_3

    if-ne p2, v4, :cond_5

    :cond_3
    iget-object p2, p0, Lu/e;->J:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget v0, p0, Lu/e;->a0:I

    invoke-virtual {p1, p2, v0}, Ls/f;->e(Ls/j;I)V

    iget-object p2, p0, Lu/e;->L:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget p0, p0, Lu/e;->a0:I

    goto :goto_2

    :cond_4
    :goto_1
    iget-object p2, p0, Lu/e;->I:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget v0, p0, Lu/e;->Z:I

    invoke-virtual {p1, p2, v0}, Ls/f;->e(Ls/j;I)V

    iget-object p2, p0, Lu/e;->K:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget p0, p0, Lu/e;->Z:I

    :goto_2
    invoke-virtual {p1, p2, p0}, Ls/f;->e(Ls/j;I)V

    :cond_5
    return-void

    :cond_6
    move v0, v1

    :goto_3
    iget v6, p0, Lu/i;->r0:I

    if-ge v0, v6, :cond_c

    iget-object v6, p0, Lu/i;->q0:[Lu/e;

    aget-object v6, v6, v0

    iget-boolean v7, p0, Lu/a;->t0:Z

    if-nez v7, :cond_7

    invoke-virtual {v6}, Lu/e;->e()Z

    move-result v7

    if-nez v7, :cond_7

    goto :goto_5

    :cond_7
    iget v7, p0, Lu/a;->s0:I

    if-eqz v7, :cond_8

    if-ne v7, v3, :cond_9

    :cond_8
    invoke-virtual {v6}, Lu/e;->m()I

    move-result v7

    if-ne v7, v4, :cond_9

    iget-object v7, v6, Lu/e;->I:Lu/d;

    iget-object v7, v7, Lu/d;->f:Lu/d;

    if-eqz v7, :cond_9

    iget-object v7, v6, Lu/e;->K:Lu/d;

    iget-object v7, v7, Lu/d;->f:Lu/d;

    if-eqz v7, :cond_9

    goto :goto_4

    :cond_9
    iget v7, p0, Lu/a;->s0:I

    if-eq v7, v2, :cond_a

    if-ne v7, v4, :cond_b

    :cond_a
    invoke-virtual {v6}, Lu/e;->q()I

    move-result v7

    if-ne v7, v4, :cond_b

    iget-object v7, v6, Lu/e;->J:Lu/d;

    iget-object v7, v7, Lu/d;->f:Lu/d;

    if-eqz v7, :cond_b

    iget-object v6, v6, Lu/e;->L:Lu/d;

    iget-object v6, v6, Lu/d;->f:Lu/d;

    if-eqz v6, :cond_b

    :goto_4
    move v0, v3

    goto :goto_6

    :cond_b
    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_c
    move v0, v1

    :goto_6
    iget-object v6, p0, Lu/e;->I:Lu/d;

    invoke-virtual {v6}, Lu/d;->e()Z

    move-result v6

    if-nez v6, :cond_e

    iget-object v6, p0, Lu/e;->K:Lu/d;

    invoke-virtual {v6}, Lu/d;->e()Z

    move-result v6

    if-eqz v6, :cond_d

    goto :goto_7

    :cond_d
    move v6, v1

    goto :goto_8

    :cond_e
    :goto_7
    move v6, v3

    :goto_8
    iget-object v7, p0, Lu/e;->J:Lu/d;

    invoke-virtual {v7}, Lu/d;->e()Z

    move-result v7

    if-nez v7, :cond_10

    iget-object v7, p0, Lu/e;->L:Lu/d;

    invoke-virtual {v7}, Lu/d;->e()Z

    move-result v7

    if-eqz v7, :cond_f

    goto :goto_9

    :cond_f
    move v7, v1

    goto :goto_a

    :cond_10
    :goto_9
    move v7, v3

    :goto_a
    if-nez v0, :cond_15

    iget v0, p0, Lu/a;->s0:I

    if-nez v0, :cond_11

    if-nez v6, :cond_14

    :cond_11
    if-ne v0, v2, :cond_12

    if-nez v7, :cond_14

    :cond_12
    if-ne v0, v3, :cond_13

    if-nez v6, :cond_14

    :cond_13
    if-ne v0, v4, :cond_15

    if-eqz v7, :cond_15

    :cond_14
    move v0, v3

    goto :goto_b

    :cond_15
    move v0, v1

    :goto_b
    const/4 v6, 0x5

    if-nez v0, :cond_16

    move v6, v5

    :cond_16
    move v0, v1

    :goto_c
    iget v7, p0, Lu/i;->r0:I

    if-ge v0, v7, :cond_1b

    iget-object v7, p0, Lu/i;->q0:[Lu/e;

    aget-object v7, v7, v0

    iget-boolean v8, p0, Lu/a;->t0:Z

    if-nez v8, :cond_17

    invoke-virtual {v7}, Lu/e;->e()Z

    move-result v8

    if-nez v8, :cond_17

    goto :goto_10

    :cond_17
    iget-object v8, v7, Lu/e;->Q:[Lu/d;

    iget v9, p0, Lu/a;->s0:I

    aget-object v8, v8, v9

    invoke-virtual {p1, v8}, Ls/f;->l(Ljava/lang/Object;)Ls/j;

    move-result-object v8

    iget-object v7, v7, Lu/e;->Q:[Lu/d;

    iget v9, p0, Lu/a;->s0:I

    aget-object v10, v7, v9

    iput-object v8, v10, Lu/d;->i:Ls/j;

    aget-object v10, v7, v9

    iget-object v10, v10, Lu/d;->f:Lu/d;

    if-eqz v10, :cond_18

    aget-object v10, v7, v9

    iget-object v10, v10, Lu/d;->f:Lu/d;

    iget-object v10, v10, Lu/d;->d:Lu/e;

    if-ne v10, p0, :cond_18

    aget-object v7, v7, v9

    iget v7, v7, Lu/d;->g:I

    add-int/2addr v7, v1

    goto :goto_d

    :cond_18
    move v7, v1

    :goto_d
    if-eqz v9, :cond_1a

    if-ne v9, v2, :cond_19

    goto :goto_e

    :cond_19
    iget-object v9, p2, Lu/d;->i:Ls/j;

    iget v10, p0, Lu/a;->u0:I

    add-int/2addr v10, v7

    .line 1
    invoke-virtual {p1}, Ls/f;->m()Ls/c;

    move-result-object v11

    invoke-virtual {p1}, Ls/f;->n()Ls/j;

    move-result-object v12

    iput v1, v12, Ls/j;->g:I

    invoke-virtual {v11, v9, v8, v12, v10}, Ls/c;->e(Ls/j;Ls/j;Ls/j;I)Ls/c;

    invoke-virtual {p1, v11}, Ls/f;->c(Ls/c;)V

    goto :goto_f

    .line 2
    :cond_1a
    :goto_e
    iget-object v9, p2, Lu/d;->i:Ls/j;

    iget v10, p0, Lu/a;->u0:I

    sub-int/2addr v10, v7

    .line 3
    invoke-virtual {p1}, Ls/f;->m()Ls/c;

    move-result-object v11

    invoke-virtual {p1}, Ls/f;->n()Ls/j;

    move-result-object v12

    iput v1, v12, Ls/j;->g:I

    invoke-virtual {v11, v9, v8, v12, v10}, Ls/c;->f(Ls/j;Ls/j;Ls/j;I)Ls/c;

    invoke-virtual {p1, v11}, Ls/f;->c(Ls/c;)V

    .line 4
    :goto_f
    iget-object v9, p2, Lu/d;->i:Ls/j;

    iget v10, p0, Lu/a;->u0:I

    add-int/2addr v10, v7

    invoke-virtual {p1, v9, v8, v10, v6}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    :goto_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_1b
    iget p2, p0, Lu/a;->s0:I

    const/16 v0, 0x8

    if-nez p2, :cond_1c

    iget-object p2, p0, Lu/e;->K:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object v2, p0, Lu/e;->I:Lu/d;

    iget-object v2, v2, Lu/d;->i:Ls/j;

    invoke-virtual {p1, p2, v2, v1, v0}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    iget-object p2, p0, Lu/e;->I:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object v0, p0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->K:Lu/d;

    iget-object v0, v0, Lu/d;->i:Ls/j;

    invoke-virtual {p1, p2, v0, v1, v5}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    iget-object p2, p0, Lu/e;->I:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object p0, p0, Lu/e;->U:Lu/e;

    iget-object p0, p0, Lu/e;->I:Lu/d;

    goto :goto_11

    :cond_1c
    if-ne p2, v3, :cond_1d

    iget-object p2, p0, Lu/e;->I:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object v2, p0, Lu/e;->K:Lu/d;

    iget-object v2, v2, Lu/d;->i:Ls/j;

    invoke-virtual {p1, p2, v2, v1, v0}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    iget-object p2, p0, Lu/e;->I:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object v0, p0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->I:Lu/d;

    iget-object v0, v0, Lu/d;->i:Ls/j;

    invoke-virtual {p1, p2, v0, v1, v5}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    iget-object p2, p0, Lu/e;->I:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object p0, p0, Lu/e;->U:Lu/e;

    iget-object p0, p0, Lu/e;->K:Lu/d;

    goto :goto_11

    :cond_1d
    if-ne p2, v2, :cond_1e

    iget-object p2, p0, Lu/e;->L:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object v2, p0, Lu/e;->J:Lu/d;

    iget-object v2, v2, Lu/d;->i:Ls/j;

    invoke-virtual {p1, p2, v2, v1, v0}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    iget-object p2, p0, Lu/e;->J:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object v0, p0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->L:Lu/d;

    iget-object v0, v0, Lu/d;->i:Ls/j;

    invoke-virtual {p1, p2, v0, v1, v5}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    iget-object p2, p0, Lu/e;->J:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object p0, p0, Lu/e;->U:Lu/e;

    iget-object p0, p0, Lu/e;->J:Lu/d;

    goto :goto_11

    :cond_1e
    if-ne p2, v4, :cond_1f

    iget-object p2, p0, Lu/e;->J:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object v2, p0, Lu/e;->L:Lu/d;

    iget-object v2, v2, Lu/d;->i:Ls/j;

    invoke-virtual {p1, p2, v2, v1, v0}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    iget-object p2, p0, Lu/e;->J:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object v0, p0, Lu/e;->U:Lu/e;

    iget-object v0, v0, Lu/e;->J:Lu/d;

    iget-object v0, v0, Lu/d;->i:Ls/j;

    invoke-virtual {p1, p2, v0, v1, v5}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    iget-object p2, p0, Lu/e;->J:Lu/d;

    iget-object p2, p2, Lu/d;->i:Ls/j;

    iget-object p0, p0, Lu/e;->U:Lu/e;

    iget-object p0, p0, Lu/e;->L:Lu/d;

    :goto_11
    iget-object p0, p0, Lu/d;->i:Ls/j;

    invoke-virtual {p1, p2, p0, v1, v1}, Ls/f;->d(Ls/j;Ls/j;II)Ls/c;

    :cond_1f
    return-void
.end method

.method public e()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, "[Barrier] "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1
    iget-object v1, p0, Lu/e;->i0:Ljava/lang/String;

    const-string v2, " {"

    .line 2
    invoke-static {v0, v1, v2}, Ls/b;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lu/i;->r0:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lu/i;->q0:[Lu/e;

    aget-object v2, v2, v1

    if-lez v1, :cond_0

    const-string v3, ", "

    invoke-static {v0, v3}, Ll/f;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3
    iget-object v2, v2, Lu/e;->i0:Ljava/lang/String;

    .line 4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const-string p0, "}"

    invoke-static {v0, p0}, Ll/f;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
