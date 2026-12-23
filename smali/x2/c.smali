.class public Lx2/c;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr2/x<",
        "Ljava/sql/Timestamp;",
        ">;"
    }
.end annotation


# static fields
.field public static final b:Lr2/y;


# instance fields
.field public final a:Lr2/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/x<",
            "Ljava/util/Date;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lx2/c$a;

    invoke-direct {v0}, Lx2/c$a;-><init>()V

    sput-object v0, Lx2/c;->b:Lr2/y;

    return-void
.end method

.method public constructor <init>(Lr2/x;Lx2/c$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lr2/x;-><init>()V

    iput-object p1, p0, Lx2/c;->a:Lr2/x;

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object p0, p0, Lx2/c;->a:Lr2/x;

    invoke-virtual {p0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Date;

    if-eqz p0, :cond_0

    new-instance p1, Ljava/sql/Timestamp;

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-direct {p1, v0, v1}, Ljava/sql/Timestamp;-><init>(J)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Ljava/sql/Timestamp;

    .line 1
    iget-object p0, p0, Lx2/c;->a:Lr2/x;

    invoke-virtual {p0, p1, p2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    return-void
.end method
