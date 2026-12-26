.class Lcom/rrs/dravion/wireless/DravionWireless$6;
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

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2475
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$6;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$6;->val$dialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$6;->val$status:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 2477
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$6;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$6;->val$dialog:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$6;->val$status:Landroid/widget/TextView;

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->startEasyPairingFromUi(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;)V
    invoke-static {p1, v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$1100(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;)V

    .line 2478
    return-void
.end method
