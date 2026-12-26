.class Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver;Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2149
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2151
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->val$code:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->pair(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 2152
    if-nez v0, :cond_1f

    .line 2153
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->val$app:Landroid/content/Context;

    const-string v1, "Wireless paired. MiraHz can now write rates without Shizuku."

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->showResultNotification(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$1000(Landroid/content/Context;Ljava/lang/String;)V

    .line 2156
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->val$app:Landroid/content/Context;

    const-string v1, "Wireless paired"

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 2157
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->testConnection(Landroid/content/Context;)Ljava/lang/String;

    goto :goto_3c

    .line 2159
    :cond_1f
    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->val$app:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Type the code here to retry."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->showPairingNotification(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->access$400(Landroid/content/Context;Ljava/lang/String;)V

    .line 2161
    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver$1;->val$app:Landroid/content/Context;

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 2163
    :goto_3c
    return-void
.end method
