.class public final enum Lw/e$d;
.super Ljava/lang/Enum;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lw/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lw/e$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum d:Lw/e$d;

.field public static final enum e:Lw/e$d;

.field public static final enum f:Lw/e$d;

.field public static final enum g:Lw/e$d;

.field public static final synthetic h:[Lw/e$d;


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    new-instance v0, Lw/e$d;

    const-string v1, "UNDEFINED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lw/e$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lw/e$d;->d:Lw/e$d;

    new-instance v1, Lw/e$d;

    const-string v3, "SETUP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lw/e$d;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lw/e$d;->e:Lw/e$d;

    new-instance v3, Lw/e$d;

    const-string v5, "MOVING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lw/e$d;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lw/e$d;->f:Lw/e$d;

    new-instance v5, Lw/e$d;

    const-string v7, "FINISHED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lw/e$d;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lw/e$d;->g:Lw/e$d;

    const/4 v7, 0x4

    new-array v7, v7, [Lw/e$d;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lw/e$d;->h:[Lw/e$d;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lw/e$d;
    .locals 1

    const-class v0, Lw/e$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lw/e$d;

    return-object p0
.end method

.method public static values()[Lw/e$d;
    .locals 1

    sget-object v0, Lw/e$d;->h:[Lw/e$d;

    invoke-virtual {v0}, [Lw/e$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lw/e$d;

    return-object v0
.end method
