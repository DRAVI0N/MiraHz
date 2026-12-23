.class public abstract Lt3/b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lt3/f$c;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<B::",
        "Lt3/f$b;",
        "E::TB;>",
        "Ljava/lang/Object;",
        "Lt3/f$c<",
        "TE;>;"
    }
.end annotation


# instance fields
.field public final d:Lz3/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/l<",
            "Lt3/f$b;",
            "TE;>;"
        }
    .end annotation
.end field

.field public final e:Lt3/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt3/f$c<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lt3/f$c;Lz3/l;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt3/f$c<",
            "TB;>;",
            "Lz3/l<",
            "-",
            "Lt3/f$b;",
            "+TE;>;)V"
        }
    .end annotation

    const-string v0, "baseKey"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lt3/b;->d:Lz3/l;

    instance-of p2, p1, Lt3/b;

    if-eqz p2, :cond_0

    check-cast p1, Lt3/b;

    iget-object p1, p1, Lt3/b;->e:Lt3/f$c;

    :cond_0
    iput-object p1, p0, Lt3/b;->e:Lt3/f$c;

    return-void
.end method
