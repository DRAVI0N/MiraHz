.class public final Lk4/b;
.super Lk4/c;
.source ""


# static fields
.field public static final j:Lk4/b;

.field public static final k:Lh4/q;


# direct methods
.method public static constructor <clinit>()V
    .locals 10

    new-instance v0, Lk4/b;

    invoke-direct {v0}, Lk4/b;-><init>()V

    sput-object v0, Lk4/b;->j:Lk4/b;

    new-instance v1, Lk4/e;

    .line 1
    sget v2, Lj4/o;->a:I

    const/16 v3, 0x40

    if-ge v3, v2, :cond_0

    move v5, v2

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xc

    const/4 v9, 0x0

    const-string v4, "kotlinx.coroutines.io.parallelism"

    .line 2
    invoke-static/range {v4 .. v9}, Le2/f;->r(Ljava/lang/String;IIIILjava/lang/Object;)I

    move-result v2

    const/4 v3, 0x1

    const-string v4, "Dispatchers.IO"

    invoke-direct {v1, v0, v2, v4, v3}, Lk4/e;-><init>(Lk4/c;ILjava/lang/String;I)V

    sput-object v1, Lk4/b;->k:Lh4/q;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-direct {p0, v0, v0, v1, v2}, Lk4/c;-><init>(IILjava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Dispatchers.Default cannot be closed"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    const-string p0, "Dispatchers.Default"

    return-object p0
.end method
