.class public final Lh3/d$a;
.super La4/i;
.source ""

# interfaces
.implements Lz3/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lh3/d;->m()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/l<",
        "Ljava/lang/Integer;",
        "Lq3/e;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic e:Lh3/d;


# direct methods
.method public constructor <init>(Lh3/d;)V
    .locals 0

    iput-object p1, p0, Lh3/d$a;->e:Lh3/d;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 1
    iget-object p0, p0, Lh3/d$a;->e:Lh3/d;

    invoke-static {p0, p1}, Lh3/d;->b(Lh3/d;I)V

    .line 2
    sget-object p0, Lq3/e;->a:Lq3/e;

    return-object p0
.end method
