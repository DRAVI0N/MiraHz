.class public final Lj4/p$b;
.super La4/i;
.source ""

# interfaces
.implements Lz3/p;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lj4/p;-><clinit>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/p<",
        "Lh4/v0<",
        "*>;",
        "Lt3/f$b;",
        "Lh4/v0<",
        "*>;>;"
    }
.end annotation


# static fields
.field public static final e:Lj4/p$b;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lj4/p$b;

    invoke-direct {v0}, Lj4/p$b;-><init>()V

    sput-object v0, Lj4/p$b;->e:Lj4/p$b;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lh4/v0;

    check-cast p2, Lt3/f$b;

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    instance-of p0, p2, Lh4/v0;

    if-eqz p0, :cond_1

    check-cast p2, Lh4/v0;

    move-object p1, p2

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    move-object p1, p0

    :goto_0
    return-object p1
.end method
