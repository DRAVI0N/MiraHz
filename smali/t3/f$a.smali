.class public final Lt3/f$a;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lt3/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Lt3/f;Lt3/f;)Lt3/f;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lt3/g;->d:Lt3/g;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lt3/f$a$a;->e:Lt3/f$a$a;

    invoke-interface {p1, p0, v0}, Lt3/f;->fold(Ljava/lang/Object;Lz3/p;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lt3/f;

    :goto_0
    return-object p0
.end method
