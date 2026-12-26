.class Lcom/rrs/dravion/wireless/DravionWireless$10;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2548
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$10;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    .line 2550
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$10;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/rrs/dravion/wireless/DravionWireless;->refreshSettings(Landroid/app/Activity;)V

    .line 2551
    return-void
.end method
