.class public Lr2/f;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr2/x<",
        "Ljava/util/concurrent/atomic/AtomicLong;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lr2/x;


# direct methods
.method public constructor <init>(Lr2/x;)V
    .locals 0

    iput-object p1, p0, Lr2/f;->a:Lr2/x;

    invoke-direct {p0}, Lr2/x;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object p0, p0, Lr2/f;->a:Lr2/x;

    invoke-virtual {p0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-direct {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    return-object p1
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 2

    check-cast p2, Ljava/util/concurrent/atomic/AtomicLong;

    .line 1
    iget-object p0, p0, Lr2/f;->a:Lr2/x;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    return-void
.end method
