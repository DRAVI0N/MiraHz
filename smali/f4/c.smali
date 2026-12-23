.class public final Lf4/c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lf4/e;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "K:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lf4/e<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final a:Lf4/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lf4/e<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lz3/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/l<",
            "TT;TK;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lf4/e;Lz3/l;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf4/e<",
            "+TT;>;",
            "Lz3/l<",
            "-TT;+TK;>;)V"
        }
    .end annotation

    const-string v0, "keySelector"

    invoke-static {p2, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf4/c;->a:Lf4/e;

    iput-object p2, p0, Lf4/c;->b:Lz3/l;

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lf4/b;

    iget-object v1, p0, Lf4/c;->a:Lf4/e;

    invoke-interface {v1}, Lf4/e;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iget-object p0, p0, Lf4/c;->b:Lz3/l;

    invoke-direct {v0, v1, p0}, Lf4/b;-><init>(Ljava/util/Iterator;Lz3/l;)V

    return-object v0
.end method
