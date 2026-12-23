.class public final Lj4/p$c;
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
        "Lj4/s;",
        "Lt3/f$b;",
        "Lj4/s;",
        ">;"
    }
.end annotation


# static fields
.field public static final e:Lj4/p$c;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lj4/p$c;

    invoke-direct {v0}, Lj4/p$c;-><init>()V

    sput-object v0, Lj4/p$c;->e:Lj4/p$c;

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
    .locals 2

    check-cast p1, Lj4/s;

    check-cast p2, Lt3/f$b;

    .line 1
    instance-of p0, p2, Lh4/v0;

    if-eqz p0, :cond_0

    check-cast p2, Lh4/v0;

    iget-object p0, p1, Lj4/s;->a:Lt3/f;

    invoke-interface {p2, p0}, Lh4/v0;->l(Lt3/f;)Ljava/lang/Object;

    move-result-object p0

    .line 2
    iget-object v0, p1, Lj4/s;->b:[Ljava/lang/Object;

    iget v1, p1, Lj4/s;->d:I

    aput-object p0, v0, v1

    iget-object p0, p1, Lj4/s;->c:[Lh4/v0;

    add-int/lit8 v0, v1, 0x1

    iput v0, p1, Lj4/s;->d:I

    aput-object p2, p0, v1

    :cond_0
    return-object p1
.end method
