.class Lcom/rrs/dravion/wireless/DravionWireless$2$1;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/wireless/DravionWireless$2;->onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rrs/dravion/wireless/DravionWireless$2;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/wireless/DravionWireless$2;)V
    .registers 2

    .line 1083
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$2$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 3

    .line 1084
    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 4

    .line 1086
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v0

    if-lez v0, :cond_18

    .line 1087
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$2$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$2;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$2;->val$foundPort:[I

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result p1

    aput p1, v0, v1

    .line 1088
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$2$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$2;

    iget-object p1, p1, Lcom/rrs/dravion/wireless/DravionWireless$2;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1090
    :cond_18
    return-void
.end method
