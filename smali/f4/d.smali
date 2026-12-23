.class public final Lf4/d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lf4/e;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lf4/e<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final a:Lz3/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lz3/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/l<",
            "TT;TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lz3/a;Lz3/l;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz3/a<",
            "+TT;>;",
            "Lz3/l<",
            "-TT;+TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf4/d;->a:Lz3/a;

    iput-object p2, p0, Lf4/d;->b:Lz3/l;

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lf4/d$a;

    invoke-direct {v0, p0}, Lf4/d$a;-><init>(Lf4/d;)V

    return-object v0
.end method
