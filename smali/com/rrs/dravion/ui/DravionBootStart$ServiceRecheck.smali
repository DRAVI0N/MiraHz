.class public final Lcom/rrs/dravion/ui/DravionBootStart$ServiceRecheck;
.super Ljava/lang/Object;
.source "DravionBootStart.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/ui/DravionBootStart;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ServiceRecheck"
.end annotation


# instance fields
.field private final svc:Lcom/rrs/dravion/services/ForegroundDetectorService;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/services/ForegroundDetectorService;)V
    .registers 2

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionBootStart$ServiceRecheck;->svc:Lcom/rrs/dravion/services/ForegroundDetectorService;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 104
    :try_start_0
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionBootStart$ServiceRecheck;->svc:Lcom/rrs/dravion/services/ForegroundDetectorService;

    invoke-virtual {v0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->bootRecheck()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v0

    .line 105
    :goto_7
    return-void
.end method
