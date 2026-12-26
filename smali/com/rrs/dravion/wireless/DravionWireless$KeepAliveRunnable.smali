.class final Lcom/rrs/dravion/wireless/DravionWireless$KeepAliveRunnable;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/wireless/DravionWireless;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KeepAliveRunnable"
.end annotation


# instance fields
.field private final app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 501
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$KeepAliveRunnable;->app:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 504
    nop

    :goto_1
    const-wide/32 v0, 0xafc8

    :try_start_4
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_7} :catch_17

    .line 505
    nop

    .line 506
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$KeepAliveRunnable;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->isPaired(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    return-void

    .line 507
    :cond_11
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$KeepAliveRunnable;->app:Landroid/content/Context;

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->keepAliveTick(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->access$200(Landroid/content/Context;)V

    goto :goto_1

    .line 505
    :catch_17
    move-exception v0

    return-void
.end method
