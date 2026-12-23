.class public abstract enum Lr2/u;
.super Ljava/lang/Enum;
.source ""

# interfaces
.implements Lr2/v;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lr2/u;",
        ">;",
        "Lr2/v;"
    }
.end annotation


# static fields
.field public static final enum d:Lr2/u;

.field public static final enum e:Lr2/u;

.field public static final synthetic f:[Lr2/u;


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    new-instance v0, Lr2/u$a;

    const-string v1, "DOUBLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lr2/u$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lr2/u;->d:Lr2/u;

    new-instance v1, Lr2/u$b;

    const-string v3, "LAZILY_PARSED_NUMBER"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lr2/u$b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lr2/u;->e:Lr2/u;

    new-instance v3, Lr2/u$c;

    const-string v5, "LONG_OR_DOUBLE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lr2/u$c;-><init>(Ljava/lang/String;I)V

    new-instance v5, Lr2/u$d;

    const-string v7, "BIG_DECIMAL"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lr2/u$d;-><init>(Ljava/lang/String;I)V

    const/4 v7, 0x4

    new-array v7, v7, [Lr2/u;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lr2/u;->f:[Lr2/u;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILr2/u$a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lr2/u;
    .locals 1

    const-class v0, Lr2/u;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lr2/u;

    return-object p0
.end method

.method public static values()[Lr2/u;
    .locals 1

    sget-object v0, Lr2/u;->f:[Lr2/u;

    invoke-virtual {v0}, [Lr2/u;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lr2/u;

    return-object v0
.end method
