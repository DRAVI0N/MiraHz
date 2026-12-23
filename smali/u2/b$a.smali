.class public final Lu2/b$a;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lu2/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lr2/x<",
        "Ljava/util/Collection<",
        "TE;>;>;"
    }
.end annotation


# instance fields
.field public final a:Lr2/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/x<",
            "TE;>;"
        }
    .end annotation
.end field

.field public final b:Lt2/s;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt2/s<",
            "+",
            "Ljava/util/Collection<",
            "TE;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lr2/h;Ljava/lang/reflect/Type;Lr2/x;Lt2/s;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lr2/h;",
            "Ljava/lang/reflect/Type;",
            "Lr2/x<",
            "TE;>;",
            "Lt2/s<",
            "+",
            "Ljava/util/Collection<",
            "TE;>;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lr2/x;-><init>()V

    new-instance v0, Lu2/p;

    invoke-direct {v0, p1, p3, p2}, Lu2/p;-><init>(Lr2/h;Lr2/x;Ljava/lang/reflect/Type;)V

    iput-object v0, p0, Lu2/b$a;->a:Lr2/x;

    iput-object p4, p0, Lu2/b$a;->b:Lt2/s;

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 2

    .line 1
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object v0

    sget-object v1, Lz2/b;->l:Lz2/b;

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lz2/a;->r()V

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lu2/b$a;->b:Lt2/s;

    invoke-interface {v0}, Lt2/s;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {p1}, Lz2/a;->a()V

    :goto_0
    invoke-virtual {p1}, Lz2/a;->i()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lu2/b$a;->a:Lr2/x;

    invoke-virtual {v1, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lz2/a;->e()V

    move-object p0, v0

    :goto_1
    return-object p0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 2

    check-cast p2, Ljava/util/Collection;

    if-nez p2, :cond_0

    .line 1
    invoke-virtual {p1}, Lz2/c;->i()Lz2/c;

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Lz2/c;->b()Lz2/c;

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lu2/b$a;->a:Lr2/x;

    invoke-virtual {v1, p1, v0}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lz2/c;->e()Lz2/c;

    :goto_1
    return-void
.end method
