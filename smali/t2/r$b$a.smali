.class public Lt2/r$b$a;
.super Lt2/r$d;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lt2/r$b;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lt2/r<",
        "TK;TV;>.d<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lt2/r$b;)V
    .locals 0

    iget-object p1, p1, Lt2/r$b;->d:Lt2/r;

    invoke-direct {p0, p1}, Lt2/r$d;-><init>(Lt2/r;)V

    return-void
.end method


# virtual methods
.method public next()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lt2/r$d;->a()Lt2/r$e;

    move-result-object p0

    return-object p0
.end method
