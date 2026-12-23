.class public abstract Lh4/z;
.super Lh4/q;
.source ""


# instance fields
.field public e:J

.field public f:Z

.field public g:Lj4/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj4/a<",
            "Lh4/v<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh4/q;-><init>()V

    return-void
.end method


# virtual methods
.method public final n(Z)V
    .locals 4

    iget-wide v0, p0, Lh4/z;->e:J

    invoke-virtual {p0, p1}, Lh4/z;->o(Z)J

    move-result-wide v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lh4/z;->e:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    return-void

    :cond_0
    iget-boolean p1, p0, Lh4/z;->f:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lh4/z;->t()V

    :cond_1
    return-void
.end method

.method public final o(Z)J
    .locals 0

    if-eqz p1, :cond_0

    const-wide p0, 0x100000000L

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x1

    :goto_0
    return-wide p0
.end method

.method public final p(Lh4/v;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lh4/v<",
            "*>;)V"
        }
    .end annotation

    iget-object v0, p0, Lh4/z;->g:Lj4/a;

    if-nez v0, :cond_0

    new-instance v0, Lj4/a;

    invoke-direct {v0}, Lj4/a;-><init>()V

    iput-object v0, p0, Lh4/z;->g:Lj4/a;

    .line 1
    :cond_0
    iget-object v1, v0, Lj4/a;->a:[Ljava/lang/Object;

    iget p0, v0, Lj4/a;->c:I

    aput-object p1, v1, p0

    add-int/lit8 p0, p0, 0x1

    array-length p1, v1

    add-int/lit8 p1, p1, -0x1

    and-int/2addr p0, p1

    iput p0, v0, Lj4/a;->c:I

    iget v4, v0, Lj4/a;->b:I

    if-ne p0, v4, :cond_1

    .line 2
    array-length p0, v1

    shl-int/lit8 p1, p0, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xa

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lr3/c;->w([Ljava/lang/Object;[Ljava/lang/Object;IIII)[Ljava/lang/Object;

    iget-object v5, v0, Lj4/a;->a:[Ljava/lang/Object;

    array-length v1, v5

    iget v9, v0, Lj4/a;->b:I

    sub-int v7, v1, v9

    const/4 v8, 0x0

    const/4 v10, 0x4

    move-object v6, p1

    invoke-static/range {v5 .. v10}, Lr3/c;->w([Ljava/lang/Object;[Ljava/lang/Object;IIII)[Ljava/lang/Object;

    iput-object p1, v0, Lj4/a;->a:[Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, v0, Lj4/a;->b:I

    iput p0, v0, Lj4/a;->c:I

    :cond_1
    return-void
.end method

.method public final q(Z)V
    .locals 4

    iget-wide v0, p0, Lh4/z;->e:J

    invoke-virtual {p0, p1}, Lh4/z;->o(Z)J

    move-result-wide v2

    add-long/2addr v2, v0

    iput-wide v2, p0, Lh4/z;->e:J

    if-nez p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lh4/z;->f:Z

    :cond_0
    return-void
.end method

.method public final r()Z
    .locals 5

    iget-wide v0, p0, Lh4/z;->e:J

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lh4/z;->o(Z)J

    move-result-wide v3

    cmp-long p0, v0, v3

    if-ltz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method public final s()Z
    .locals 6

    iget-object p0, p0, Lh4/z;->g:Lj4/a;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1
    :cond_0
    iget v1, p0, Lj4/a;->b:I

    iget v2, p0, Lj4/a;->c:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lj4/a;->a:[Ljava/lang/Object;

    aget-object v5, v2, v1

    aput-object v3, v2, v1

    add-int/2addr v1, v4

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v1, v2

    iput v1, p0, Lj4/a;->b:I

    const-string p0, "null cannot be cast to non-null type T of kotlinx.coroutines.internal.ArrayQueue"

    invoke-static {v5, p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v3, v5

    .line 2
    :goto_0
    check-cast v3, Lh4/v;

    if-nez v3, :cond_2

    return v0

    :cond_2
    invoke-virtual {v3}, Lh4/v;->run()V

    return v4
.end method

.method public t()V
    .locals 0

    return-void
.end method
