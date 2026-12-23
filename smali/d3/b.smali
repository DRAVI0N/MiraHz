.class public final Ld3/b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ld3/b$a;
    }
.end annotation


# static fields
.field public static final h:Ld3/b$a;

.field public static final i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ld3/b;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final d:I

.field public final e:I

.field public final f:I

.field public g:I


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    new-instance v0, Ld3/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ld3/b$a;-><init>(Le2/f;)V

    sput-object v0, Ld3/b;->h:Ld3/b$a;

    const/16 v0, 0x9

    new-array v0, v0, [Ld3/b;

    new-instance v1, Ld3/b;

    const v2, 0x7f100044

    const/4 v3, 0x0

    const v4, 0x7f08006f

    invoke-direct {v1, v2, v3, v4}, Ld3/b;-><init>(III)V

    aput-object v1, v0, v3

    new-instance v1, Ld3/b;

    const v2, 0x7f100040

    const/4 v3, 0x1

    const v4, 0x7f080066

    invoke-direct {v1, v2, v3, v4}, Ld3/b;-><init>(III)V

    aput-object v1, v0, v3

    new-instance v1, Ld3/b;

    const v2, 0x7f100043

    const/4 v3, 0x3

    const v4, 0x7f08006e

    invoke-direct {v1, v2, v3, v4}, Ld3/b;-><init>(III)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Ld3/b;

    const v4, 0x7f100045

    const/4 v5, 0x6

    const v6, 0x7f080072

    invoke-direct {v1, v4, v5, v6}, Ld3/b;-><init>(III)V

    aput-object v1, v0, v3

    new-instance v1, Ld3/b;

    const v3, 0x7f100046

    const/4 v4, 0x5

    const v6, 0x7f080077

    invoke-direct {v1, v3, v4, v6}, Ld3/b;-><init>(III)V

    const/4 v3, 0x4

    aput-object v1, v0, v3

    new-instance v1, Ld3/b;

    const v6, 0x7f100049

    const/4 v7, 0x7

    const v8, 0x7f08007a

    invoke-direct {v1, v6, v7, v8}, Ld3/b;-><init>(III)V

    aput-object v1, v0, v4

    new-instance v1, Ld3/b;

    const v4, 0x7f10004a

    const v6, 0x7f08008a

    invoke-direct {v1, v4, v3, v6}, Ld3/b;-><init>(III)V

    aput-object v1, v0, v5

    new-instance v1, Ld3/b;

    const v3, 0x7f10004b

    const v4, 0x7f08008c

    invoke-direct {v1, v3, v2, v4}, Ld3/b;-><init>(III)V

    aput-object v1, v0, v7

    new-instance v1, Ld3/b;

    const v2, 0x7f100048

    const/4 v3, -0x1

    const v4, 0x7f080079

    invoke-direct {v1, v2, v3, v4}, Ld3/b;-><init>(III)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    invoke-static {v0}, Le2/f;->j([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Ld3/b;->i:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ld3/b;->d:I

    iput p2, p0, Ld3/b;->e:I

    iput p3, p0, Ld3/b;->f:I

    const/4 p1, 0x2

    iput p1, p0, Ld3/b;->g:I

    return-void
.end method
