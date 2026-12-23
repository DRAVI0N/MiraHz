.class public final Lcom/rrs/dravion/services/ForegroundDetectorService$b;
.super La4/i;
.source ""

# interfaces
.implements Lz3/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/services/ForegroundDetectorService;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/l<",
        "Ljava/lang/Boolean;",
        "Lq3/e;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic e:Lcom/rrs/dravion/services/ForegroundDetectorService;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/services/ForegroundDetectorService;)V
    .locals 0

    iput-object p1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService$b;->e:Lcom/rrs/dravion/services/ForegroundDetectorService;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 1
    iget-object p0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService$b;->e:Lcom/rrs/dravion/services/ForegroundDetectorService;

    .line 2
    iget-boolean v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->q:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->m:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean p1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->p:Z

    const-string v0, "refreshRateSwitcher"

    iget-object p0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->s:Lh3/d;

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lh3/d;->h()V

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lx/d;->g(Ljava/lang/String;)V

    throw v1

    :cond_2
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lh3/d;->i()V

    goto :goto_0

    :cond_3
    invoke-static {v0}, Lx/d;->g(Ljava/lang/String;)V

    throw v1

    .line 3
    :cond_4
    :goto_0
    sget-object p0, Lq3/e;->a:Lq3/e;

    return-object p0
.end method
