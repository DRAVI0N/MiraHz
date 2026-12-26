.class Lcom/rrs/dravion/wireless/DravionWireless$2;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/wireless/DravionWireless;->discoverPort(Landroid/content/Context;Ljava/lang/String;I)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$foundPort:[I

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$nsd:Landroid/net/nsd/NsdManager;


# direct methods
.method constructor <init>(Ljava/util/concurrent/CountDownLatch;Landroid/net/nsd/NsdManager;[I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1073
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$2;->val$latch:Ljava/util/concurrent/CountDownLatch;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$2;->val$nsd:Landroid/net/nsd/NsdManager;

    iput-object p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$2;->val$foundPort:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDiscoveryStarted(Ljava/lang/String;)V
    .registers 2

    .line 1074
    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .registers 2

    .line 1075
    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 4

    .line 1083
    :try_start_0
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$2;->val$nsd:Landroid/net/nsd/NsdManager;

    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$2$1;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/wireless/DravionWireless$2$1;-><init>(Lcom/rrs/dravion/wireless/DravionWireless$2;)V

    invoke-virtual {v0, p1, v1}, Landroid/net/nsd/NsdManager;->resolveService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 1092
    :catchall_b
    move-exception p1

    :goto_c
    nop

    .line 1093
    return-void
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 2

    .line 1080
    return-void
.end method

.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .registers 3

    .line 1077
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$2;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1078
    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .registers 3

    .line 1079
    return-void
.end method
