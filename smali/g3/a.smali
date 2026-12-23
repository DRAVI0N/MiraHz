.class public final Lg3/a;
.super Ljava/lang/Object;
.source ""

# Dravion: this class used to enable / query the AccessibilityService through
# Settings.Secure.  The callers (permission gate, PermissionsActivity, TabActivity)
# are kept unchanged; the two helpers now implement the Usage Access flow instead.


# direct methods
# a(): ensure foreground monitoring is running.
#      Usage Access missing -> opens Usage Access settings (once per process).
#      Usage Access granted -> starts ForegroundDetectorService.
.method public static final a(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->ensureRunning(Landroid/content/Context;)V

    return-void
.end method

# b(): "is the detector permission enabled" -> Usage Access granted.
.method public static final b(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->isGranted(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method
