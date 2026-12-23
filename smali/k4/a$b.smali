.class public final enum Lk4/a$b;
.super Ljava/lang/Enum;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lk4/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lk4/a$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum d:Lk4/a$b;

.field public static final enum e:Lk4/a$b;

.field public static final enum f:Lk4/a$b;

.field public static final enum g:Lk4/a$b;

.field public static final enum h:Lk4/a$b;

.field public static final synthetic i:[Lk4/a$b;


# direct methods
.method public static constructor <clinit>()V
    .locals 11

    new-instance v0, Lk4/a$b;

    const-string v1, "CPU_ACQUIRED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lk4/a$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk4/a$b;->d:Lk4/a$b;

    new-instance v1, Lk4/a$b;

    const-string v3, "BLOCKING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lk4/a$b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lk4/a$b;->e:Lk4/a$b;

    new-instance v3, Lk4/a$b;

    const-string v5, "PARKING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lk4/a$b;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lk4/a$b;->f:Lk4/a$b;

    new-instance v5, Lk4/a$b;

    const-string v7, "DORMANT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lk4/a$b;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lk4/a$b;->g:Lk4/a$b;

    new-instance v7, Lk4/a$b;

    const-string v9, "TERMINATED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lk4/a$b;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lk4/a$b;->h:Lk4/a$b;

    const/4 v9, 0x5

    new-array v9, v9, [Lk4/a$b;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lk4/a$b;->i:[Lk4/a$b;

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

.method public static valueOf(Ljava/lang/String;)Lk4/a$b;
    .locals 1

    const-class v0, Lk4/a$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lk4/a$b;

    return-object p0
.end method

.method public static values()[Lk4/a$b;
    .locals 2

    sget-object v0, Lk4/a$b;->i:[Lk4/a$b;

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lk4/a$b;

    return-object v0
.end method
