.class public final Lx2/d;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final a:Z

.field public static final b:Lr2/y;

.field public static final c:Lr2/y;

.field public static final d:Lr2/y;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "java.sql.Date"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lx2/d;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Lx2/d$a;

    const-class v0, Ljava/sql/Date;

    new-instance v0, Lx2/d$b;

    const-class v0, Ljava/sql/Timestamp;

    sget-object v0, Lx2/a;->b:Lr2/y;

    sput-object v0, Lx2/d;->b:Lr2/y;

    sget-object v0, Lx2/b;->b:Lr2/y;

    sput-object v0, Lx2/d;->c:Lr2/y;

    sget-object v0, Lx2/c;->b:Lr2/y;

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lx2/d;->b:Lr2/y;

    sput-object v0, Lx2/d;->c:Lr2/y;

    :goto_1
    sput-object v0, Lx2/d;->d:Lr2/y;

    return-void
.end method
