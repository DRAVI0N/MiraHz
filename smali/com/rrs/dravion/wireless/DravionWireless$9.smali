.class Lcom/rrs/dravion/wireless/DravionWireless$9;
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
.method constructor <init>(Landroid/content/Context;Landroid/widget/TextView;Landroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2535
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$9;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$9;->val$status:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$9;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 10

    .line 2537
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$9;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/rrs/dravion/wireless/DravionWireless;->forget(Landroid/content/Context;)V

    .line 2538
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$9;->val$status:Landroid/widget/TextView;

    const-string v0, "Forgetting pairing in background. Plain ADB 5555 clear result will be in Diagnostics; if it could not be cleared, keep Shizuku authorized and Forget again or restart the phone. Also remove MiraHz under Wireless debugging paired devices if you want the phone to forget it too"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2542
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$9;->val$status:Landroid/widget/TextView;

    new-instance v7, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/rrs/dravion/wireless/DravionWireless$9;->val$activity:Landroid/app/Activity;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;-><init>(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)V

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, v7, v0, v1}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2544
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$9;->val$status:Landroid/widget/TextView;

    new-instance v7, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/rrs/dravion/wireless/DravionWireless$9;->val$activity:Landroid/app/Activity;

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;-><init>(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)V

    const-wide/16 v0, 0xfa0

    invoke-virtual {p1, v7, v0, v1}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2546
    return-void
.end method
