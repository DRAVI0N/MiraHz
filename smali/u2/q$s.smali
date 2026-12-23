.class public Lu2/q$s;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lu2/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr2/x<",
        "Lr2/m;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lr2/x;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Lz2/a;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1}, Lu2/q$s;->c(Lz2/a;)Lr2/m;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic b(Lz2/c;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Lr2/m;

    invoke-virtual {p0, p1, p2}, Lu2/q$s;->d(Lz2/c;Lr2/m;)V

    return-void
.end method

.method public c(Lz2/a;)Lr2/m;
    .locals 4

    instance-of v0, p1, Lu2/f;

    if-eqz v0, :cond_1

    check-cast p1, Lu2/f;

    .line 1
    invoke-virtual {p1}, Lu2/f;->v()Lz2/b;

    move-result-object p0

    sget-object v0, Lz2/b;->h:Lz2/b;

    if-eq p0, v0, :cond_0

    sget-object v0, Lz2/b;->e:Lz2/b;

    if-eq p0, v0, :cond_0

    sget-object v0, Lz2/b;->g:Lz2/b;

    if-eq p0, v0, :cond_0

    sget-object v0, Lz2/b;->m:Lz2/b;

    if-eq p0, v0, :cond_0

    invoke-virtual {p1}, Lu2/f;->D()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lr2/m;

    invoke-virtual {p1}, Lu2/f;->A()V

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " when reading a JsonElement."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2
    :cond_1
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_9

    const/4 v1, 0x2

    if-eq v0, v1, :cond_6

    const/4 p0, 0x5

    if-eq v0, p0, :cond_5

    const/4 p0, 0x6

    if-eq v0, p0, :cond_4

    const/4 p0, 0x7

    if-eq v0, p0, :cond_3

    const/16 p0, 0x8

    if-ne v0, p0, :cond_2

    invoke-virtual {p1}, Lz2/a;->r()V

    sget-object p0, Lr2/o;->a:Lr2/o;

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    :cond_3
    new-instance p0, Lr2/r;

    invoke-virtual {p1}, Lz2/a;->l()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-direct {p0, p1}, Lr2/r;-><init>(Ljava/lang/Boolean;)V

    return-object p0

    :cond_4
    invoke-virtual {p1}, Lz2/a;->t()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Lr2/r;

    new-instance v0, Lt2/q;

    invoke-direct {v0, p0}, Lt2/q;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0}, Lr2/r;-><init>(Ljava/lang/Number;)V

    return-object p1

    :cond_5
    new-instance p0, Lr2/r;

    invoke-virtual {p1}, Lz2/a;->t()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lr2/r;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_6
    new-instance v0, Lr2/p;

    invoke-direct {v0}, Lr2/p;-><init>()V

    invoke-virtual {p1}, Lz2/a;->b()V

    :goto_0
    invoke-virtual {p1}, Lz2/a;->i()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {p1}, Lz2/a;->p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1}, Lu2/q$s;->c(Lz2/a;)Lr2/m;

    move-result-object v2

    .line 3
    iget-object v3, v0, Lr2/p;->a:Lt2/r;

    if-nez v2, :cond_7

    sget-object v2, Lr2/o;->a:Lr2/o;

    :cond_7
    invoke-virtual {v3, v1, v2}, Lt2/r;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 4
    :cond_8
    invoke-virtual {p1}, Lz2/a;->f()V

    return-object v0

    :cond_9
    new-instance v0, Lr2/j;

    invoke-direct {v0}, Lr2/j;-><init>()V

    invoke-virtual {p1}, Lz2/a;->a()V

    :goto_1
    invoke-virtual {p1}, Lz2/a;->i()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p0, p1}, Lu2/q$s;->c(Lz2/a;)Lr2/m;

    move-result-object v1

    if-nez v1, :cond_a

    .line 5
    sget-object v1, Lr2/o;->a:Lr2/o;

    :cond_a
    iget-object v2, v0, Lr2/j;->d:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 6
    :cond_b
    invoke-virtual {p1}, Lz2/a;->e()V

    return-object v0
.end method

.method public d(Lz2/c;Lr2/m;)V
    .locals 4

    if-eqz p2, :cond_d

    .line 1
    instance-of v0, p2, Lr2/o;

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 2
    :cond_0
    instance-of v0, p2, Lr2/r;

    if-eqz v0, :cond_3

    .line 3
    invoke-virtual {p2}, Lr2/m;->a()Lr2/r;

    move-result-object p0

    .line 4
    iget-object p2, p0, Lr2/r;->a:Ljava/lang/Object;

    instance-of v0, p2, Ljava/lang/Number;

    if-eqz v0, :cond_1

    .line 5
    invoke-virtual {p0}, Lr2/r;->c()Ljava/lang/Number;

    move-result-object p0

    invoke-virtual {p1, p0}, Lz2/c;->p(Ljava/lang/Number;)Lz2/c;

    goto/16 :goto_4

    .line 6
    :cond_1
    instance-of p2, p2, Ljava/lang/Boolean;

    if-eqz p2, :cond_2

    .line 7
    invoke-virtual {p0}, Lr2/r;->b()Z

    move-result p0

    invoke-virtual {p1, p0}, Lz2/c;->r(Z)Lz2/c;

    goto/16 :goto_4

    :cond_2
    invoke-virtual {p0}, Lr2/r;->d()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lz2/c;->q(Ljava/lang/String;)Lz2/c;

    goto/16 :goto_4

    .line 8
    :cond_3
    instance-of v0, p2, Lr2/j;

    if-eqz v0, :cond_6

    .line 9
    invoke-virtual {p1}, Lz2/c;->b()Lz2/c;

    if-eqz v0, :cond_5

    .line 10
    check-cast p2, Lr2/j;

    .line 11
    invoke-virtual {p2}, Lr2/j;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/m;

    invoke-virtual {p0, p1, v0}, Lu2/q$s;->d(Lz2/c;Lr2/m;)V

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Lz2/c;->e()Lz2/c;

    goto/16 :goto_4

    .line 12
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Not a JSON Array: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 13
    :cond_6
    instance-of v0, p2, Lr2/p;

    if-eqz v0, :cond_c

    .line 14
    invoke-virtual {p1}, Lz2/c;->c()Lz2/c;

    if-eqz v0, :cond_b

    .line 15
    check-cast p2, Lr2/p;

    .line 16
    iget-object p2, p2, Lr2/p;->a:Lt2/r;

    invoke-virtual {p2}, Lt2/r;->entrySet()Ljava/util/Set;

    move-result-object p2

    .line 17
    check-cast p2, Lt2/r$b;

    .line 18
    iget-object p2, p2, Lt2/r$b;->d:Lt2/r;

    .line 19
    iget-object v0, p2, Lt2/r;->h:Lt2/r$e;

    iget-object v0, v0, Lt2/r$e;->g:Lt2/r$e;

    iget v1, p2, Lt2/r;->g:I

    .line 20
    :goto_1
    iget-object v2, p2, Lt2/r;->h:Lt2/r$e;

    if-eq v0, v2, :cond_7

    const/4 v3, 0x1

    goto :goto_2

    :cond_7
    const/4 v3, 0x0

    :goto_2
    if-eqz v3, :cond_a

    if-eq v0, v2, :cond_9

    .line 21
    iget v2, p2, Lt2/r;->g:I

    if-ne v2, v1, :cond_8

    iget-object v2, v0, Lt2/r$e;->g:Lt2/r$e;

    .line 22
    iget-object v3, v0, Lt2/r$e;->i:Ljava/lang/Object;

    .line 23
    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Lz2/c;->g(Ljava/lang/String;)Lz2/c;

    .line 24
    iget-object v0, v0, Lt2/r$e;->j:Ljava/lang/Object;

    .line 25
    check-cast v0, Lr2/m;

    invoke-virtual {p0, p1, v0}, Lu2/q$s;->d(Lz2/c;Lr2/m;)V

    move-object v0, v2

    goto :goto_1

    .line 26
    :cond_8
    new-instance p0, Ljava/util/ConcurrentModificationException;

    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p0

    :cond_9
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    .line 27
    :cond_a
    invoke-virtual {p1}, Lz2/c;->f()Lz2/c;

    goto :goto_4

    .line 28
    :cond_b
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Not a JSON Object: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 29
    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Couldn\'t write "

    invoke-static {p1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    :goto_3
    invoke-virtual {p1}, Lz2/c;->i()Lz2/c;

    :goto_4
    return-void
.end method
