.class public final Lcom/rrs/dravion/services/DravionAccessibilityService$Receiver;
.super Landroid/content/BroadcastReceiver;
.source "DravionAccessibilityService.java"

# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/services/DravionAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Receiver"
.end annotation


# instance fields
.field public final synthetic service:Lcom/rrs/dravion/services/DravionAccessibilityService;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/services/DravionAccessibilityService;)V
    .locals 0

    iput-object p1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService$Receiver;->service:Lcom/rrs/dravion/services/DravionAccessibilityService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService$Receiver;->service:Lcom/rrs/dravion/services/DravionAccessibilityService;

    if-eqz v0, :done

    invoke-virtual {v0, p2}, Lcom/rrs/dravion/services/DravionAccessibilityService;->onBroadcast(Landroid/content/Intent;)V

    :done
    return-void
.end method
