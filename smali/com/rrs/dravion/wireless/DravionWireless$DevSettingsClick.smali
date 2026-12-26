.class final Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/wireless/DravionWireless;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DevSettingsClick"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final dialog:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/AlertDialog;)V
    .registers 3

    .line 516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 517
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;->dialog:Landroid/app/AlertDialog;

    .line 518
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 521
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x2bf20

    add-long/2addr v0, v2

    .line 520
    # setter for: Lcom/rrs/dravion/wireless/DravionWireless;->pairingPendingUntil:J
    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$302(J)J

    .line 522
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;->ctx:Landroid/content/Context;

    const-string v0, "Turn on Wireless debugging, tap Pair device with pairing code, then type the code here."

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->showPairingNotification(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->access$400(Landroid/content/Context;Ljava/lang/String;)V

    .line 526
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;->ctx:Landroid/content/Context;

    const-string v0, "Wireless pairing: Open developer settings button, notification code entry armed"

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    .line 529
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 530
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/rrs/dravion/wireless/DravionWireless;->openDeveloperSettings(Landroid/content/Context;)V

    .line 531
    return-void
.end method
