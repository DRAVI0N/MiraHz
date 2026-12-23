.class public final Lh4/z0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lt3/f$b;
.implements Lt3/f$c;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lt3/f$b;",
        "Lt3/f$c<",
        "Lh4/z0;",
        ">;"
    }
.end annotation


# static fields
.field public static final d:Lh4/z0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lh4/z0;

    invoke-direct {v0}, Lh4/z0;-><init>()V

    sput-object v0, Lh4/z0;->d:Lh4/z0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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
