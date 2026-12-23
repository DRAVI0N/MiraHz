.class public final Lr2/p;
.super Lr2/m;
.source ""


# instance fields
.field public final a:Lt2/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt2/r<",
            "Ljava/lang/String;",
            "Lr2/m;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lr2/m;-><init>()V

    new-instance v0, Lt2/r;

    invoke-direct {v0}, Lt2/r;-><init>()V

    iput-object v0, p0, Lr2/p;->a:Lt2/r;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-eq p1, p0, :cond_1

    instance-of v0, p1, Lr2/p;

    if-eqz v0, :cond_0

    check-cast p1, Lr2/p;

    iget-object p1, p1, Lr2/p;->a:Lt2/r;

    iget-object p0, p0, Lr2/p;->a:Lt2/r;

    invoke-virtual {p1, p0}, Ljava/util/AbstractMap;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lr2/p;->a:Lt2/r;

    invoke-virtual {p0}, Ljava/util/AbstractMap;->hashCode()I

    move-result p0

    return p0
.end method
