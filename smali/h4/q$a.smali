.class public final Lh4/q$a;
.super Lt3/b;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh4/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lt3/b<",
        "Lt3/e;",
        "Lh4/q;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Le2/f;)V
    .locals 1

    .line 1
    sget p1, Lt3/e;->c:I

    sget-object p1, Lt3/e$a;->d:Lt3/e$a;

    sget-object v0, Lh4/p;->e:Lh4/p;

    invoke-direct {p0, p1, v0}, Lt3/b;-><init>(Lt3/f$c;Lz3/l;)V

    return-void
.end method
