.class public final Lf4/j;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lf4/e;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lf4/e<",
        "TR;>;"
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
            "TT;TR;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lf4/e;Lz3/l;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf4/e<",
            "+TT;>;",
            "Lz3/l<",
            "-TT;+TR;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf4/j;->a:Lf4/e;

    iput-object p2, p0, Lf4/j;->b:Lz3/l;

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TR;>;"
        }
    .end annotation

    new-instance v0, Lf4/j$a;

    invoke-direct {v0, p0}, Lf4/j$a;-><init>(Lf4/j;)V

    return-object v0
.end method
