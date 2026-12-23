.class public final Lt3/f$a$a;
.super La4/i;
.source ""

# interfaces
.implements Lz3/p;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lt3/f$a;->a(Lt3/f;Lt3/f;)Lt3/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/p<",
        "Lt3/f;",
        "Lt3/f$b;",
        "Lt3/f;",
        ">;"
    }
.end annotation


# static fields
.field public static final e:Lt3/f$a$a;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lt3/f$a$a;

    invoke-direct {v0}, Lt3/f$a$a;-><init>()V

    sput-object v0, Lt3/f$a$a;->e:Lt3/f$a$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lt3/f;

    check-cast p2, Lt3/f$b;

    const-string p0, "acc"

    .line 1
    invoke-static {p1, p0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "element"

    invoke-static {p2, p0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lt3/f$b;->getKey()Lt3/f$c;

    move-result-object p0

    invoke-interface {p1, p0}, Lt3/f;->minusKey(Lt3/f$c;)Lt3/f;

    move-result-object p0

    sget-object p1, Lt3/g;->d:Lt3/g;

    if-ne p0, p1, :cond_0

    goto :goto_1

    :cond_0
    sget v0, Lt3/e;->c:I

    sget-object v0, Lt3/e$a;->d:Lt3/e$a;

    invoke-interface {p0, v0}, Lt3/f;->get(Lt3/f$c;)Lt3/f$b;

    move-result-object v1

    check-cast v1, Lt3/e;

    if-nez v1, :cond_1

    new-instance p1, Lt3/c;

    invoke-direct {p1, p0, p2}, Lt3/c;-><init>(Lt3/f;Lt3/f$b;)V

    :goto_0
    move-object p2, p1

    goto :goto_1

    :cond_1
    invoke-interface {p0, v0}, Lt3/f;->minusKey(Lt3/f$c;)Lt3/f;

    move-result-object p0

    if-ne p0, p1, :cond_2

    new-instance p0, Lt3/c;

    invoke-direct {p0, p2, v1}, Lt3/c;-><init>(Lt3/f;Lt3/f$b;)V

    move-object p2, p0

    goto :goto_1

    :cond_2
    new-instance p1, Lt3/c;

    new-instance v0, Lt3/c;

    invoke-direct {v0, p0, p2}, Lt3/c;-><init>(Lt3/f;Lt3/f$b;)V

    invoke-direct {p1, v0, v1}, Lt3/c;-><init>(Lt3/f;Lt3/f$b;)V

    goto :goto_0

    :goto_1
    return-object p2
.end method
