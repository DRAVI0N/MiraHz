.class Lcom/rrs/dravion/wireless/DravionWireless$7$1$1;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/wireless/DravionWireless$7$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/rrs/dravion/wireless/DravionWireless$7$1;

.field final synthetic val$error:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/wireless/DravionWireless$7$1;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2495
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1$1;->this$1:Lcom/rrs/dravion/wireless/DravionWireless$7$1;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1$1;->val$error:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2497
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1$1;->this$1:Lcom/rrs/dravion/wireless/DravionWireless$7$1;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$7;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->activityAlive(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 2498
    :cond_d
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1$1;->this$1:Lcom/rrs/dravion/wireless/DravionWireless$7$1;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$7;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1$1;->val$error:Ljava/lang/String;

    if-nez v1, :cond_1a

    .line 2499
    const-string v1, "Paired. Testing connection"

    goto :goto_1b

    .line 2500
    :cond_1a
    nop

    .line 2498
    :goto_1b
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2501
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$7$1$1;->this$1:Lcom/rrs/dravion/wireless/DravionWireless$7$1;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$7$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$7;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->refreshSettings(Landroid/app/Activity;)V

    .line 2502
    return-void
.end method
