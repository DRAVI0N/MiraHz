.class public final Lz0/p;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lq3/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<VM:",
        "Lz0/o;",
        ">",
        "Ljava/lang/Object;",
        "Lq3/a<",
        "TVM;>;"
    }
.end annotation


# instance fields
.field public final a:Le4/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le4/b<",
            "TVM;>;"
        }
    .end annotation
.end field

.field public final b:Lz3/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/a<",
            "Lz0/r;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lz3/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/a<",
            "Lz0/q$b;",
            ">;"
        }
    .end annotation
.end field

.field public d:Lz0/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TVM;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Le4/b;Lz3/a;Lz3/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le4/b<",
            "TVM;>;",
            "Lz3/a<",
            "+",
            "Lz0/r;",
            ">;",
            "Lz3/a<",
            "+",
            "Lz0/q$b;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz0/p;->a:Le4/b;

    iput-object p2, p0, Lz0/p;->b:Lz3/a;

    iput-object p3, p0, Lz0/p;->c:Lz3/a;

    return-void
.end method


# virtual methods
.method public getValue()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lz0/p;->d:Lz0/o;

    if-nez v0, :cond_0

    iget-object v0, p0, Lz0/p;->c:Lz3/a;

    invoke-interface {v0}, Lz3/a;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz0/q$b;

    iget-object v1, p0, Lz0/p;->b:Lz3/a;

    invoke-interface {v1}, Lz3/a;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz0/r;

    new-instance v2, Lz0/q;

    invoke-direct {v2, v1, v0}, Lz0/q;-><init>(Lz0/r;Lz0/q$b;)V

    iget-object v0, p0, Lz0/p;->a:Le4/b;

    const-string v1, "<this>"

    .line 2
    invoke-static {v0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, La4/c;

    invoke-interface {v0}, La4/c;->a()Ljava/lang/Class;

    move-result-object v0

    .line 3
    invoke-virtual {v2, v0}, Lz0/q;->a(Ljava/lang/Class;)Lz0/o;

    move-result-object v0

    iput-object v0, p0, Lz0/p;->d:Lz0/o;

    :cond_0
    return-object v0
.end method
