.class public Lf4/g;
.super Lm1/a;
.source ""


# direct methods
.method public static final p(Ljava/util/Iterator;)Lf4/e;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Lf4/e<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lf4/f;

    invoke-direct {v1, p0}, Lf4/f;-><init>(Ljava/util/Iterator;)V

    .line 1
    invoke-static {v1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p0, v1, Lf4/a;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lf4/a;

    invoke-direct {p0, v1}, Lf4/a;-><init>(Lf4/e;)V

    move-object v1, p0

    :goto_0
    return-object v1
.end method
