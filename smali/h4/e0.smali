.class public abstract Lh4/e0;
.super Lh4/q;
.source ""

# interfaces
.implements Ljava/io/Closeable;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    sget-object v0, Lh4/q;->d:Lh4/q$a;

    sget-object v1, Lh4/d0;->e:Lh4/d0;

    const-string v2, "baseKey"

    .line 2
    invoke-static {v0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "safeCast"

    invoke-static {v1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh4/q;-><init>()V

    return-void
.end method
