.class public final Lu2/b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lr2/y;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lu2/b$a;
    }
.end annotation


# instance fields
.field public final d:Lt2/g;


# direct methods
.method public constructor <init>(Lt2/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/b;->d:Lt2/g;

    return-void
.end method


# virtual methods
.method public a(Lr2/h;Ly2/a;)Lr2/x;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lr2/h;",
            "Ly2/a<",
            "TT;>;)",
            "Lr2/x<",
            "TT;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p2, Ly2/a;->b:Ljava/lang/reflect/Type;

    .line 2
    iget-object v1, p2, Ly2/a;->a:Ljava/lang/Class;

    .line 3
    const-class v2, Ljava/util/Collection;

    invoke-virtual {v2, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 4
    :cond_0
    const-class v2, Ljava/util/Collection;

    invoke-static {v0, v1, v2}, Lt2/a;->g(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Type;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/reflect/WildcardType;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/reflect/WildcardType;

    invoke-interface {v0}, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;

    move-result-object v0

    aget-object v0, v0, v2

    :cond_1
    instance-of v1, v0, Ljava/lang/reflect/ParameterizedType;

    if-eqz v1, :cond_2

    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {v0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v0

    aget-object v0, v0, v2

    goto :goto_0

    :cond_2
    const-class v0, Ljava/lang/Object;

    .line 5
    :goto_0
    new-instance v1, Ly2/a;

    invoke-direct {v1, v0}, Ly2/a;-><init>(Ljava/lang/reflect/Type;)V

    .line 6
    invoke-virtual {p1, v1}, Lr2/h;->b(Ly2/a;)Lr2/x;

    move-result-object v1

    iget-object p0, p0, Lu2/b;->d:Lt2/g;

    invoke-virtual {p0, p2}, Lt2/g;->a(Ly2/a;)Lt2/s;

    move-result-object p0

    new-instance p2, Lu2/b$a;

    invoke-direct {p2, p1, v0, v1, p0}, Lu2/b$a;-><init>(Lr2/h;Ljava/lang/reflect/Type;Lr2/x;Lt2/s;)V

    return-object p2
.end method
