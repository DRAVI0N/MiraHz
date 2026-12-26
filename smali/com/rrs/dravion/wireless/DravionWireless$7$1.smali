.class Lcom/rrs/dravion/wireless/DravionWireless$7$1;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/wireless/DravionWireless$7;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rrs/dravion/wireless/DravionWireless$7;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$pairPort:I


# direct methods
.method constructor <init>(Lcom/rrs/dravion/wireless/DravionWireless$7;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2492
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$7;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->val$code:Ljava/lang/String;

    iput p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->val$pairPort:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2494
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$7;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->val$code:Ljava/lang/String;

    iget v2, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->val$pairPort:I

    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->pair(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 2495
    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$7;

    iget-object v1, v1, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcom/rrs/dravion/wireless/DravionWireless$7$1$1;

    invoke-direct {v2, p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless$7$1$1;-><init>(Lcom/rrs/dravion/wireless/DravionWireless$7$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2504
    if-nez v0, :cond_2e

    .line 2505
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$7;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->testConnection(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 2506
    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$7;

    iget-object v1, v1, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcom/rrs/dravion/wireless/DravionWireless$7$1$2;

    invoke-direct {v2, p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless$7$1$2;-><init>(Lcom/rrs/dravion/wireless/DravionWireless$7$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2514
    :cond_2e
    return-void
.end method
