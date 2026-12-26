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
    .locals 3

    # Fix120: boot / package-replaced must NEVER start the FGS.
    # Fix118 crash trace started exactly here, and Fix119 (promote
    # first in onCreate/onStartCommand) still crashed: at boot the
    # system is busy, ColorOS autostart policy applies, Shizuku and
    # Accessibility are not bound yet, so detectorMode falls back
    # to usage and startForegroundService() is issued in the worst
    # possible context - if promotion then throws or service
    # creation is delayed past the timeout, the process dies with
    # ForegroundServiceDidNotStartInTimeException and stopSelf()
    # does not settle the contract. Defer instead: log it, return
    # immediately (no detectorMode/Shizuku/AppOps binder work on
    # the boot main thread), and let the next app open start
    # polling. Accessibility engine needs no FGS and is rebound
    # by the system itself after boot.
    :try_start
    # Fix181: boot auto-start in the background (screen never
    # opens). Synchronous inside onReceive: BOOT_COMPLETED /
    # MY_PACKAGE_REPLACED receivers are exempt from the Android
    # 12+ background FGS start ban, and the service promotes
    # first (Fix119/120 lesson: never issue the start delayed,
    # from a Handler, or when promotion cannot settle).
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBootStart;->onBoot(Landroid/content/Context;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch_boot

    return-void

    :catch_boot
    move-exception v0

    const-string v1, "BootReceiver"

    const-string v2, "Boot defer log failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
