.class public final enum Lr2/u$b;
.super Lr2/u;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lr2/u;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4011
    name = null
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lr2/u;-><init>(Ljava/lang/String;ILr2/u$a;)V

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Number;
    .locals 0

    new-instance p0, Lt2/q;

    invoke-virtual {p1}, Lz2/a;->t()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lt2/q;-><init>(Ljava/lang/String;)V

    return-object p0
.end method
