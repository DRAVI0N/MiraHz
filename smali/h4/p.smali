.class public final Lh4/p;
.super La4/i;
.source ""

# interfaces
.implements Lz3/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/l<",
        "Lt3/f$b;",
        "Lh4/q;",
        ">;"
    }
.end annotation


# static fields
.field public static final e:Lh4/p;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lh4/p;

    invoke-direct {v0}, Lh4/p;-><init>()V

    sput-object v0, Lh4/p;->e:Lh4/p;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lt3/f$b;

    .line 1
    instance-of p0, p1, Lh4/q;

    if-eqz p0, :cond_0

    check-cast p1, Lh4/q;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method
