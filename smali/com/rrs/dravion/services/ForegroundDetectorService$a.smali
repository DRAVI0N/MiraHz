.class public final Lcom/rrs/dravion/services/ForegroundDetectorService$a;
.super La4/i;
.source ""

# interfaces
.implements Lz3/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/services/ForegroundDetectorService;->a()V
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
.field public final synthetic e:Lcom/rrs/dravion/services/ForegroundDetectorService;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/services/ForegroundDetectorService;)V
    .locals 0

    iput-object p1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService$a;->e:Lcom/rrs/dravion/services/ForegroundDetectorService;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 1
    iget-object p0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService$a;->e:Lcom/rrs/dravion/services/ForegroundDetectorService;

    sget v0, Lcom/rrs/dravion/services/ForegroundDetectorService;->v:I

    .line 2
    invoke-virtual {p0, p1}, Lcom/rrs/dravion/services/ForegroundDetectorService;->c(I)V

    .line 3
    sget-object p0, Lq3/e;->a:Lq3/e;

    return-object p0
.end method
