.class public final Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver;
.super Landroid/content/BroadcastReceiver;
.source "DravionWireless.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/wireless/DravionWireless;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PairReceiver"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 2132
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 2135
    :try_start_0
    invoke-static {p2}, Landroid/app/RemoteInput;->getResultsFromIntent(Landroid/content/Intent;)Landroid/os/Bundle;

    move-result-object p2

    .line 2136
    if-nez p2, :cond_8

    .line 2137
    const/4 p2, 0x0

    goto :goto_e

    :cond_8
    const-string v0, "pairing_code"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p2

    .line 2138
    :goto_e
    if-nez p2, :cond_11

    return-void

    .line 2139
    :cond_11
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "[^0-9]"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2140
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 2141
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2e

    .line 2142
    const-string p2, "Code must be 6 digits. Type the code here."

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->showPairingNotification(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/rrs/dravion/wireless/DravionWireless;->access$400(Landroid/content/Context;Ljava/lang/String;)V

    .line 2144
    return-void

    .line 2146
    :cond_2e
    const-string v0, "Wireless pairing: code received from notification (code not logged)"

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    .line 2148
    const-string v0, "Pairing, please wait"

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->showResultNotification(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->access$1000(Landroid/content/Context;Ljava/lang/String;)V

    .line 2149
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;-><init>(Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver;Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2164
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_45
    .catchall {:try_start_0 .. :try_end_45} :catchall_46

    .line 2167
    goto :goto_4e

    .line 2165
    :catchall_46
    move-exception p1

    .line 2166
    const-string p2, "DravionWireless"

    const-string v0, "pair receiver failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2168
    :goto_4e
    return-void
.end method
