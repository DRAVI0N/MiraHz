.class final Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/wireless/DravionWireless;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WifiFreeClick"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private phase:I

.field private result:Ljava/lang/String;

.field private final status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 4

    .line 546
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 544
    const/4 v0, 0x0

    iput v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->phase:I

    .line 545
    const-string v0, ""

    iput-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->result:Ljava/lang/String;

    .line 547
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->activity:Landroid/app/Activity;

    .line 548
    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->status:Landroid/widget/TextView;

    .line 549
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 551
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/rrs/dravion/wireless/DravionWireless;->isPaired(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_10

    .line 552
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->status:Landroid/widget/TextView;

    const-string v0, "Pair once first (Start easy pairing). After that MiraHz can try to turn Wireless debugging back on by itself."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 555
    return-void

    .line 557
    :cond_10
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->activity:Landroid/app/Activity;

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z
    invoke-static {p1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$500(Landroid/content/Context;)Z

    move-result p1

    const-string v0, "mirahz-wireless-wififree"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_38

    .line 562
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->status:Landroid/widget/TextView;

    const-string v3, "One-time setup first: MiraHz will try to get the auto re-enable permission through Shizuku (keep it running and authorized), or turn Wi-Fi and Wireless debugging on once and tap Test connection. Trying now, please wait"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 568
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->activity:Landroid/app/Activity;

    const-string v3, "Wireless auto-enable: start-without-Wi-Fi tapped without grant, trying one-time grant flow"

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    .line 571
    # setter for: Lcom/rrs/dravion/wireless/DravionWireless;->forceAutoEnableNext:Z
    invoke-static {v2}, Lcom/rrs/dravion/wireless/DravionWireless;->access$602(Z)Z

    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->forcePlainNext()V

    .line 572
    iput v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->phase:I

    .line 573
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 574
    return-void

    .line 576
    :cond_38
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->status:Landroid/widget/TextView;

    const-string v3, "Optional: turn Wi-Fi off yourself (MiraHz never turns Wi-Fi off), wait about 10 seconds. MiraHz keeps trying to turn Wireless debugging on by itself. Trying now, please wait"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 581
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->activity:Landroid/app/Activity;

    const-string v3, "Wireless auto-enable: start-without-Wi-Fi tapped by user, running auto re-enable loop"

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    .line 583
    # setter for: Lcom/rrs/dravion/wireless/DravionWireless;->forceAutoEnableNext:Z
    invoke-static {v2}, Lcom/rrs/dravion/wireless/DravionWireless;->access$602(Z)Z

    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->forcePlainNext()V

    .line 584
    iput v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->phase:I

    .line 585
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 586
    return-void
.end method

.method public run()V
    .registers 4

    .line 588
    iget v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->phase:I

    if-nez v0, :cond_1c

    .line 589
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->testConnection(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->result:Ljava/lang/String;

    .line 590
    const/4 v0, 0x1

    iput v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->phase:I

    .line 591
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_44

    .line 593
    :cond_1c
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->activityAlive(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_25

    return-void

    .line 594
    :cond_25
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->result:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". If Android did not start Wireless debugging without Wi-Fi, turn Wi-Fi back on once and MiraHz reconnects by itself, no pairing again."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->refreshSettings(Landroid/app/Activity;)V

    .line 600
    :goto_44
    return-void
.end method
