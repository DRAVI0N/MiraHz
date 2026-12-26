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
    .locals 3

    # Fix117: guarded; a throw here crashed the whole process and
    # Android marked the Accessibility service "Not working".
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService$Receiver;->service:Lcom/rrs/dravion/services/DravionAccessibilityService;

    if-eqz v0, :done

    invoke-virtual {v0, p2}, Lcom/rrs/dravion/services/DravionAccessibilityService;->onBroadcast(Landroid/content/Intent;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    :try_log
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService$Receiver;->service:Lcom/rrs/dravion/services/DravionAccessibilityService;

    if-eqz v1, :done

    const-string v2, "broadcast receiver"

    invoke-virtual {v1, v2, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_log_end
    .catchall {:try_log .. :try_log_end} :catch_log

    goto :done

    :catch_log
    move-exception v0

    :done
    return-void
.end method
