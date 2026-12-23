.class public abstract Lv/q;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lv/d;


# instance fields
.field public a:I

.field public b:Lu/e;

.field public c:Lv/n;

.field public d:I

.field public e:Lv/h;

.field public f:I

.field public g:Z

.field public h:Lv/g;

.field public i:Lv/g;

.field public j:I


# direct methods
.method public constructor <init>(Lu/e;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv/h;

    invoke-direct {v0, p0}, Lv/h;-><init>(Lv/q;)V

    iput-object v0, p0, Lv/q;->e:Lv/h;

    const/4 v0, 0x0

    iput v0, p0, Lv/q;->f:I

    iput-boolean v0, p0, Lv/q;->g:Z

    new-instance v0, Lv/g;

    invoke-direct {v0, p0}, Lv/g;-><init>(Lv/q;)V

    iput-object v0, p0, Lv/q;->h:Lv/g;

    new-instance v0, Lv/g;

    invoke-direct {v0, p0}, Lv/g;-><init>(Lv/q;)V

    iput-object v0, p0, Lv/q;->i:Lv/g;

    const/4 v0, 0x1

    iput v0, p0, Lv/q;->j:I

    iput-object p1, p0, Lv/q;->b:Lu/e;

    return-void
.end method


# virtual methods
.method public a(Lv/d;)V
    .locals 0

    return-void
.end method

.method public final b(Lv/g;Lv/g;I)V
    .locals 0

    iget-object p0, p1, Lv/g;->l:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput p3, p1, Lv/g;->f:I

    iget-object p0, p2, Lv/g;->k:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final c(Lv/g;Lv/g;ILv/h;)V
    .locals 1

    iget-object v0, p1, Lv/g;->l:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p1, Lv/g;->l:Ljava/util/List;

    iget-object p0, p0, Lv/q;->e:Lv/h;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput p3, p1, Lv/g;->h:I

    iput-object p4, p1, Lv/g;->i:Lv/h;

    iget-object p0, p2, Lv/g;->k:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p0, p4, Lv/g;->k:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public abstract d()V
.end method

.method public abstract e()V
.end method

.method public abstract f()V
.end method

.method public final g(II)I
    .locals 0

    iget-object p0, p0, Lv/q;->b:Lu/e;

    if-nez p2, :cond_1

    iget p2, p0, Lu/e;->u:I

    iget p0, p0, Lu/e;->t:I

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-lez p2, :cond_0

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_0
    if-eq p0, p1, :cond_3

    goto :goto_0

    :cond_1
    iget p2, p0, Lu/e;->x:I

    iget p0, p0, Lu/e;->w:I

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-lez p2, :cond_2

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_2
    if-eq p0, p1, :cond_3

    :goto_0
    move p1, p0

    :cond_3
    return p1
.end method

.method public final h(Lu/d;)Lv/g;
    .locals 2

    iget-object p0, p1, Lu/d;->f:Lu/d;

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    iget-object v0, p0, Lu/d;->d:Lu/e;

    iget-object p0, p0, Lu/d;->e:Lu/d$a;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_5

    const/4 v1, 0x2

    if-eq p0, v1, :cond_4

    const/4 v1, 0x3

    if-eq p0, v1, :cond_3

    const/4 v1, 0x4

    if-eq p0, v1, :cond_2

    const/4 v1, 0x5

    if-eq p0, v1, :cond_1

    goto :goto_2

    :cond_1
    iget-object p0, v0, Lu/e;->e:Lv/o;

    iget-object p1, p0, Lv/o;->k:Lv/g;

    goto :goto_2

    :cond_2
    iget-object p0, v0, Lu/e;->e:Lv/o;

    goto :goto_0

    :cond_3
    iget-object p0, v0, Lu/e;->d:Lv/m;

    :goto_0
    iget-object p1, p0, Lv/q;->i:Lv/g;

    goto :goto_2

    :cond_4
    iget-object p0, v0, Lu/e;->e:Lv/o;

    goto :goto_1

    :cond_5
    iget-object p0, v0, Lu/e;->d:Lv/m;

    :goto_1
    iget-object p1, p0, Lv/q;->h:Lv/g;

    :goto_2
    return-object p1
.end method

.method public final i(Lu/d;I)Lv/g;
    .locals 1

    iget-object p0, p1, Lu/d;->f:Lu/d;

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    iget-object v0, p0, Lu/d;->d:Lu/e;

    if-nez p2, :cond_1

    iget-object p2, v0, Lu/e;->d:Lv/m;

    goto :goto_0

    :cond_1
    iget-object p2, v0, Lu/e;->e:Lv/o;

    :goto_0
    iget-object p0, p0, Lu/d;->e:Lu/d$a;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object p1, p2, Lv/q;->i:Lv/g;

    goto :goto_1

    :cond_3
    iget-object p1, p2, Lv/q;->h:Lv/g;

    :goto_1
    return-object p1
.end method

.method public j()J
    .locals 2

    iget-object p0, p0, Lv/q;->e:Lv/h;

    iget-boolean v0, p0, Lv/g;->j:Z

    if-eqz v0, :cond_0

    iget p0, p0, Lv/g;->g:I

    int-to-long v0, p0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public abstract k()Z
.end method

.method public l(Lu/d;Lu/d;I)V
    .locals 12

    invoke-virtual {p0, p1}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v0

    invoke-virtual {p0, p2}, Lv/q;->h(Lu/d;)Lv/g;

    move-result-object v1

    iget-boolean v2, v0, Lv/g;->j:Z

    if-eqz v2, :cond_f

    iget-boolean v2, v1, Lv/g;->j:Z

    if-nez v2, :cond_0

    goto/16 :goto_6

    :cond_0
    iget v2, v0, Lv/g;->g:I

    invoke-virtual {p1}, Lu/d;->d()I

    move-result p1

    add-int/2addr p1, v2

    iget v2, v1, Lv/g;->g:I

    invoke-virtual {p2}, Lu/d;->d()I

    move-result p2

    sub-int/2addr v2, p2

    sub-int p2, v2, p1

    iget-object v3, p0, Lv/q;->e:Lv/h;

    iget-boolean v4, v3, Lv/g;->j:Z

    const/high16 v5, 0x3f000000    # 0.5f

    if-nez v4, :cond_a

    iget v4, p0, Lv/q;->d:I

    const/4 v6, 0x3

    if-ne v4, v6, :cond_a

    .line 1
    iget v4, p0, Lv/q;->a:I

    if-eqz v4, :cond_9

    const/4 v7, 0x1

    if-eq v4, v7, :cond_8

    const/4 v8, 0x2

    if-eq v4, v8, :cond_5

    if-eq v4, v6, :cond_1

    goto/16 :goto_4

    :cond_1
    iget-object v4, p0, Lv/q;->b:Lu/e;

    iget-object v8, v4, Lu/e;->d:Lv/m;

    iget v9, v8, Lv/q;->d:I

    if-ne v9, v6, :cond_2

    iget v9, v8, Lv/q;->a:I

    if-ne v9, v6, :cond_2

    iget-object v9, v4, Lu/e;->e:Lv/o;

    iget v10, v9, Lv/q;->d:I

    if-ne v10, v6, :cond_2

    iget v9, v9, Lv/q;->a:I

    if-ne v9, v6, :cond_2

    goto :goto_4

    :cond_2
    if-nez p3, :cond_3

    iget-object v8, v4, Lu/e;->e:Lv/o;

    :cond_3
    iget-object v6, v8, Lv/q;->e:Lv/h;

    iget-boolean v8, v6, Lv/g;->j:Z

    if-eqz v8, :cond_a

    .line 2
    iget v4, v4, Lu/e;->X:F

    if-ne p3, v7, :cond_4

    .line 3
    iget v6, v6, Lv/g;->g:I

    int-to-float v6, v6

    div-float/2addr v6, v4

    add-float/2addr v6, v5

    float-to-int v4, v6

    goto :goto_3

    :cond_4
    iget v6, v6, Lv/g;->g:I

    int-to-float v6, v6

    mul-float/2addr v4, v6

    add-float/2addr v4, v5

    float-to-int v4, v4

    goto :goto_3

    :cond_5
    iget-object v4, p0, Lv/q;->b:Lu/e;

    .line 4
    iget-object v6, v4, Lu/e;->U:Lu/e;

    if-eqz v6, :cond_a

    if-nez p3, :cond_6

    .line 5
    iget-object v6, v6, Lu/e;->d:Lv/m;

    goto :goto_0

    :cond_6
    iget-object v6, v6, Lu/e;->e:Lv/o;

    :goto_0
    iget-object v6, v6, Lv/q;->e:Lv/h;

    iget-boolean v7, v6, Lv/g;->j:Z

    if-eqz v7, :cond_a

    if-nez p3, :cond_7

    iget v4, v4, Lu/e;->v:F

    goto :goto_1

    :cond_7
    iget v4, v4, Lu/e;->y:F

    :goto_1
    iget v6, v6, Lv/g;->g:I

    int-to-float v6, v6

    mul-float/2addr v6, v4

    add-float/2addr v6, v5

    float-to-int v4, v6

    goto :goto_2

    :cond_8
    iget v3, v3, Lv/h;->m:I

    invoke-virtual {p0, v3, p3}, Lv/q;->g(II)I

    move-result v3

    iget-object v4, p0, Lv/q;->e:Lv/h;

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    move-object v11, v4

    move v4, v3

    move-object v3, v11

    goto :goto_3

    :cond_9
    move v4, p2

    :goto_2
    invoke-virtual {p0, v4, p3}, Lv/q;->g(II)I

    move-result v4

    :goto_3
    invoke-virtual {v3, v4}, Lv/h;->c(I)V

    .line 6
    :cond_a
    :goto_4
    iget-object v3, p0, Lv/q;->e:Lv/h;

    iget-boolean v4, v3, Lv/g;->j:Z

    if-nez v4, :cond_b

    return-void

    :cond_b
    iget v3, v3, Lv/g;->g:I

    if-ne v3, p2, :cond_c

    iget-object p2, p0, Lv/q;->h:Lv/g;

    invoke-virtual {p2, p1}, Lv/g;->c(I)V

    iget-object p0, p0, Lv/q;->i:Lv/g;

    invoke-virtual {p0, v2}, Lv/g;->c(I)V

    return-void

    :cond_c
    iget-object p2, p0, Lv/q;->b:Lu/e;

    if-nez p3, :cond_d

    .line 7
    iget p2, p2, Lu/e;->e0:F

    goto :goto_5

    .line 8
    :cond_d
    iget p2, p2, Lu/e;->f0:F

    :goto_5
    if-ne v0, v1, :cond_e

    .line 9
    iget p1, v0, Lv/g;->g:I

    iget v2, v1, Lv/g;->g:I

    move p2, v5

    :cond_e
    sub-int/2addr v2, p1

    sub-int/2addr v2, v3

    iget-object p3, p0, Lv/q;->h:Lv/g;

    int-to-float p1, p1

    add-float/2addr p1, v5

    int-to-float v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v0, p1

    float-to-int p1, v0

    invoke-virtual {p3, p1}, Lv/g;->c(I)V

    iget-object p1, p0, Lv/q;->i:Lv/g;

    iget-object p2, p0, Lv/q;->h:Lv/g;

    iget p2, p2, Lv/g;->g:I

    iget-object p0, p0, Lv/q;->e:Lv/h;

    iget p0, p0, Lv/g;->g:I

    add-int/2addr p2, p0

    invoke-virtual {p1, p2}, Lv/g;->c(I)V

    :cond_f
    :goto_6
    return-void
.end method
