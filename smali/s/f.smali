.class public Ls/f;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ls/f$a;
    }
.end annotation


# static fields
.field public static p:Z = false

.field public static q:I = 0x3e8

.field public static r:J


# instance fields
.field public a:Z

.field public b:I

.field public c:Ls/f$a;

.field public d:I

.field public e:I

.field public f:[Ls/c;

.field public g:Z

.field public h:[Z

.field public i:I

.field public j:I

.field public k:I

.field public final l:Ls/e;

.field public m:[Ls/j;

.field public n:I

.field public o:Ls/f$a;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ls/f;->a:Z

    iput v0, p0, Ls/f;->b:I

    const/16 v1, 0x20

    iput v1, p0, Ls/f;->d:I

    iput v1, p0, Ls/f;->e:I

    const/4 v2, 0x0

    iput-object v2, p0, Ls/f;->f:[Ls/c;

    iput-boolean v0, p0, Ls/f;->g:Z

    new-array v2, v1, [Z

    iput-object v2, p0, Ls/f;->h:[Z

    const/4 v2, 0x1

    iput v2, p0, Ls/f;->i:I

    iput v0, p0, Ls/f;->j:I

    iput v1, p0, Ls/f;->k:I

    sget v2, Ls/f;->q:I

    new-array v2, v2, [Ls/j;

    iput-object v2, p0, Ls/f;->m:[Ls/j;

    iput v0, p0, Ls/f;->n:I

    new-array v1, v1, [Ls/c;

    iput-object v1, p0, Ls/f;->f:[Ls/c;

    invoke-virtual {p0}, Ls/f;->t()V

    new-instance v1, Ls/e;

    invoke-direct {v1, v0}, Ls/e;-><init>(I)V

    iput-object v1, p0, Ls/f;->l:Ls/e;

    new-instance v0, Ls/h;

    invoke-direct {v0, v1}, Ls/h;-><init>(Ls/e;)V

    iput-object v0, p0, Ls/f;->c:Ls/f$a;

    new-instance v0, Ls/c;

    invoke-direct {v0, v1}, Ls/c;-><init>(Ls/e;)V

    iput-object v0, p0, Ls/f;->o:Ls/f$a;

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/String;)Ls/j;
    .locals 2

    iget-object p2, p0, Ls/f;->l:Ls/e;

    iget-object p2, p2, Ls/e;->c:Ljava/lang/Object;

    check-cast p2, Ls/g;

    invoke-virtual {p2}, Ls/g;->a()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ls/j;

    if-nez p2, :cond_0

    new-instance p2, Ls/j;

    invoke-direct {p2, p1}, Ls/j;-><init>(I)V

    goto :goto_0

    .line 1
    :cond_0
    invoke-virtual {p2}, Ls/j;->c()V

    .line 2
    :goto_0
    iput p1, p2, Ls/j;->l:I

    .line 3
    iget p1, p0, Ls/f;->n:I

    sget v0, Ls/f;->q:I

    if-lt p1, v0, :cond_1

    mul-int/lit8 v0, v0, 0x2

    sput v0, Ls/f;->q:I

    iget-object p1, p0, Ls/f;->m:[Ls/j;

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ls/j;

    iput-object p1, p0, Ls/f;->m:[Ls/j;

    :cond_1
    iget-object p1, p0, Ls/f;->m:[Ls/j;

    iget v0, p0, Ls/f;->n:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ls/f;->n:I

    aput-object p2, p1, v0

    return-object p2
.end method

.method public b(Ls/j;Ls/j;IFLs/j;Ls/j;II)V
    .locals 6

    invoke-virtual {p0}, Ls/f;->m()Ls/c;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-ne p2, p5, :cond_0

    .line 1
    iget-object p3, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p3, p1, v1}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, p6, v1}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    const/high16 p3, -0x40000000    # -2.0f

    invoke-interface {p1, p2, p3}, Ls/c$a;->i(Ls/j;F)V

    goto :goto_2

    :cond_0
    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v2, p4, v2

    const/high16 v3, -0x40800000    # -1.0f

    if-nez v2, :cond_2

    iget-object p4, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p4, p1, v1}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, p2, v3}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, p5, v3}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, p6, v1}, Ls/c$a;->i(Ls/j;F)V

    if-gtz p3, :cond_1

    if-lez p7, :cond_6

    :cond_1
    neg-int p1, p3

    add-int/2addr p1, p7

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    cmpg-float v2, p4, v2

    if-gtz v2, :cond_3

    iget-object p4, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p4, p1, v3}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, p2, v1}, Ls/c$a;->i(Ls/j;F)V

    int-to-float p1, p3

    goto :goto_1

    :cond_3
    cmpl-float v2, p4, v1

    if-ltz v2, :cond_4

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, p6, v3}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, p5, v1}, Ls/c$a;->i(Ls/j;F)V

    neg-int p1, p7

    :goto_0
    int-to-float p1, p1

    :goto_1
    iput p1, v0, Ls/c;->b:F

    goto :goto_2

    :cond_4
    iget-object v2, v0, Ls/c;->d:Ls/c$a;

    sub-float v4, v1, p4

    mul-float v5, v4, v1

    invoke-interface {v2, p1, v5}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    mul-float v2, v4, v3

    invoke-interface {p1, p2, v2}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    mul-float/2addr v3, p4

    invoke-interface {p1, p5, v3}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    mul-float/2addr v1, p4

    invoke-interface {p1, p6, v1}, Ls/c$a;->i(Ls/j;F)V

    if-gtz p3, :cond_5

    if-lez p7, :cond_6

    :cond_5
    neg-int p1, p3

    int-to-float p1, p1

    mul-float/2addr p1, v4

    int-to-float p2, p7

    mul-float/2addr p2, p4

    add-float/2addr p2, p1

    iput p2, v0, Ls/c;->b:F

    :cond_6
    :goto_2
    const/16 p1, 0x8

    if-eq p8, p1, :cond_7

    .line 2
    invoke-virtual {v0, p0, p8}, Ls/c;->c(Ls/f;I)Ls/c;

    :cond_7
    invoke-virtual {p0, v0}, Ls/f;->c(Ls/c;)V

    return-void
.end method

.method public c(Ls/c;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Ls/f;->j:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iget v4, v0, Ls/f;->k:I

    if-ge v2, v4, :cond_0

    iget v2, v0, Ls/f;->i:I

    add-int/2addr v2, v3

    iget v4, v0, Ls/f;->e:I

    if-lt v2, v4, :cond_1

    :cond_0
    invoke-virtual/range {p0 .. p0}, Ls/f;->p()V

    :cond_1
    iget-boolean v2, v1, Ls/c;->e:Z

    if-nez v2, :cond_1f

    .line 1
    iget-object v2, v0, Ls/f;->f:[Ls/c;

    array-length v2, v2

    const/4 v5, -0x1

    if-nez v2, :cond_2

    goto :goto_5

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_8

    iget-object v6, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v6}, Ls/c$a;->k()I

    move-result v6

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_4

    iget-object v8, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v8, v7}, Ls/c$a;->d(I)Ls/j;

    move-result-object v8

    iget v9, v8, Ls/j;->f:I

    if-ne v9, v5, :cond_3

    iget-boolean v9, v8, Ls/j;->i:Z

    if-nez v9, :cond_3

    goto :goto_2

    :cond_3
    iget-object v9, v1, Ls/c;->c:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    iget-object v6, v1, Ls/c;->c:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_7

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v6, :cond_6

    iget-object v8, v1, Ls/c;->c:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ls/j;

    iget-boolean v9, v8, Ls/j;->i:Z

    if-eqz v9, :cond_5

    invoke-virtual {v1, v0, v8, v3}, Ls/c;->k(Ls/f;Ls/j;Z)V

    goto :goto_4

    :cond_5
    iget-object v9, v0, Ls/f;->f:[Ls/c;

    iget v8, v8, Ls/j;->f:I

    aget-object v8, v9, v8

    invoke-virtual {v1, v0, v8, v3}, Ls/c;->l(Ls/f;Ls/c;Z)V

    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_6
    iget-object v6, v1, Ls/c;->c:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    goto :goto_0

    :cond_7
    move v2, v3

    goto :goto_0

    :cond_8
    iget-object v2, v1, Ls/c;->a:Ls/j;

    if-eqz v2, :cond_9

    iget-object v2, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v2}, Ls/c$a;->k()I

    move-result v2

    if-nez v2, :cond_9

    iput-boolean v3, v1, Ls/c;->e:Z

    iput-boolean v3, v0, Ls/f;->a:Z

    .line 2
    :cond_9
    :goto_5
    invoke-virtual/range {p1 .. p1}, Ls/c;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a

    return-void

    .line 3
    :cond_a
    iget v2, v1, Ls/c;->b:F

    const/4 v6, 0x0

    cmpg-float v7, v2, v6

    if-gez v7, :cond_b

    const/high16 v7, -0x40800000    # -1.0f

    mul-float/2addr v2, v7

    iput v2, v1, Ls/c;->b:F

    iget-object v2, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v2}, Ls/c$a;->j()V

    .line 4
    :cond_b
    iget-object v2, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v2}, Ls/c$a;->k()I

    move-result v2

    const/4 v7, 0x0

    move v11, v6

    move v13, v11

    move-object v9, v7

    move-object v10, v9

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_6
    if-ge v8, v2, :cond_12

    iget-object v15, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v15, v8}, Ls/c$a;->a(I)F

    move-result v15

    iget-object v4, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v4, v8}, Ls/c$a;->d(I)Ls/j;

    move-result-object v4

    iget v5, v4, Ls/j;->l:I

    if-ne v5, v3, :cond_e

    if-nez v9, :cond_c

    goto :goto_7

    :cond_c
    cmpl-float v5, v11, v15

    if-lez v5, :cond_d

    :goto_7
    invoke-virtual {v1, v4}, Ls/c;->h(Ls/j;)Z

    move-result v5

    move v12, v5

    goto :goto_8

    :cond_d
    if-nez v12, :cond_11

    invoke-virtual {v1, v4}, Ls/c;->h(Ls/j;)Z

    move-result v5

    if-eqz v5, :cond_11

    move v12, v3

    :goto_8
    move-object v9, v4

    move v11, v15

    goto :goto_b

    :cond_e
    if-nez v9, :cond_11

    cmpg-float v5, v15, v6

    if-gez v5, :cond_11

    if-nez v10, :cond_f

    goto :goto_9

    :cond_f
    cmpl-float v5, v13, v15

    if-lez v5, :cond_10

    :goto_9
    invoke-virtual {v1, v4}, Ls/c;->h(Ls/j;)Z

    move-result v5

    move v14, v5

    goto :goto_a

    :cond_10
    if-nez v14, :cond_11

    invoke-virtual {v1, v4}, Ls/c;->h(Ls/j;)Z

    move-result v5

    if-eqz v5, :cond_11

    move v14, v3

    :goto_a
    move-object v10, v4

    move v13, v15

    :cond_11
    :goto_b
    add-int/lit8 v8, v8, 0x1

    const/4 v5, -0x1

    goto :goto_6

    :cond_12
    if-eqz v9, :cond_13

    goto :goto_c

    :cond_13
    move-object v9, v10

    :goto_c
    if-nez v9, :cond_14

    move v2, v3

    goto :goto_d

    .line 5
    :cond_14
    invoke-virtual {v1, v9}, Ls/c;->j(Ls/j;)V

    const/4 v2, 0x0

    :goto_d
    iget-object v4, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v4}, Ls/c$a;->k()I

    move-result v4

    if-nez v4, :cond_15

    iput-boolean v3, v1, Ls/c;->e:Z

    :cond_15
    if-eqz v2, :cond_1b

    .line 6
    iget v2, v0, Ls/f;->i:I

    add-int/2addr v2, v3

    iget v4, v0, Ls/f;->e:I

    if-lt v2, v4, :cond_16

    invoke-virtual/range {p0 .. p0}, Ls/f;->p()V

    :cond_16
    const/4 v2, 0x3

    invoke-virtual {v0, v2, v7}, Ls/f;->a(ILjava/lang/String;)Ls/j;

    move-result-object v2

    iget v4, v0, Ls/f;->b:I

    add-int/2addr v4, v3

    iput v4, v0, Ls/f;->b:I

    iget v5, v0, Ls/f;->i:I

    add-int/2addr v5, v3

    iput v5, v0, Ls/f;->i:I

    iput v4, v2, Ls/j;->e:I

    iget-object v5, v0, Ls/f;->l:Ls/e;

    iget-object v5, v5, Ls/e;->d:Ljava/lang/Object;

    check-cast v5, [Ls/j;

    aput-object v2, v5, v4

    .line 7
    iput-object v2, v1, Ls/c;->a:Ls/j;

    iget v4, v0, Ls/f;->j:I

    invoke-virtual/range {p0 .. p1}, Ls/f;->i(Ls/c;)V

    iget v5, v0, Ls/f;->j:I

    add-int/2addr v4, v3

    if-ne v5, v4, :cond_1b

    iget-object v4, v0, Ls/f;->o:Ls/f$a;

    check-cast v4, Ls/c;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    iput-object v7, v4, Ls/c;->a:Ls/j;

    iget-object v5, v4, Ls/c;->d:Ls/c$a;

    invoke-interface {v5}, Ls/c$a;->clear()V

    const/4 v5, 0x0

    :goto_e
    iget-object v8, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v8}, Ls/c$a;->k()I

    move-result v8

    if-ge v5, v8, :cond_17

    iget-object v8, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v8, v5}, Ls/c$a;->d(I)Ls/j;

    move-result-object v8

    iget-object v9, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v9, v5}, Ls/c$a;->a(I)F

    move-result v9

    iget-object v10, v4, Ls/c;->d:Ls/c$a;

    invoke-interface {v10, v8, v9, v3}, Ls/c$a;->h(Ls/j;FZ)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    .line 9
    :cond_17
    iget-object v4, v0, Ls/f;->o:Ls/f$a;

    invoke-virtual {v0, v4}, Ls/f;->s(Ls/f$a;)I

    iget v4, v2, Ls/j;->f:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1a

    iget-object v4, v1, Ls/c;->a:Ls/j;

    if-ne v4, v2, :cond_18

    .line 10
    invoke-virtual {v1, v7, v2}, Ls/c;->i([ZLs/j;)Ls/j;

    move-result-object v2

    if-eqz v2, :cond_18

    .line 11
    invoke-virtual {v1, v2}, Ls/c;->j(Ls/j;)V

    :cond_18
    iget-boolean v2, v1, Ls/c;->e:Z

    if-nez v2, :cond_19

    iget-object v2, v1, Ls/c;->a:Ls/j;

    invoke-virtual {v2, v0, v1}, Ls/j;->e(Ls/f;Ls/c;)V

    :cond_19
    iget-object v2, v0, Ls/f;->l:Ls/e;

    iget-object v2, v2, Ls/e;->b:Ljava/lang/Object;

    check-cast v2, Ls/g;

    invoke-virtual {v2, v1}, Ls/g;->c(Ljava/lang/Object;)Z

    iget v2, v0, Ls/f;->j:I

    sub-int/2addr v2, v3

    iput v2, v0, Ls/f;->j:I

    :cond_1a
    move v2, v3

    goto :goto_f

    :cond_1b
    const/4 v2, 0x0

    .line 12
    :goto_f
    iget-object v4, v1, Ls/c;->a:Ls/j;

    if-eqz v4, :cond_1c

    iget v4, v4, Ls/j;->l:I

    if-eq v4, v3, :cond_1d

    iget v4, v1, Ls/c;->b:F

    cmpg-float v4, v4, v6

    if-ltz v4, :cond_1c

    goto :goto_10

    :cond_1c
    const/4 v3, 0x0

    :cond_1d
    :goto_10
    if-nez v3, :cond_1e

    return-void

    :cond_1e
    move v4, v2

    goto :goto_11

    :cond_1f
    const/4 v4, 0x0

    :goto_11
    if-nez v4, :cond_20

    .line 13
    invoke-virtual/range {p0 .. p1}, Ls/f;->i(Ls/c;)V

    :cond_20
    return-void
.end method

.method public d(Ls/j;Ls/j;II)Ls/c;
    .locals 4

    const/16 v0, 0x8

    if-ne p4, v0, :cond_0

    iget-boolean v1, p2, Ls/j;->i:Z

    if-eqz v1, :cond_0

    iget v1, p1, Ls/j;->f:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    iget p2, p2, Ls/j;->h:F

    int-to-float p3, p3

    add-float/2addr p2, p3

    invoke-virtual {p1, p0, p2}, Ls/j;->d(Ls/f;F)V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ls/f;->m()Ls/c;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz p3, :cond_2

    if-gez p3, :cond_1

    mul-int/lit8 p3, p3, -0x1

    const/4 v2, 0x1

    :cond_1
    int-to-float p3, p3

    .line 1
    iput p3, v1, Ls/c;->b:F

    :cond_2
    const/high16 p3, -0x40800000    # -1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v2, :cond_3

    iget-object v2, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v2, p1, p3}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, p2, v3}, Ls/c$a;->i(Ls/j;F)V

    goto :goto_0

    :cond_3
    iget-object v2, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {v2, p1, v3}, Ls/c$a;->i(Ls/j;F)V

    iget-object p1, v1, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, p2, p3}, Ls/c$a;->i(Ls/j;F)V

    :goto_0
    if-eq p4, v0, :cond_4

    .line 2
    invoke-virtual {v1, p0, p4}, Ls/c;->c(Ls/f;I)Ls/c;

    :cond_4
    invoke-virtual {p0, v1}, Ls/f;->c(Ls/c;)V

    return-object v1
.end method

.method public e(Ls/j;I)V
    .locals 4

    iget v0, p1, Ls/j;->f:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    int-to-float p2, p2

    invoke-virtual {p1, p0, p2}, Ls/j;->d(Ls/f;F)V

    const/4 p1, 0x0

    :goto_0
    iget p2, p0, Ls/f;->b:I

    add-int/2addr p2, v2

    if-ge p1, p2, :cond_0

    iget-object p2, p0, Ls/f;->l:Ls/e;

    iget-object p2, p2, Ls/e;->d:Ljava/lang/Object;

    check-cast p2, [Ls/j;

    aget-object p2, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    if-eq v0, v1, :cond_5

    iget-object v3, p0, Ls/f;->f:[Ls/c;

    aget-object v0, v3, v0

    iget-boolean v3, v0, Ls/c;->e:Z

    if-eqz v3, :cond_2

    :goto_1
    int-to-float p0, p2

    iput p0, v0, Ls/c;->b:F

    goto :goto_4

    :cond_2
    iget-object v3, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {v3}, Ls/c$a;->k()I

    move-result v3

    if-nez v3, :cond_3

    iput-boolean v2, v0, Ls/c;->e:Z

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ls/f;->m()Ls/c;

    move-result-object v0

    if-gez p2, :cond_4

    mul-int/2addr p2, v1

    int-to-float p2, p2

    .line 1
    iput p2, v0, Ls/c;->b:F

    iget-object p2, v0, Ls/c;->d:Ls/c$a;

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_4
    int-to-float p2, p2

    iput p2, v0, Ls/c;->b:F

    iget-object p2, v0, Ls/c;->d:Ls/c$a;

    const/high16 v1, -0x40800000    # -1.0f

    :goto_2
    invoke-interface {p2, p1, v1}, Ls/c$a;->i(Ls/j;F)V

    goto :goto_3

    .line 2
    :cond_5
    invoke-virtual {p0}, Ls/f;->m()Ls/c;

    move-result-object v0

    .line 3
    iput-object p1, v0, Ls/c;->a:Ls/j;

    int-to-float p2, p2

    iput p2, p1, Ls/j;->h:F

    iput p2, v0, Ls/c;->b:F

    iput-boolean v2, v0, Ls/c;->e:Z

    .line 4
    :goto_3
    invoke-virtual {p0, v0}, Ls/f;->c(Ls/c;)V

    :goto_4
    return-void
.end method

.method public f(Ls/j;Ls/j;II)V
    .locals 3

    invoke-virtual {p0}, Ls/f;->m()Ls/c;

    move-result-object v0

    invoke-virtual {p0}, Ls/f;->n()Ls/j;

    move-result-object v1

    const/4 v2, 0x0

    iput v2, v1, Ls/j;->g:I

    invoke-virtual {v0, p1, p2, v1, p3}, Ls/c;->e(Ls/j;Ls/j;Ls/j;I)Ls/c;

    const/16 p1, 0x8

    if-eq p4, p1, :cond_0

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, v1}, Ls/c$a;->e(Ls/j;)F

    move-result p1

    const/high16 p2, -0x40800000    # -1.0f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    const/4 p2, 0x0

    .line 1
    invoke-virtual {p0, p4, p2}, Ls/f;->k(ILjava/lang/String;)Ls/j;

    move-result-object p2

    .line 2
    iget-object p3, v0, Ls/c;->d:Ls/c$a;

    int-to-float p1, p1

    invoke-interface {p3, p2, p1}, Ls/c$a;->i(Ls/j;F)V

    .line 3
    :cond_0
    invoke-virtual {p0, v0}, Ls/f;->c(Ls/c;)V

    return-void
.end method

.method public g(Ls/j;Ls/j;II)V
    .locals 3

    invoke-virtual {p0}, Ls/f;->m()Ls/c;

    move-result-object v0

    invoke-virtual {p0}, Ls/f;->n()Ls/j;

    move-result-object v1

    const/4 v2, 0x0

    iput v2, v1, Ls/j;->g:I

    invoke-virtual {v0, p1, p2, v1, p3}, Ls/c;->f(Ls/j;Ls/j;Ls/j;I)Ls/c;

    const/16 p1, 0x8

    if-eq p4, p1, :cond_0

    iget-object p1, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p1, v1}, Ls/c$a;->e(Ls/j;)F

    move-result p1

    const/high16 p2, -0x40800000    # -1.0f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    const/4 p2, 0x0

    .line 1
    invoke-virtual {p0, p4, p2}, Ls/f;->k(ILjava/lang/String;)Ls/j;

    move-result-object p2

    .line 2
    iget-object p3, v0, Ls/c;->d:Ls/c$a;

    int-to-float p1, p1

    invoke-interface {p3, p2, p1}, Ls/c$a;->i(Ls/j;F)V

    .line 3
    :cond_0
    invoke-virtual {p0, v0}, Ls/f;->c(Ls/c;)V

    return-void
.end method

.method public h(Ls/j;Ls/j;Ls/j;Ls/j;FI)V
    .locals 7

    invoke-virtual {p0}, Ls/f;->m()Ls/c;

    move-result-object v6

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Ls/c;->d(Ls/j;Ls/j;Ls/j;Ls/j;F)Ls/c;

    const/16 p1, 0x8

    if-eq p6, p1, :cond_0

    invoke-virtual {v6, p0, p6}, Ls/c;->c(Ls/f;I)Ls/c;

    :cond_0
    invoke-virtual {p0, v6}, Ls/f;->c(Ls/c;)V

    return-void
.end method

.method public final i(Ls/c;)V
    .locals 7

    iget-boolean v0, p1, Ls/c;->e:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Ls/c;->a:Ls/j;

    iget p1, p1, Ls/c;->b:F

    invoke-virtual {v0, p0, p1}, Ls/j;->d(Ls/f;F)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ls/f;->f:[Ls/c;

    iget v1, p0, Ls/f;->j:I

    aput-object p1, v0, v1

    iget-object v0, p1, Ls/c;->a:Ls/j;

    iput v1, v0, Ls/j;->f:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ls/f;->j:I

    invoke-virtual {v0, p0, p1}, Ls/j;->e(Ls/f;Ls/c;)V

    :goto_0
    iget-boolean p1, p0, Ls/f;->a:Z

    if-eqz p1, :cond_7

    const/4 p1, 0x0

    move v0, p1

    :goto_1
    iget v1, p0, Ls/f;->j:I

    if-ge v0, v1, :cond_6

    iget-object v1, p0, Ls/f;->f:[Ls/c;

    aget-object v1, v1, v0

    if-nez v1, :cond_1

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "WTF"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_1
    iget-object v1, p0, Ls/f;->f:[Ls/c;

    aget-object v2, v1, v0

    if-eqz v2, :cond_5

    aget-object v2, v1, v0

    iget-boolean v2, v2, Ls/c;->e:Z

    if-eqz v2, :cond_5

    aget-object v1, v1, v0

    iget-object v2, v1, Ls/c;->a:Ls/j;

    iget v3, v1, Ls/c;->b:F

    invoke-virtual {v2, p0, v3}, Ls/j;->d(Ls/f;F)V

    iget-object v2, p0, Ls/f;->l:Ls/e;

    iget-object v2, v2, Ls/e;->b:Ljava/lang/Object;

    check-cast v2, Ls/g;

    invoke-virtual {v2, v1}, Ls/g;->c(Ljava/lang/Object;)Z

    iget-object v1, p0, Ls/f;->f:[Ls/c;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v1, v0, 0x1

    move v3, v1

    :goto_2
    iget v4, p0, Ls/f;->j:I

    if-ge v1, v4, :cond_3

    iget-object v3, p0, Ls/f;->f:[Ls/c;

    add-int/lit8 v4, v1, -0x1

    aget-object v5, v3, v1

    aput-object v5, v3, v4

    aget-object v5, v3, v4

    iget-object v5, v5, Ls/c;->a:Ls/j;

    iget v5, v5, Ls/j;->f:I

    if-ne v5, v1, :cond_2

    aget-object v3, v3, v4

    iget-object v3, v3, Ls/c;->a:Ls/j;

    iput v4, v3, Ls/j;->f:I

    :cond_2
    add-int/lit8 v3, v1, 0x1

    move v6, v3

    move v3, v1

    move v1, v6

    goto :goto_2

    :cond_3
    if-ge v3, v4, :cond_4

    iget-object v1, p0, Ls/f;->f:[Ls/c;

    aput-object v2, v1, v3

    :cond_4
    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Ls/f;->j:I

    add-int/lit8 v0, v0, -0x1

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_6
    iput-boolean p1, p0, Ls/f;->a:Z

    :cond_7
    return-void
.end method

.method public final j()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Ls/f;->j:I

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Ls/f;->f:[Ls/c;

    aget-object v1, v1, v0

    iget-object v2, v1, Ls/c;->a:Ls/j;

    iget v1, v1, Ls/c;->b:F

    iput v1, v2, Ls/j;->h:F

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public k(ILjava/lang/String;)Ls/j;
    .locals 2

    iget v0, p0, Ls/f;->i:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Ls/f;->e:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ls/f;->p()V

    :cond_0
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p2}, Ls/f;->a(ILjava/lang/String;)Ls/j;

    move-result-object p2

    iget v0, p0, Ls/f;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ls/f;->b:I

    iget v1, p0, Ls/f;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ls/f;->i:I

    iput v0, p2, Ls/j;->e:I

    iput p1, p2, Ls/j;->g:I

    iget-object p1, p0, Ls/f;->l:Ls/e;

    iget-object p1, p1, Ls/e;->d:Ljava/lang/Object;

    check-cast p1, [Ls/j;

    aput-object p2, p1, v0

    iget-object p0, p0, Ls/f;->c:Ls/f$a;

    invoke-interface {p0, p2}, Ls/f$a;->a(Ls/j;)V

    return-object p2
.end method

.method public l(Ljava/lang/Object;)Ls/j;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    iget v1, p0, Ls/f;->i:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iget v3, p0, Ls/f;->e:I

    if-lt v1, v3, :cond_1

    invoke-virtual {p0}, Ls/f;->p()V

    :cond_1
    instance-of v1, p1, Lu/d;

    if-eqz v1, :cond_5

    check-cast p1, Lu/d;

    .line 1
    iget-object v0, p1, Lu/d;->i:Ls/j;

    if-nez v0, :cond_2

    .line 2
    invoke-virtual {p1}, Lu/d;->i()V

    .line 3
    iget-object p1, p1, Lu/d;->i:Ls/j;

    move-object v0, p1

    .line 4
    :cond_2
    iget p1, v0, Ls/j;->e:I

    const/4 v1, -0x1

    if-eq p1, v1, :cond_3

    iget v3, p0, Ls/f;->b:I

    if-gt p1, v3, :cond_3

    iget-object v3, p0, Ls/f;->l:Ls/e;

    iget-object v3, v3, Ls/e;->d:Ljava/lang/Object;

    check-cast v3, [Ls/j;

    aget-object v3, v3, p1

    if-nez v3, :cond_5

    :cond_3
    if-eq p1, v1, :cond_4

    invoke-virtual {v0}, Ls/j;->c()V

    :cond_4
    iget p1, p0, Ls/f;->b:I

    add-int/2addr p1, v2

    iput p1, p0, Ls/f;->b:I

    iget v1, p0, Ls/f;->i:I

    add-int/2addr v1, v2

    iput v1, p0, Ls/f;->i:I

    iput p1, v0, Ls/j;->e:I

    iput v2, v0, Ls/j;->l:I

    iget-object p0, p0, Ls/f;->l:Ls/e;

    iget-object p0, p0, Ls/e;->d:Ljava/lang/Object;

    check-cast p0, [Ls/j;

    aput-object v0, p0, p1

    :cond_5
    return-object v0
.end method

.method public m()Ls/c;
    .locals 5

    iget-object v0, p0, Ls/f;->l:Ls/e;

    iget-object v0, v0, Ls/e;->b:Ljava/lang/Object;

    check-cast v0, Ls/g;

    invoke-virtual {v0}, Ls/g;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ls/c;

    if-nez v0, :cond_0

    new-instance v0, Ls/c;

    iget-object p0, p0, Ls/f;->l:Ls/e;

    invoke-direct {v0, p0}, Ls/c;-><init>(Ls/e;)V

    sget-wide v1, Ls/f;->r:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Ls/f;->r:J

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 1
    iput-object p0, v0, Ls/c;->a:Ls/j;

    iget-object p0, v0, Ls/c;->d:Ls/c$a;

    invoke-interface {p0}, Ls/c$a;->clear()V

    const/4 p0, 0x0

    iput p0, v0, Ls/c;->b:F

    const/4 p0, 0x0

    iput-boolean p0, v0, Ls/c;->e:Z

    .line 2
    :goto_0
    sget p0, Ls/j;->p:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Ls/j;->p:I

    return-object v0
.end method

.method public n()Ls/j;
    .locals 3

    iget v0, p0, Ls/f;->i:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Ls/f;->e:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ls/f;->p()V

    :cond_0
    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ls/f;->a(ILjava/lang/String;)Ls/j;

    move-result-object v0

    iget v1, p0, Ls/f;->b:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ls/f;->b:I

    iget v2, p0, Ls/f;->i:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Ls/f;->i:I

    iput v1, v0, Ls/j;->e:I

    iget-object p0, p0, Ls/f;->l:Ls/e;

    iget-object p0, p0, Ls/e;->d:Ljava/lang/Object;

    check-cast p0, [Ls/j;

    aput-object v0, p0, v1

    return-object v0
.end method

.method public o(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lu/d;

    .line 1
    iget-object p0, p1, Lu/d;->i:Ls/j;

    if-eqz p0, :cond_0

    .line 2
    iget p0, p0, Ls/j;->h:F

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final p()V
    .locals 3

    iget v0, p0, Ls/f;->d:I

    mul-int/lit8 v0, v0, 0x2

    iput v0, p0, Ls/f;->d:I

    iget-object v1, p0, Ls/f;->f:[Ls/c;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ls/c;

    iput-object v0, p0, Ls/f;->f:[Ls/c;

    iget-object v0, p0, Ls/f;->l:Ls/e;

    iget-object v1, v0, Ls/e;->d:Ljava/lang/Object;

    check-cast v1, [Ls/j;

    iget v2, p0, Ls/f;->d:I

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ls/j;

    iput-object v1, v0, Ls/e;->d:Ljava/lang/Object;

    iget v0, p0, Ls/f;->d:I

    new-array v1, v0, [Z

    iput-object v1, p0, Ls/f;->h:[Z

    iput v0, p0, Ls/f;->e:I

    iput v0, p0, Ls/f;->k:I

    return-void
.end method

.method public q()V
    .locals 3

    iget-object v0, p0, Ls/f;->c:Ls/f$a;

    invoke-interface {v0}, Ls/f$a;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ls/f;->j()V

    return-void

    :cond_0
    iget-boolean v0, p0, Ls/f;->g:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget v2, p0, Ls/f;->j:I

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Ls/f;->f:[Ls/c;

    aget-object v2, v2, v1

    iget-boolean v2, v2, Ls/c;->e:Z

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Ls/f;->j()V

    goto :goto_3

    :cond_4
    :goto_2
    iget-object v0, p0, Ls/f;->c:Ls/f$a;

    invoke-virtual {p0, v0}, Ls/f;->r(Ls/f$a;)V

    :goto_3
    return-void
.end method

.method public r(Ls/f$a;)V
    .locals 18

    move-object/from16 v0, p0

    const/4 v2, 0x0

    .line 1
    :goto_0
    iget v3, v0, Ls/f;->j:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ge v2, v3, :cond_2

    iget-object v3, v0, Ls/f;->f:[Ls/c;

    aget-object v6, v3, v2

    iget-object v6, v6, Ls/c;->a:Ls/j;

    iget v6, v6, Ls/j;->l:I

    if-ne v6, v5, :cond_0

    goto :goto_1

    :cond_0
    aget-object v3, v3, v2

    iget v3, v3, Ls/c;->b:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    move v2, v5

    goto :goto_2

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_2
    if-eqz v2, :cond_e

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_3
    if-nez v2, :cond_e

    add-int/2addr v3, v5

    const v6, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v7, -0x1

    move v9, v7

    move v10, v9

    const/4 v8, 0x0

    const/4 v11, 0x0

    :goto_4
    iget v12, v0, Ls/f;->j:I

    if-ge v8, v12, :cond_b

    iget-object v12, v0, Ls/f;->f:[Ls/c;

    aget-object v12, v12, v8

    iget-object v13, v12, Ls/c;->a:Ls/j;

    iget v13, v13, Ls/j;->l:I

    if-ne v13, v5, :cond_3

    goto :goto_8

    :cond_3
    iget-boolean v13, v12, Ls/c;->e:Z

    if-eqz v13, :cond_4

    goto :goto_8

    :cond_4
    iget v13, v12, Ls/c;->b:F

    cmpg-float v13, v13, v4

    if-gez v13, :cond_a

    iget-object v13, v12, Ls/c;->d:Ls/c$a;

    invoke-interface {v13}, Ls/c$a;->k()I

    move-result v13

    const/4 v14, 0x0

    :goto_5
    if-ge v14, v13, :cond_a

    iget-object v15, v12, Ls/c;->d:Ls/c$a;

    invoke-interface {v15, v14}, Ls/c$a;->d(I)Ls/j;

    move-result-object v15

    iget-object v1, v12, Ls/c;->d:Ls/c$a;

    invoke-interface {v1, v15}, Ls/c$a;->e(Ls/j;)F

    move-result v1

    cmpg-float v16, v1, v4

    if-gtz v16, :cond_5

    goto :goto_7

    :cond_5
    const/4 v4, 0x0

    :goto_6
    const/16 v5, 0x9

    if-ge v4, v5, :cond_9

    iget-object v5, v15, Ls/j;->j:[F

    aget v5, v5, v4

    div-float/2addr v5, v1

    cmpg-float v17, v5, v6

    if-gez v17, :cond_6

    if-eq v4, v11, :cond_7

    :cond_6
    if-le v4, v11, :cond_8

    :cond_7
    iget v10, v15, Ls/j;->e:I

    move v11, v4

    move v6, v5

    move v9, v8

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_9
    :goto_7
    add-int/lit8 v14, v14, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto :goto_5

    :cond_a
    :goto_8
    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto :goto_4

    :cond_b
    if-eq v9, v7, :cond_c

    iget-object v1, v0, Ls/f;->f:[Ls/c;

    aget-object v1, v1, v9

    iget-object v4, v1, Ls/c;->a:Ls/j;

    iput v7, v4, Ls/j;->f:I

    iget-object v4, v0, Ls/f;->l:Ls/e;

    iget-object v4, v4, Ls/e;->d:Ljava/lang/Object;

    check-cast v4, [Ls/j;

    aget-object v4, v4, v10

    invoke-virtual {v1, v4}, Ls/c;->j(Ls/j;)V

    iget-object v4, v1, Ls/c;->a:Ls/j;

    iput v9, v4, Ls/j;->f:I

    invoke-virtual {v4, v0, v1}, Ls/j;->e(Ls/f;Ls/c;)V

    goto :goto_9

    :cond_c
    const/4 v2, 0x1

    :goto_9
    iget v1, v0, Ls/f;->i:I

    div-int/lit8 v1, v1, 0x2

    if-le v3, v1, :cond_d

    const/4 v2, 0x1

    :cond_d
    const/4 v4, 0x0

    const/4 v5, 0x1

    goto/16 :goto_3

    .line 2
    :cond_e
    invoke-virtual/range {p0 .. p1}, Ls/f;->s(Ls/f$a;)I

    invoke-virtual/range {p0 .. p0}, Ls/f;->j()V

    return-void
.end method

.method public final s(Ls/f$a;)I
    .locals 12

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget v2, p0, Ls/f;->i:I

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Ls/f;->h:[Z

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    move v2, v0

    move v3, v2

    :cond_1
    :goto_1
    if-nez v2, :cond_b

    add-int/lit8 v3, v3, 0x1

    iget v4, p0, Ls/f;->i:I

    mul-int/lit8 v4, v4, 0x2

    if-lt v3, v4, :cond_2

    return v3

    :cond_2
    move-object v4, p1

    check-cast v4, Ls/c;

    .line 1
    iget-object v4, v4, Ls/c;->a:Ls/j;

    if-eqz v4, :cond_3

    .line 2
    iget-object v5, p0, Ls/f;->h:[Z

    iget v4, v4, Ls/j;->e:I

    aput-boolean v1, v5, v4

    :cond_3
    iget-object v4, p0, Ls/f;->h:[Z

    invoke-interface {p1, p0, v4}, Ls/f$a;->b(Ls/f;[Z)Ls/j;

    move-result-object v4

    if-eqz v4, :cond_5

    iget-object v5, p0, Ls/f;->h:[Z

    iget v6, v4, Ls/j;->e:I

    aget-boolean v7, v5, v6

    if-eqz v7, :cond_4

    return v3

    :cond_4
    aput-boolean v1, v5, v6

    :cond_5
    if-eqz v4, :cond_a

    const v5, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v6, -0x1

    move v7, v0

    move v8, v6

    :goto_2
    iget v9, p0, Ls/f;->j:I

    if-ge v7, v9, :cond_9

    iget-object v9, p0, Ls/f;->f:[Ls/c;

    aget-object v9, v9, v7

    iget-object v10, v9, Ls/c;->a:Ls/j;

    iget v10, v10, Ls/j;->l:I

    if-ne v10, v1, :cond_6

    goto :goto_3

    :cond_6
    iget-boolean v10, v9, Ls/c;->e:Z

    if-eqz v10, :cond_7

    goto :goto_3

    .line 3
    :cond_7
    iget-object v10, v9, Ls/c;->d:Ls/c$a;

    invoke-interface {v10, v4}, Ls/c$a;->f(Ls/j;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 4
    iget-object v10, v9, Ls/c;->d:Ls/c$a;

    invoke-interface {v10, v4}, Ls/c$a;->e(Ls/j;)F

    move-result v10

    const/4 v11, 0x0

    cmpg-float v11, v10, v11

    if-gez v11, :cond_8

    iget v9, v9, Ls/c;->b:F

    neg-float v9, v9

    div-float/2addr v9, v10

    cmpg-float v10, v9, v5

    if-gez v10, :cond_8

    move v8, v7

    move v5, v9

    :cond_8
    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_9
    if-le v8, v6, :cond_1

    iget-object v5, p0, Ls/f;->f:[Ls/c;

    aget-object v5, v5, v8

    iget-object v7, v5, Ls/c;->a:Ls/j;

    iput v6, v7, Ls/j;->f:I

    invoke-virtual {v5, v4}, Ls/c;->j(Ls/j;)V

    iget-object v4, v5, Ls/c;->a:Ls/j;

    iput v8, v4, Ls/j;->f:I

    invoke-virtual {v4, p0, v5}, Ls/j;->e(Ls/f;Ls/c;)V

    goto :goto_1

    :cond_a
    move v2, v1

    goto :goto_1

    :cond_b
    return v3
.end method

.method public final t()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Ls/f;->j:I

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Ls/f;->f:[Ls/c;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v2, p0, Ls/f;->l:Ls/e;

    iget-object v2, v2, Ls/e;->b:Ljava/lang/Object;

    check-cast v2, Ls/g;

    invoke-virtual {v2, v1}, Ls/g;->c(Ljava/lang/Object;)Z

    :cond_0
    iget-object v1, p0, Ls/f;->f:[Ls/c;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public u()V
    .locals 9

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Ls/f;->l:Ls/e;

    iget-object v3, v2, Ls/e;->d:Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, [Ls/j;

    array-length v4, v4

    if-ge v1, v4, :cond_1

    check-cast v3, [Ls/j;

    aget-object v2, v3, v1

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ls/j;->c()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget-object v1, v2, Ls/e;->c:Ljava/lang/Object;

    check-cast v1, Ls/g;

    iget-object v2, p0, Ls/f;->m:[Ls/j;

    iget v3, p0, Ls/f;->n:I

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1
    array-length v4, v2

    if-le v3, v4, :cond_2

    array-length v3, v2

    :cond_2
    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_4

    aget-object v5, v2, v4

    iget v6, v1, Ls/g;->c:I

    iget-object v7, v1, Ls/g;->b:[Ljava/lang/Object;

    array-length v8, v7

    if-ge v6, v8, :cond_3

    aput-object v5, v7, v6

    add-int/lit8 v6, v6, 0x1

    iput v6, v1, Ls/g;->c:I

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 2
    :cond_4
    iput v0, p0, Ls/f;->n:I

    iget-object v1, p0, Ls/f;->l:Ls/e;

    iget-object v1, v1, Ls/e;->d:Ljava/lang/Object;

    check-cast v1, [Ls/j;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iput v0, p0, Ls/f;->b:I

    iget-object v1, p0, Ls/f;->c:Ls/f$a;

    invoke-interface {v1}, Ls/f$a;->clear()V

    const/4 v1, 0x1

    iput v1, p0, Ls/f;->i:I

    move v1, v0

    :goto_2
    iget v2, p0, Ls/f;->j:I

    if-ge v1, v2, :cond_6

    iget-object v2, p0, Ls/f;->f:[Ls/c;

    aget-object v3, v2, v1

    if-eqz v3, :cond_5

    aget-object v2, v2, v1

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    invoke-virtual {p0}, Ls/f;->t()V

    iput v0, p0, Ls/f;->j:I

    new-instance v0, Ls/c;

    iget-object v1, p0, Ls/f;->l:Ls/e;

    invoke-direct {v0, v1}, Ls/c;-><init>(Ls/e;)V

    iput-object v0, p0, Ls/f;->o:Ls/f$a;

    return-void
.end method
