.class public final Lu2/f;
.super Lz2/a;
.source ""


# static fields
.field public static final w:Ljava/lang/Object;


# instance fields
.field public s:[Ljava/lang/Object;

.field public t:I

.field public u:[Ljava/lang/String;

.field public v:[I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lu2/f$a;

    invoke-direct {v0}, Lu2/f$a;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lu2/f;->w:Ljava/lang/Object;

    return-void
.end method

.method private k()Ljava/lang/String;
    .locals 1

    const-string v0, " at path "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lu2/f;->h()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public A()V
    .locals 3

    invoke-virtual {p0}, Lu2/f;->v()Lz2/b;

    move-result-object v0

    sget-object v1, Lz2/b;->h:Lz2/b;

    const-string v2, "null"

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lu2/f;->p()Ljava/lang/String;

    iget-object v0, p0, Lu2/f;->u:[Ljava/lang/String;

    iget v1, p0, Lu2/f;->t:I

    add-int/lit8 v1, v1, -0x2

    aput-object v2, v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    iget v0, p0, Lu2/f;->t:I

    if-lez v0, :cond_1

    iget-object v1, p0, Lu2/f;->u:[Ljava/lang/String;

    add-int/lit8 v0, v0, -0x1

    aput-object v2, v1, v0

    :cond_1
    :goto_0
    iget v0, p0, Lu2/f;->t:I

    if-lez v0, :cond_2

    iget-object p0, p0, Lu2/f;->v:[I

    add-int/lit8 v0, v0, -0x1

    aget v1, p0, v0

    add-int/lit8 v1, v1, 0x1

    aput v1, p0, v0

    :cond_2
    return-void
.end method

.method public final C(Lz2/b;)V
    .locals 3

    invoke-virtual {p0}, Lu2/f;->v()Lz2/b;

    move-result-object v0

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " but was "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lu2/f;->v()Lz2/b;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lu2/f;->k()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final D()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lu2/f;->s:[Ljava/lang/Object;

    iget p0, p0, Lu2/f;->t:I

    add-int/lit8 p0, p0, -0x1

    aget-object p0, v0, p0

    return-object p0
.end method

.method public final E()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lu2/f;->s:[Ljava/lang/Object;

    iget v1, p0, Lu2/f;->t:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lu2/f;->t:I

    aget-object p0, v0, v1

    const/4 v2, 0x0

    aput-object v2, v0, v1

    return-object p0
.end method

.method public final F(Ljava/lang/Object;)V
    .locals 3

    iget v0, p0, Lu2/f;->t:I

    iget-object v1, p0, Lu2/f;->s:[Ljava/lang/Object;

    array-length v2, v1

    if-ne v0, v2, :cond_0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lu2/f;->s:[Ljava/lang/Object;

    iget-object v1, p0, Lu2/f;->v:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Lu2/f;->v:[I

    iget-object v1, p0, Lu2/f;->u:[Ljava/lang/String;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lu2/f;->u:[Ljava/lang/String;

    :cond_0
    iget-object v0, p0, Lu2/f;->s:[Ljava/lang/Object;

    iget v1, p0, Lu2/f;->t:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lu2/f;->t:I

    aput-object p1, v0, v1

    return-void
.end method

.method public a()V
    .locals 2

    sget-object v0, Lz2/b;->d:Lz2/b;

    invoke-virtual {p0, v0}, Lu2/f;->C(Lz2/b;)V

    invoke-virtual {p0}, Lu2/f;->D()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/j;

    invoke-virtual {v0}, Lr2/j;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lu2/f;->F(Ljava/lang/Object;)V

    iget-object v0, p0, Lu2/f;->v:[I

    iget p0, p0, Lu2/f;->t:I

    add-int/lit8 p0, p0, -0x1

    const/4 v1, 0x0

    aput v1, v0, p0

    return-void
.end method

.method public b()V
    .locals 2

    sget-object v0, Lz2/b;->f:Lz2/b;

    invoke-virtual {p0, v0}, Lu2/f;->C(Lz2/b;)V

    invoke-virtual {p0}, Lu2/f;->D()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/p;

    .line 1
    iget-object v0, v0, Lr2/p;->a:Lt2/r;

    invoke-virtual {v0}, Lt2/r;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 2
    check-cast v0, Lt2/r$b;

    .line 3
    new-instance v1, Lt2/r$b$a;

    invoke-direct {v1, v0}, Lt2/r$b$a;-><init>(Lt2/r$b;)V

    .line 4
    invoke-virtual {p0, v1}, Lu2/f;->F(Ljava/lang/Object;)V

    return-void
.end method

.method public close()V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v2, Lu2/f;->w:Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iput-object v1, p0, Lu2/f;->s:[Ljava/lang/Object;

    iput v0, p0, Lu2/f;->t:I

    return-void
.end method

.method public e()V
    .locals 2

    sget-object v0, Lz2/b;->e:Lz2/b;

    invoke-virtual {p0, v0}, Lu2/f;->C(Lz2/b;)V

    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    iget v0, p0, Lu2/f;->t:I

    if-lez v0, :cond_0

    iget-object p0, p0, Lu2/f;->v:[I

    add-int/lit8 v0, v0, -0x1

    aget v1, p0, v0

    add-int/lit8 v1, v1, 0x1

    aput v1, p0, v0

    :cond_0
    return-void
.end method

.method public f()V
    .locals 2

    sget-object v0, Lz2/b;->g:Lz2/b;

    invoke-virtual {p0, v0}, Lu2/f;->C(Lz2/b;)V

    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    iget v0, p0, Lu2/f;->t:I

    if-lez v0, :cond_0

    iget-object p0, p0, Lu2/f;->v:[I

    add-int/lit8 v0, v0, -0x1

    aget v1, p0, v0

    add-int/lit8 v1, v1, 0x1

    aput v1, p0, v0

    :cond_0
    return-void
.end method

.method public h()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lu2/f;->t:I

    if-ge v1, v2, :cond_2

    iget-object v3, p0, Lu2/f;->s:[Ljava/lang/Object;

    aget-object v4, v3, v1

    instance-of v4, v4, Lr2/j;

    if-eqz v4, :cond_0

    add-int/lit8 v1, v1, 0x1

    if-ge v1, v2, :cond_1

    aget-object v2, v3, v1

    instance-of v2, v2, Ljava/util/Iterator;

    if-eqz v2, :cond_1

    const/16 v2, 0x5b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lu2/f;->v:[I

    aget v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x5d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    aget-object v4, v3, v1

    instance-of v4, v4, Lr2/p;

    if-eqz v4, :cond_1

    add-int/lit8 v1, v1, 0x1

    if-ge v1, v2, :cond_1

    aget-object v2, v3, v1

    instance-of v2, v2, Ljava/util/Iterator;

    if-eqz v2, :cond_1

    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lu2/f;->u:[Ljava/lang/String;

    aget-object v3, v2, v1

    if-eqz v3, :cond_1

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public i()Z
    .locals 1

    invoke-virtual {p0}, Lu2/f;->v()Lz2/b;

    move-result-object p0

    sget-object v0, Lz2/b;->g:Lz2/b;

    if-eq p0, v0, :cond_0

    sget-object v0, Lz2/b;->e:Lz2/b;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public l()Z
    .locals 3

    sget-object v0, Lz2/b;->k:Lz2/b;

    invoke-virtual {p0, v0}, Lu2/f;->C(Lz2/b;)V

    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/r;

    invoke-virtual {v0}, Lr2/r;->b()Z

    move-result v0

    iget v1, p0, Lu2/f;->t:I

    if-lez v1, :cond_0

    iget-object p0, p0, Lu2/f;->v:[I

    add-int/lit8 v1, v1, -0x1

    aget v2, p0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, p0, v1

    :cond_0
    return v0
.end method

.method public m()D
    .locals 5

    invoke-virtual {p0}, Lu2/f;->v()Lz2/b;

    move-result-object v0

    sget-object v1, Lz2/b;->j:Lz2/b;

    if-eq v0, v1, :cond_1

    sget-object v2, Lz2/b;->i:Lz2/b;

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Expected "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " but was "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lu2/f;->k()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lu2/f;->D()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/r;

    .line 1
    iget-object v1, v0, Lr2/r;->a:Ljava/lang/Object;

    instance-of v1, v1, Ljava/lang/Number;

    if-eqz v1, :cond_2

    .line 2
    invoke-virtual {v0}, Lr2/r;->c()Ljava/lang/Number;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lr2/r;->d()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    .line 3
    :goto_1
    iget-boolean v2, p0, Lz2/a;->e:Z

    if-nez v2, :cond_4

    .line 4
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "JSON forbids NaN and infinities: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_2
    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    iget v2, p0, Lu2/f;->t:I

    if-lez v2, :cond_5

    iget-object p0, p0, Lu2/f;->v:[I

    add-int/lit8 v2, v2, -0x1

    aget v3, p0, v2

    add-int/lit8 v3, v3, 0x1

    aput v3, p0, v2

    :cond_5
    return-wide v0
.end method

.method public n()I
    .locals 5

    invoke-virtual {p0}, Lu2/f;->v()Lz2/b;

    move-result-object v0

    sget-object v1, Lz2/b;->j:Lz2/b;

    if-eq v0, v1, :cond_1

    sget-object v2, Lz2/b;->i:Lz2/b;

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Expected "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " but was "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lu2/f;->k()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lu2/f;->D()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/r;

    .line 1
    iget-object v1, v0, Lr2/r;->a:Ljava/lang/Object;

    instance-of v1, v1, Ljava/lang/Number;

    if-eqz v1, :cond_2

    .line 2
    invoke-virtual {v0}, Lr2/r;->c()Ljava/lang/Number;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lr2/r;->d()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 3
    :goto_1
    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    iget v1, p0, Lu2/f;->t:I

    if-lez v1, :cond_3

    iget-object p0, p0, Lu2/f;->v:[I

    add-int/lit8 v1, v1, -0x1

    aget v2, p0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, p0, v1

    :cond_3
    return v0
.end method

.method public o()J
    .locals 5

    invoke-virtual {p0}, Lu2/f;->v()Lz2/b;

    move-result-object v0

    sget-object v1, Lz2/b;->j:Lz2/b;

    if-eq v0, v1, :cond_1

    sget-object v2, Lz2/b;->i:Lz2/b;

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Expected "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " but was "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lu2/f;->k()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lu2/f;->D()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/r;

    .line 1
    iget-object v1, v0, Lr2/r;->a:Ljava/lang/Object;

    instance-of v1, v1, Ljava/lang/Number;

    if-eqz v1, :cond_2

    .line 2
    invoke-virtual {v0}, Lr2/r;->c()Ljava/lang/Number;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lr2/r;->d()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 3
    :goto_1
    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    iget v2, p0, Lu2/f;->t:I

    if-lez v2, :cond_3

    iget-object p0, p0, Lu2/f;->v:[I

    add-int/lit8 v2, v2, -0x1

    aget v3, p0, v2

    add-int/lit8 v3, v3, 0x1

    aput v3, p0, v2

    :cond_3
    return-wide v0
.end method

.method public p()Ljava/lang/String;
    .locals 4

    sget-object v0, Lz2/b;->h:Lz2/b;

    invoke-virtual {p0, v0}, Lu2/f;->C(Lz2/b;)V

    invoke-virtual {p0}, Lu2/f;->D()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lu2/f;->u:[Ljava/lang/String;

    iget v3, p0, Lu2/f;->t:I

    add-int/lit8 v3, v3, -0x1

    aput-object v1, v2, v3

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lu2/f;->F(Ljava/lang/Object;)V

    return-object v1
.end method

.method public r()V
    .locals 2

    sget-object v0, Lz2/b;->l:Lz2/b;

    invoke-virtual {p0, v0}, Lu2/f;->C(Lz2/b;)V

    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    iget v0, p0, Lu2/f;->t:I

    if-lez v0, :cond_0

    iget-object p0, p0, Lu2/f;->v:[I

    add-int/lit8 v0, v0, -0x1

    aget v1, p0, v0

    add-int/lit8 v1, v1, 0x1

    aput v1, p0, v0

    :cond_0
    return-void
.end method

.method public t()Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Lu2/f;->v()Lz2/b;

    move-result-object v0

    sget-object v1, Lz2/b;->i:Lz2/b;

    if-eq v0, v1, :cond_1

    sget-object v2, Lz2/b;->j:Lz2/b;

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Expected "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " but was "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lu2/f;->k()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lu2/f;->E()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/r;

    invoke-virtual {v0}, Lr2/r;->d()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lu2/f;->t:I

    if-lez v1, :cond_2

    iget-object p0, p0, Lu2/f;->v:[I

    add-int/lit8 v1, v1, -0x1

    aget v2, p0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, p0, v1

    :cond_2
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lu2/f;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lu2/f;->k()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public v()Lz2/b;
    .locals 3

    iget v0, p0, Lu2/f;->t:I

    if-nez v0, :cond_0

    sget-object p0, Lz2/b;->m:Lz2/b;

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lu2/f;->D()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/util/Iterator;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lu2/f;->s:[Ljava/lang/Object;

    iget v2, p0, Lu2/f;->t:I

    add-int/lit8 v2, v2, -0x2

    aget-object v1, v1, v2

    instance-of v1, v1, Lr2/p;

    check-cast v0, Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    if-eqz v1, :cond_1

    sget-object p0, Lz2/b;->h:Lz2/b;

    return-object p0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lu2/f;->F(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lu2/f;->v()Lz2/b;

    move-result-object p0

    return-object p0

    :cond_2
    if-eqz v1, :cond_3

    sget-object p0, Lz2/b;->g:Lz2/b;

    goto :goto_0

    :cond_3
    sget-object p0, Lz2/b;->e:Lz2/b;

    :goto_0
    return-object p0

    :cond_4
    instance-of p0, v0, Lr2/p;

    if-eqz p0, :cond_5

    sget-object p0, Lz2/b;->f:Lz2/b;

    return-object p0

    :cond_5
    instance-of p0, v0, Lr2/j;

    if-eqz p0, :cond_6

    sget-object p0, Lz2/b;->d:Lz2/b;

    return-object p0

    :cond_6
    instance-of p0, v0, Lr2/r;

    if-eqz p0, :cond_a

    check-cast v0, Lr2/r;

    .line 1
    iget-object p0, v0, Lr2/r;->a:Ljava/lang/Object;

    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 2
    sget-object p0, Lz2/b;->i:Lz2/b;

    return-object p0

    .line 3
    :cond_7
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_8

    .line 4
    sget-object p0, Lz2/b;->k:Lz2/b;

    return-object p0

    .line 5
    :cond_8
    instance-of p0, p0, Ljava/lang/Number;

    if-eqz p0, :cond_9

    .line 6
    sget-object p0, Lz2/b;->j:Lz2/b;

    return-object p0

    :cond_9
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_a
    instance-of p0, v0, Lr2/o;

    if-eqz p0, :cond_b

    sget-object p0, Lz2/b;->l:Lz2/b;

    return-object p0

    :cond_b
    sget-object p0, Lu2/f;->w:Ljava/lang/Object;

    if-ne v0, p0, :cond_c

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "JsonReader is closed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
.end method
