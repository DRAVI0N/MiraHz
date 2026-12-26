.class Lcom/rrs/dravion/wireless/DravionWireless$7;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/wireless/DravionWireless;->showDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$codeInput:Landroid/widget/EditText;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$portInput:Landroid/widget/EditText;

.field final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/content/Context;Landroid/app/Activity;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2483
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$codeInput:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$portInput:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$status:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$ctx:Landroid/content/Context;

    iput-object p5, p0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 2485
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$codeInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2486
    nop

    .line 2488
    :try_start_f
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$portInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_22

    .line 2489
    goto :goto_24

    :catchall_22
    move-exception v0

    const/4 v0, 0x0

    .line 2490
    :goto_24
    nop

    .line 2491
    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$7;->val$status:Landroid/widget/TextView;

    const-string v2, "Pairing, please wait"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2492
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/rrs/dravion/wireless/DravionWireless$7$1;

    invoke-direct {v2, p0, p1, v0}, Lcom/rrs/dravion/wireless/DravionWireless$7$1;-><init>(Lcom/rrs/dravion/wireless/DravionWireless$7;Ljava/lang/String;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2515
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2516
    return-void
.end method
