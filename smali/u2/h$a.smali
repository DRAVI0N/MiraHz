.class public final Lu2/h$a;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lu2/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lr2/x<",
        "Ljava/util/Map<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field public final a:Lr2/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/x<",
            "TK;>;"
        }
    .end annotation
.end field

.field public final b:Lr2/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/x<",
            "TV;>;"
        }
    .end annotation
.end field

.field public final c:Lt2/s;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt2/s<",
            "+",
            "Ljava/util/Map<",
            "TK;TV;>;>;"
        }
    .end annotation
.end field

.field public final synthetic d:Lu2/h;


# direct methods
.method public constructor <init>(Lu2/h;Lr2/h;Ljava/lang/reflect/Type;Lr2/x;Ljava/lang/reflect/Type;Lr2/x;Lt2/s;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lr2/h;",
            "Ljava/lang/reflect/Type;",
            "Lr2/x<",
            "TK;>;",
            "Ljava/lang/reflect/Type;",
            "Lr2/x<",
            "TV;>;",
            "Lt2/s<",
            "+",
            "Ljava/util/Map<",
            "TK;TV;>;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lu2/h$a;->d:Lu2/h;

    invoke-direct {p0}, Lr2/x;-><init>()V

    new-instance p1, Lu2/p;

    invoke-direct {p1, p2, p4, p3}, Lu2/p;-><init>(Lr2/h;Lr2/x;Ljava/lang/reflect/Type;)V

    iput-object p1, p0, Lu2/h$a;->a:Lr2/x;

    new-instance p1, Lu2/p;

    invoke-direct {p1, p2, p6, p5}, Lu2/p;-><init>(Lr2/h;Lr2/x;Ljava/lang/reflect/Type;)V

    iput-object p1, p0, Lu2/h$a;->b:Lr2/x;

    iput-object p7, p0, Lu2/h$a;->c:Lt2/s;

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 5

    .line 1
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object v0

    sget-object v1, Lz2/b;->l:Lz2/b;

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lz2/a;->r()V

    const/4 p0, 0x0

    goto/16 :goto_3

    :cond_0
    iget-object v1, p0, Lu2/h$a;->c:Lt2/s;

    invoke-interface {v1}, Lt2/s;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    sget-object v2, Lz2/b;->d:Lz2/b;

    const/4 v3, 0x1

    const-string v4, "duplicate key: "

    if-ne v0, v2, :cond_3

    invoke-virtual {p1}, Lz2/a;->a()V

    :goto_0
    invoke-virtual {p1}, Lz2/a;->i()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lz2/a;->a()V

    iget-object v0, p0, Lu2/h$a;->a:Lr2/x;

    invoke-virtual {v0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, Lu2/h$a;->b:Lr2/x;

    invoke-virtual {v2, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-virtual {p1}, Lz2/a;->e()V

    goto :goto_0

    :cond_1
    new-instance p0, Lr2/n;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v3}, Lr2/n;-><init>(Ljava/lang/String;I)V

    throw p0

    :cond_2
    invoke-virtual {p1}, Lz2/a;->e()V

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Lz2/a;->b()V

    :goto_1
    invoke-virtual {p1}, Lz2/a;->i()Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Le/c;->a:Le/c;

    invoke-virtual {v0, p1}, Le/c;->c(Lz2/a;)V

    iget-object v0, p0, Lu2/h$a;->a:Lr2/x;

    invoke-virtual {v0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, Lu2/h$a;->b:Lr2/x;

    invoke-virtual {v2, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_4

    goto :goto_1

    :cond_4
    new-instance p0, Lr2/n;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v3}, Lr2/n;-><init>(Ljava/lang/String;I)V

    throw p0

    :cond_5
    invoke-virtual {p1}, Lz2/a;->f()V

    :goto_2
    move-object p0, v1

    :goto_3
    return-object p0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 8

    check-cast p2, Ljava/util/Map;

    if-nez p2, :cond_0

    .line 1
    invoke-virtual {p1}, Lz2/c;->i()Lz2/c;

    goto/16 :goto_7

    :cond_0
    iget-object v0, p0, Lu2/h$a;->d:Lu2/h;

    iget-boolean v0, v0, Lu2/h;->e:Z

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lz2/c;->c()Lz2/c;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lz2/c;->g(Ljava/lang/String;)Lz2/c;

    iget-object v1, p0, Lu2/h$a;->b:Lr2/x;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    iget-object v5, p0, Lu2/h$a;->a:Lr2/x;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    :try_start_0
    new-instance v7, Lu2/g;

    invoke-direct {v7}, Lu2/g;-><init>()V

    invoke-virtual {v5, v7, v6}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    .line 3
    iget-object v5, v7, Lu2/g;->o:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, v7, Lu2/g;->q:Lr2/m;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    instance-of v4, v5, Lr2/j;

    if-nez v4, :cond_3

    .line 6
    instance-of v4, v5, Lr2/p;

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move v4, v2

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v4, 0x1

    :goto_3
    or-int/2addr v3, v4

    goto :goto_1

    .line 7
    :cond_4
    :try_start_1
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Expected one JSON element but was "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, v7, Lu2/g;->o:Ljava/util/List;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p0

    .line 8
    new-instance p1, Lr2/n;

    invoke-direct {p1, p0, v2}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p1

    :cond_5
    if-eqz v3, :cond_7

    .line 9
    invoke-virtual {p1}, Lz2/c;->b()Lz2/c;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_4
    if-ge v2, p2, :cond_6

    invoke-virtual {p1}, Lz2/c;->b()Lz2/c;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr2/m;

    .line 10
    sget-object v4, Lu2/q;->A:Lr2/x;

    invoke-virtual {v4, p1, v3}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    .line 11
    iget-object v3, p0, Lu2/h$a;->b:Lr2/x;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    invoke-virtual {p1}, Lz2/c;->e()Lz2/c;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_6
    invoke-virtual {p1}, Lz2/c;->e()Lz2/c;

    goto :goto_7

    :cond_7
    invoke-virtual {p1}, Lz2/c;->c()Lz2/c;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_5
    if-ge v2, p2, :cond_d

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr2/m;

    .line 12
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    instance-of v4, v3, Lr2/r;

    if-eqz v4, :cond_b

    .line 14
    invoke-virtual {v3}, Lr2/m;->a()Lr2/r;

    move-result-object v3

    .line 15
    iget-object v4, v3, Lr2/r;->a:Ljava/lang/Object;

    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_8

    .line 16
    invoke-virtual {v3}, Lr2/r;->c()Ljava/lang/Number;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    .line 17
    :cond_8
    instance-of v5, v4, Ljava/lang/Boolean;

    if-eqz v5, :cond_9

    .line 18
    invoke-virtual {v3}, Lr2/r;->b()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    .line 19
    :cond_9
    instance-of v4, v4, Ljava/lang/String;

    if-eqz v4, :cond_a

    .line 20
    invoke-virtual {v3}, Lr2/r;->d()Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    :cond_a
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 21
    :cond_b
    instance-of v3, v3, Lr2/o;

    if-eqz v3, :cond_c

    const-string v3, "null"

    .line 22
    :goto_6
    invoke-virtual {p1, v3}, Lz2/c;->g(Ljava/lang/String;)Lz2/c;

    iget-object v3, p0, Lu2/h$a;->b:Lr2/x;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 23
    :cond_c
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 24
    :cond_d
    invoke-virtual {p1}, Lz2/c;->f()Lz2/c;

    :goto_7
    return-void
.end method
