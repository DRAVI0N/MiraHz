.class public final Lu2/g;
.super Lz2/c;
.source ""


# static fields
.field public static final r:Ljava/io/Writer;

.field public static final s:Lr2/r;


# instance fields
.field public final o:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lr2/m;",
            ">;"
        }
    .end annotation
.end field

.field public p:Ljava/lang/String;

.field public q:Lr2/m;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lu2/g$a;

    invoke-direct {v0}, Lu2/g$a;-><init>()V

    sput-object v0, Lu2/g;->r:Ljava/io/Writer;

    new-instance v0, Lr2/r;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Lr2/r;-><init>(Ljava/lang/String;)V

    sput-object v0, Lu2/g;->s:Lr2/r;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Lu2/g;->r:Ljava/io/Writer;

    invoke-direct {p0, v0}, Lz2/c;-><init>(Ljava/io/Writer;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lu2/g;->o:Ljava/util/List;

    sget-object v0, Lr2/o;->a:Lr2/o;

    iput-object v0, p0, Lu2/g;->q:Lr2/m;

    return-void
.end method


# virtual methods
.method public b()Lz2/c;
    .locals 2

    new-instance v0, Lr2/j;

    invoke-direct {v0}, Lr2/j;-><init>()V

    invoke-virtual {p0, v0}, Lu2/g;->u(Lr2/m;)V

    iget-object v1, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public c()Lz2/c;
    .locals 2

    new-instance v0, Lr2/p;

    invoke-direct {v0}, Lr2/p;-><init>()V

    invoke-virtual {p0, v0}, Lu2/g;->u(Lr2/m;)V

    iget-object v1, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public close()V
    .locals 1

    iget-object v0, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lu2/g;->o:Ljava/util/List;

    sget-object v0, Lu2/g;->s:Lr2/r;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Incomplete document"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public e()Lz2/c;
    .locals 2

    iget-object v0, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lu2/g;->p:Ljava/lang/String;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lu2/g;->t()Lr2/m;

    move-result-object v0

    instance-of v0, v0, Lr2/j;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public f()Lz2/c;
    .locals 2

    iget-object v0, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lu2/g;->p:Ljava/lang/String;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lu2/g;->t()Lr2/m;

    move-result-object v0

    instance-of v0, v0, Lr2/p;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public flush()V
    .locals 0

    return-void
.end method

.method public g(Ljava/lang/String;)Lz2/c;
    .locals 1

    const-string v0, "name == null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iget-object v0, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lu2/g;->p:Ljava/lang/String;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lu2/g;->t()Lr2/m;

    move-result-object v0

    instance-of v0, v0, Lr2/p;

    if-eqz v0, :cond_0

    iput-object p1, p0, Lu2/g;->p:Ljava/lang/String;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public i()Lz2/c;
    .locals 1

    sget-object v0, Lr2/o;->a:Lr2/o;

    invoke-virtual {p0, v0}, Lu2/g;->u(Lr2/m;)V

    return-object p0
.end method

.method public n(J)Lz2/c;
    .locals 1

    new-instance v0, Lr2/r;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-direct {v0, p1}, Lr2/r;-><init>(Ljava/lang/Number;)V

    invoke-virtual {p0, v0}, Lu2/g;->u(Lr2/m;)V

    return-object p0
.end method

.method public o(Ljava/lang/Boolean;)Lz2/c;
    .locals 1

    if-nez p1, :cond_0

    .line 1
    sget-object p1, Lr2/o;->a:Lr2/o;

    invoke-virtual {p0, p1}, Lu2/g;->u(Lr2/m;)V

    return-object p0

    .line 2
    :cond_0
    new-instance v0, Lr2/r;

    invoke-direct {v0, p1}, Lr2/r;-><init>(Ljava/lang/Boolean;)V

    invoke-virtual {p0, v0}, Lu2/g;->u(Lr2/m;)V

    return-object p0
.end method

.method public p(Ljava/lang/Number;)Lz2/c;
    .locals 3

    if-nez p1, :cond_0

    .line 1
    sget-object p1, Lr2/o;->a:Lr2/o;

    invoke-virtual {p0, p1}, Lu2/g;->u(Lr2/m;)V

    return-object p0

    .line 2
    :cond_0
    iget-boolean v0, p0, Lz2/c;->i:Z

    if-nez v0, :cond_2

    .line 3
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JSON forbids NaN and infinities: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    new-instance v0, Lr2/r;

    invoke-direct {v0, p1}, Lr2/r;-><init>(Ljava/lang/Number;)V

    invoke-virtual {p0, v0}, Lu2/g;->u(Lr2/m;)V

    return-object p0
.end method

.method public q(Ljava/lang/String;)Lz2/c;
    .locals 1

    if-nez p1, :cond_0

    .line 1
    sget-object p1, Lr2/o;->a:Lr2/o;

    invoke-virtual {p0, p1}, Lu2/g;->u(Lr2/m;)V

    return-object p0

    .line 2
    :cond_0
    new-instance v0, Lr2/r;

    invoke-direct {v0, p1}, Lr2/r;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lu2/g;->u(Lr2/m;)V

    return-object p0
.end method

.method public r(Z)Lz2/c;
    .locals 1

    new-instance v0, Lr2/r;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-direct {v0, p1}, Lr2/r;-><init>(Ljava/lang/Boolean;)V

    invoke-virtual {p0, v0}, Lu2/g;->u(Lr2/m;)V

    return-object p0
.end method

.method public final t()Lr2/m;
    .locals 1

    iget-object p0, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lr2/m;

    return-object p0
.end method

.method public final u(Lr2/m;)V
    .locals 2

    iget-object v0, p0, Lu2/g;->p:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 1
    instance-of v0, p1, Lr2/o;

    if-eqz v0, :cond_0

    .line 2
    iget-boolean v0, p0, Lz2/c;->l:Z

    if-eqz v0, :cond_1

    .line 3
    :cond_0
    invoke-virtual {p0}, Lu2/g;->t()Lr2/m;

    move-result-object v0

    check-cast v0, Lr2/p;

    iget-object v1, p0, Lu2/g;->p:Ljava/lang/String;

    .line 4
    iget-object v0, v0, Lr2/p;->a:Lt2/r;

    invoke-virtual {v0, v1, p1}, Lt2/r;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/4 p1, 0x0

    .line 5
    iput-object p1, p0, Lu2/g;->p:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    iput-object p1, p0, Lu2/g;->q:Lr2/m;

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lu2/g;->t()Lr2/m;

    move-result-object p0

    instance-of v0, p0, Lr2/j;

    if-eqz v0, :cond_4

    check-cast p0, Lr2/j;

    .line 6
    iget-object p0, p0, Lr2/j;->d:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void

    .line 7
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method
