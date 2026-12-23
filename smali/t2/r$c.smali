.class public final Lt2/r$c;
.super Ljava/util/AbstractSet;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lt2/r;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "TK;>;"
    }
.end annotation


# instance fields
.field public final synthetic d:Lt2/r;


# direct methods
.method public constructor <init>(Lt2/r;)V
    .locals 0

    iput-object p1, p0, Lt2/r$c;->d:Lt2/r;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 0

    iget-object p0, p0, Lt2/r$c;->d:Lt2/r;

    invoke-virtual {p0}, Lt2/r;->clear()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 0

    iget-object p0, p0, Lt2/r$c;->d:Lt2/r;

    .line 1
    invoke-virtual {p0, p1}, Lt2/r;->c(Ljava/lang/Object;)Lt2/r$e;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TK;>;"
        }
    .end annotation

    new-instance v0, Lt2/r$c$a;

    invoke-direct {v0, p0}, Lt2/r$c$a;-><init>(Lt2/r$c;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    iget-object p0, p0, Lt2/r$c;->d:Lt2/r;

    .line 1
    invoke-virtual {p0, p1}, Lt2/r;->c(Ljava/lang/Object;)Lt2/r$e;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1, v0}, Lt2/r;->e(Lt2/r$e;Z)V

    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public size()I
    .locals 0

    iget-object p0, p0, Lt2/r$c;->d:Lt2/r;

    iget p0, p0, Lt2/r;->f:I

    return p0
.end method
