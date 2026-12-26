.class Lcom/rrs/dravion/wireless/DravionWireless$8;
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

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/content/Context;Landroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2518
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$8;->val$status:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$8;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$8;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 2520
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$8;->val$status:Landroid/widget/TextView;

    const-string v0, "Testing, please wait"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2521
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/rrs/dravion/wireless/DravionWireless$8$1;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/wireless/DravionWireless$8$1;-><init>(Lcom/rrs/dravion/wireless/DravionWireless$8;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2532
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 2533
    return-void
.end method
