.class public abstract Lt3/a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lt3/f$b;


# instance fields
.field private final key:Lt3/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt3/f$c<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lt3/f$c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt3/f$c<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "key"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt3/a;->key:Lt3/f$c;

    return-void
.end method


# virtual methods
.method public fold(Ljava/lang/Object;Lz3/p;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Lz3/p<",
            "-TR;-",
            "Lt3/f$b;",
            "+TR;>;)TR;"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lt3/f$b$a;->a(Lt3/f$b;Ljava/lang/Object;Lz3/p;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public get(Lt3/f$c;)Lt3/f$b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lt3/f$b;",
            ">(",
            "Lt3/f$c<",
            "TE;>;)TE;"
        }
    .end annotation

    invoke-static {p0, p1}, Lt3/f$b$a;->b(Lt3/f$b;Lt3/f$c;)Lt3/f$b;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lt3/f$c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lt3/f$c<",
            "*>;"
        }
    .end annotation

    iget-object p0, p0, Lt3/a;->key:Lt3/f$c;

    return-object p0
.end method

.method public minusKey(Lt3/f$c;)Lt3/f;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt3/f$c<",
            "*>;)",
            "Lt3/f;"
        }
    .end annotation

    invoke-static {p0, p1}, Lt3/f$b$a;->c(Lt3/f$b;Lt3/f$c;)Lt3/f;

    move-result-object p0

    return-object p0
.end method

.method public plus(Lt3/f;)Lt3/f;
    .locals 0

    invoke-static {p0, p1}, Lt3/f$b$a;->d(Lt3/f$b;Lt3/f;)Lt3/f;

    move-result-object p0

    return-object p0
.end method
