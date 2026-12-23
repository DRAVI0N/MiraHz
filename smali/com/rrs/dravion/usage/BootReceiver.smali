.class public final Lcom/rrs/dravion/usage/BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BootReceiver.java"

# Dravion: restart foreground monitoring after boot / app update (never opens settings).


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-static {p1}, Lcom/rrs/dravion/usage/UsageAccess;->startIfGranted(Landroid/content/Context;)V

    return-void
.end method
