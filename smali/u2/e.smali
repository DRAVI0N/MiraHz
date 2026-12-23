.class public final Lu2/e;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lr2/y;


# instance fields
.field public final d:Lt2/g;


# direct methods
.method public constructor <init>(Lt2/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/e;->d:Lt2/g;

    return-void
.end method


# virtual methods
.method public a(Lr2/h;Ly2/a;)Lr2/x;
    .locals 2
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
    iget-object v0, p2, Ly2/a;->a:Ljava/lang/Class;

    .line 2
    const-class v1, Ls2/a;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Ls2/a;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v1, p0, Lu2/e;->d:Lt2/g;

    invoke-virtual {p0, v1, p1, p2, v0}, Lu2/e;->b(Lt2/g;Lr2/h;Ly2/a;Ls2/a;)Lr2/x;

    move-result-object p0

    return-object p0
.end method

.method public b(Lt2/g;Lr2/h;Ly2/a;Ls2/a;)Lr2/x;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt2/g;",
            "Lr2/h;",
            "Ly2/a<",
            "*>;",
            "Ls2/a;",
            ")",
            "Lr2/x<",
            "*>;"
        }
    .end annotation

    invoke-interface {p4}, Ls2/a;->value()Ljava/lang/Class;

    move-result-object p0

    .line 1
    new-instance v0, Ly2/a;

    invoke-direct {v0, p0}, Ly2/a;-><init>(Ljava/lang/reflect/Type;)V

    .line 2
    invoke-virtual {p1, v0}, Lt2/g;->a(Ly2/a;)Lt2/s;

    move-result-object p0

    invoke-interface {p0}, Lt2/s;->a()Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Lr2/x;

    if-eqz p1, :cond_0

    check-cast p0, Lr2/x;

    goto :goto_2

    :cond_0
    instance-of p1, p0, Lr2/y;

    if-eqz p1, :cond_1

    check-cast p0, Lr2/y;

    invoke-interface {p0, p2, p3}, Lr2/y;->a(Lr2/h;Ly2/a;)Lr2/x;

    move-result-object p0

    goto :goto_2

    :cond_1
    instance-of p1, p0, Lr2/t;

    if-nez p1, :cond_3

    instance-of v0, p0, Lr2/l;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid attempt to bind an instance of "

    invoke-static {p2}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " as a @JsonAdapter for "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ly2/a;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ". @JsonAdapter value must be a TypeAdapter, TypeAdapterFactory, JsonSerializer or JsonDeserializer."

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    move-object p1, p0

    check-cast p1, Lr2/t;

    move-object v2, p1

    goto :goto_1

    :cond_4
    move-object v2, v0

    :goto_1
    instance-of p1, p0, Lr2/l;

    if-eqz p1, :cond_5

    move-object v0, p0

    check-cast v0, Lr2/l;

    :cond_5
    move-object v3, v0

    new-instance p0, Lu2/o;

    const/4 v6, 0x0

    move-object v1, p0

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lu2/o;-><init>(Lr2/t;Lr2/l;Lr2/h;Ly2/a;Lr2/y;)V

    :goto_2
    if-eqz p0, :cond_6

    invoke-interface {p4}, Ls2/a;->nullSafe()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 3
    new-instance p1, Lr2/w;

    invoke-direct {p1, p0}, Lr2/w;-><init>(Lr2/x;)V

    move-object p0, p1

    :cond_6
    return-object p0
.end method
