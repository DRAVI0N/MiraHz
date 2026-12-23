.class public final Lh4/j0;
.super Lh4/n0;
.source ""


# instance fields
.field public final h:Lz3/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/l<",
            "Ljava/lang/Throwable;",
            "Lq3/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lz3/l;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz3/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lq3/e;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lh4/n0;-><init>()V

    iput-object p1, p0, Lh4/j0;->h:Lz3/l;

    return-void
.end method


# virtual methods
.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Throwable;

    .line 1
    iget-object p0, p0, Lh4/j0;->h:Lz3/l;

    invoke-interface {p0, p1}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    sget-object p0, Lq3/e;->a:Lq3/e;

    return-object p0
.end method

.method public m(Ljava/lang/Throwable;)V
    .locals 0

    iget-object p0, p0, Lh4/j0;->h:Lz3/l;

    invoke-interface {p0, p1}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
