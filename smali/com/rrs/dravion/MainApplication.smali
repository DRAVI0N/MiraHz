.class public final Lcom/rrs/dravion/MainApplication;
.super Landroid/app/Application;
.source ""


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    # Fix227: crash recovery handler first, before engine init,
    # so any later crash opens Diagnostics (with Backup options).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionCrash227;->install227(Landroid/content/Context;)V

    # Dravion: remember the application context for engine and UI preferences.
    # Fix117: guarded - a throw here kills the process before the
    # Accessibility service can bind ("Not working").
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->init(Landroid/content/Context;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :channel

    :catch
    move-exception v0

    :channel
    # Fix120: pre-create the monitor notification channel so FGS
    # promotion is just build + startForeground. Guarded inside.
    invoke-static {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->ensureChannel(Landroid/content/Context;)V

    return-void
.end method
