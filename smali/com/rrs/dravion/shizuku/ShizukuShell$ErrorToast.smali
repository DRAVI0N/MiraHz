.class final Lcom/rrs/dravion/shizuku/ShizukuShell$ErrorToast;
.super Ljava/lang/Object;
.source "ShizukuShell.java"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :done

    const-string v1, "dr_shell_error"

    const-string v2, "Could not apply refresh-rate settings. Turn on Modify system settings, or check optional Shizuku/Wireless debugging."

    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method
