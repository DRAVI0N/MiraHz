.class Lcom/rrs/dravion/wireless/DravionWireless$3;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/wireless/DravionWireless;->onAccessibilityEvent(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$pairCode:Ljava/lang/String;

.field final synthetic val$pairPort:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2021
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$pairCode:Ljava/lang/String;

    iput p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$pairPort:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2023
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$pairCode:Ljava/lang/String;

    iget v2, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$pairPort:I

    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->pair(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 2024
    const/4 v1, 0x0

    # setter for: Lcom/rrs/dravion/wireless/DravionWireless;->autoPairRunning:Z
    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$902(Z)Z

    .line 2025
    if-nez v0, :cond_2c

    .line 2026
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$app:Landroid/content/Context;

    const-string v1, "Wireless paired. MiraHz can now write rates without Shizuku."

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->showResultNotification(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$1000(Landroid/content/Context;Ljava/lang/String;)V

    .line 2029
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$app:Landroid/content/Context;

    const-string v1, "Wireless paired"

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 2030
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$3$1;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/wireless/DravionWireless$3$1;-><init>(Lcom/rrs/dravion/wireless/DravionWireless$3;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2032
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_4f

    .line 2034
    :cond_2c
    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$app:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Auto pairing failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Type the code here to retry."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->showPairingNotification(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->access$400(Landroid/content/Context;Ljava/lang/String;)V

    .line 2037
    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$app:Landroid/content/Context;

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 2039
    :goto_4f
    return-void
.end method
