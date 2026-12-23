.class public final Lh3/a;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lh3/a$a;
    }
.end annotation


# static fields
.field public static final a:Lh3/a$a;

.field public static final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lq3/b<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 14

    new-instance v0, Lh3/a$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lh3/a$a;-><init>(Le2/f;)V

    sput-object v0, Lh3/a;->a:Lh3/a$a;

    new-instance v0, Lq3/b;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Integer;

    const/16 v2, 0x30

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/16 v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/16 v5, 0x60

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    aput-object v5, v1, v6

    const/16 v5, 0x78

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x3

    aput-object v5, v1, v7

    invoke-static {v1}, Le2/f;->m([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v8, "galaxy s20"

    const-string v9, "galaxy s21"

    const-string v10, "galaxy z fold"

    const-string v11, "galaxy z flip3"

    const-string v12, "galaxy tab s7"

    const-string v13, "galaxy note20 ultra"

    filled-new-array/range {v8 .. v13}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Le2/f;->j([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-direct {v0, v1, v8}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lq3/b;

    new-array v8, v6, [Ljava/lang/Integer;

    aput-object v2, v8, v3

    const/16 v9, 0x5a

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v4

    invoke-static {v8}, Le2/f;->m([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const-string v9, "galaxy a72"

    const-string v10, "galaxy m12"

    const-string v11, "galaxy a52"

    filled-new-array {v9, v10, v11}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Le2/f;->j([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-direct {v1, v8, v9}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v8, Lq3/b;

    new-array v9, v6, [Ljava/lang/Integer;

    aput-object v2, v9, v3

    aput-object v5, v9, v4

    invoke-static {v9}, Le2/f;->m([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v5, "galaxy s20 fe"

    const-string v9, "galaxy a52s"

    const-string v10, "galaxy a52 5g"

    filled-new-array {v5, v9, v10}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Le2/f;->j([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v8, v2, v5}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v2, v7, [Lq3/b;

    aput-object v8, v2, v3

    aput-object v0, v2, v4

    aput-object v1, v2, v6

    invoke-static {v2}, Le2/f;->j([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lh3/a;->b:Ljava/util/List;

    return-void
.end method
