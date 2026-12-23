.class public final Ls3/a;
.super Ljava/lang/Thread;
.source ""


# instance fields
.field public final synthetic d:Lz3/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/a<",
            "Lq3/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lz3/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz3/a<",
            "Lq3/e;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ls3/a;->d:Lz3/a;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    iget-object p0, p0, Ls3/a;->d:Lz3/a;

    invoke-interface {p0}, Lz3/a;->a()Ljava/lang/Object;

    return-void
.end method
