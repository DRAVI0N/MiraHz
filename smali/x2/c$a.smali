.class public Lx2/c$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lr2/y;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lx2/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lr2/h;Ly2/a;)Lr2/x;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lr2/h;",
            "Ly2/a<",
            "TT;>;)",
            "Lr2/x<",
            "TT;>;"
        }
    .end annotation

    .line 1
    iget-object p0, p2, Ly2/a;->a:Ljava/lang/Class;

    .line 2
    const-class p2, Ljava/sql/Timestamp;

    const/4 v0, 0x0

    if-ne p0, p2, :cond_0

    const-class p0, Ljava/util/Date;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    new-instance p2, Ly2/a;

    invoke-direct {p2, p0}, Ly2/a;-><init>(Ljava/lang/reflect/Type;)V

    .line 4
    invoke-virtual {p1, p2}, Lr2/h;->b(Ly2/a;)Lr2/x;

    move-result-object p0

    .line 5
    new-instance p1, Lx2/c;

    invoke-direct {p1, p0, v0}, Lx2/c;-><init>(Lr2/x;Lx2/c$a;)V

    return-object p1

    :cond_0
    return-object v0
.end method
