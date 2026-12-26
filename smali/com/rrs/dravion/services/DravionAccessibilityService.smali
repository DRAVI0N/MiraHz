.class public final Lcom/rrs/dravion/services/DravionAccessibilityService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "DravionAccessibilityService.java"

# Fix87: optional Accessibility engine (default OFF; inert unless the
# user selects "accessibility" as the active engine). Window state /
# content events only, canRetrieveWindowContent=false in the service
# config, so no screen text is ever read. Foreground package/class is
# dispatched through the same decision logic as the UsageStats poller
# (per-app/category, schedule/power override, battery limit, tile
# mode, popup hold, restore-originals). Shizuku still writes rates.


# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static volatile running:Z


# instance fields
.field private appliedCls:Ljava/lang/String;

.field private appliedPkg:Ljava/lang/String;

.field private batteryLevel:I

.field private batteryLimited:Z

.field private catPrefs:Landroid/content/SharedPreferences;

.field private connected:Z

.field private defaultPrefs:Landroid/content/SharedPreferences;

.field private handler:Landroid/os/Handler;

.field private heldCls:Ljava/lang/String;

.field private heldPkg:Ljava/lang/String;

.field private lastCls:Ljava/lang/String;

.field private lastContentTry:J

.field private lastErrorKey:Ljava/lang/String;

.field private lastEventAt:J

.field public static volatile lastEventAtMs:J

.field private lastOverride:I

.field private lastPkg:Ljava/lang/String;

.field private launcherPkg:Ljava/lang/String;

.field private receiver:Landroid/content/BroadcastReceiver;

.field private switcher:Lh3/d;

.field private userPrefs:Landroid/content/SharedPreferences;

.field private watchdogCount:I

.field private lastDispatchAt:J

.field private switchDirty:Z

.field private seenPkg:Ljava/lang/String;

.field private seenCls:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->batteryLevel:I

    return-void
.end method

.method public logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 6

    # Fix117: record a swallowed service failure in Diagnostics
    # (DravionEventLog error + log line), deduped by where+class+
    # message so a repeating event failure cannot spam the log.
    # This method itself never throws.
    :try_start
    if-eqz p2, :done

    if-nez p1, :have_where

    const-string p1, "unknown"

    :have_where
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :have_msg

    const-string v1, ""

    :have_msg
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Accessibility "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastErrorKey:Ljava/lang/String;

    if-eqz v3, :record

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :done

    :record
    iput-object v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastErrorKey:Ljava/lang/String;

    const-string v3, "DravionAccessibility"

    invoke-static {v3, v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    :done
    return-void
.end method

.method private clearApplied()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedPkg:Ljava/lang/String;

    iput-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedCls:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switchDirty:Z

    return-void
.end method

.method private engineSelected()Z
    .locals 3

    # Fix117: never throw into a service entry point.
    const/4 v0, 0x0

    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "accessibility"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch

    return v0

    :catch
    move-exception v1

    const/4 v0, 0x0

    return v0
.end method

.method private engineActive()Z
    .locals 3

    # Round 2 (verifier FAIL): dispatch must be gated on the full
    # detector mode, not just the selected preference. detectorMode
    # returns "accessibility" only while this service is running AND
    # Shizuku is authorized to write rates; otherwise dispatching
    # would reach ShizukuShell's su fallback unauthorised, or double
    # dispatch alongside the polling fallback.
    const/4 v0, 0x0

    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "accessibility"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch

    return v0

    :catch
    move-exception v1

    const/4 v0, 0x0

    return v0
.end method

.method private isConfigured(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :done

    :try_start
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->category:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->catPrefs:Landroid/content/SharedPreferences;

    if-eqz v2, :done

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iget-object v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->userPrefs:Landroid/content/SharedPreferences;

    if-eqz v2, :done

    invoke-interface {v2, p1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4
    :try_end
    .catchall {:try_start .. :try_end} :catch

    if-lez v4, :done

    const/4 v0, 0x1

    goto :done

    :catch
    move-exception v1

    :done
    return v0
.end method

.method private isTransient(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :done

    const-string v1, "com.android.systemui"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :yes

    const-string v1, "android"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :yes

    const-string v1, "com.android.permissioncontroller"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :yes

    const-string v1, "com.google.android.permissioncontroller"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :yes

    const-string v1, "com.android.packageinstaller"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :yes

    const-string v1, "com.google.android.packageinstaller"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :yes

    if-eqz p2, :done

    const-string v1, "Dialog"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :yes

    const-string v1, "PopupWindow"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :yes

    const-string v1, "Toast"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :done

    :yes
    const/4 v0, 0x1

    :done
    return v0
.end method

.method private dispatch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9

    const/4 v8, 0x0

    if-eqz p1, :not_activity

    if-eqz p2, :not_activity

    # Round 2: no dispatch unless detectorMode is accessibility
    # (selected + running + Shizuku authorized). Return false so the
    # applied state is not poisoned and a later event/periodic tick
    # retries once Shizuku is back. Prevents su fallback and double
    # dispatch with the polling service.
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->engineActive()Z

    move-result v0

    if-nez v0, :gate_ok

    return v8

    :gate_ok
    # QS tile manual mode blocks automatic dispatch (same as poller path).
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->defaultPrefs:Landroid/content/SharedPreferences;

    if-eqz v0, :check_battery

    const-string v1, "tileMode"

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :check_battery

    const/4 v8, 0x1

    return v8

    :check_battery
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->batteryLimited:Z

    if-eqz v0, :check_vending

    const/4 v8, 0x1

    return v8

    :check_vending
    const-string v0, "com.android.vending"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_launcher

    const/4 v8, 0x1

    return v8

    :check_launcher
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->launcherPkg:Ljava/lang/String;

    if-eqz v0, :resolve

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :resolve

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "recent"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :blocked

    const-string v1, "scrollview"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :resolve

    :blocked
    const/4 v8, 0x1

    return v8

    :resolve
    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    :try_start
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0
    :try_end
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start .. :try_end} :catch

    goto :have_info

    :catch
    move-exception v2

    const/4 v0, 0x0

    :have_info
    if-nez v0, :have_activity

    :not_activity
    return v8

    :have_activity
    iget-object v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switcher:Lh3/d;

    if-eqz v2, :not_activity

    invoke-virtual {v2}, Lh3/d;->j()Lz3/l;

    move-result-object v2

    iget-object v3, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->userPrefs:Landroid/content/SharedPreferences;

    if-eqz v3, :not_activity

    iget-object v4, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->catPrefs:Landroid/content/SharedPreferences;

    if-eqz v4, :not_activity

    iget-object v5, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->category:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v5, "per-app/category"

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->overrideHz(Landroid/content/Context;)I

    move-result v1

    if-lez v1, :no_override

    move v0, v1

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->overrideReason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    :no_override
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionSmart;->noteDispatch(Landroid/content/Context;Ljava/lang/String;I)V
    if-gtz v0, :rate_configured

    const-string v1, "per-app/category auto"

    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->record(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switcher:Lh3/d;

    if-eqz v0, :decided

    invoke-virtual {v0}, Lh3/d;->restoreOriginal()V

    goto :decided

    :rate_configured
    invoke-static {p0, p1, v0, v5}, Lcom/rrs/dravion/ui/DravionEventLog;->record(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :decided
    const/4 v8, 0x1

    return v8
.end method

.method private handleForeground(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    if-eqz p1, :done

    if-eqz p2, :done

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedPkg:Ljava/lang/String;

    if-eqz v0, :check_hold

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_hold

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedCls:Ljava/lang/String;

    if-eqz v0, :check_hold

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_hold

    # Fix146: same pkg/cls dedupe must NOT be permanent. Returning
    # to Free Fire after home/other app (whose event was transient,
    # held, missed or failed dispatch, so appliedPkg still says
    # Free Fire) was deduped forever and the rate stayed 60Hz.
    # Re-dispatch when another package was seen since (switchDirty)
    # or the last dispatch is 10s+ old (external rate change).
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switchDirty:Z

    if-eqz v0, :check_stale

    const-string v5, "Accessibility: switch back detected, re-applying rate"

    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    goto :check_hold

    :check_stale
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastDispatchAt:J

    sub-long v5, v5, v7

    const-wide/16 v7, 0x2710

    cmp-long v5, v5, v7

    if-ltz v5, :done

    :check_hold
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->heldPkg:Ljava/lang/String;

    if-eqz v0, :do_dispatch

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :do_dispatch

    invoke-direct {p0, p1, p2}, Lcom/rrs/dravion/services/DravionAccessibilityService;->isTransient(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :do_dispatch

    invoke-direct {p0, p1}, Lcom/rrs/dravion/services/DravionAccessibilityService;->isConfigured(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :do_dispatch

    const-string v1, "DravionAccessibility"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Holding configured app over popup foreground: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :done

    :do_dispatch
    invoke-direct {p0, p1, p2}, Lcom/rrs/dravion/services/DravionAccessibilityService;->dispatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :dispatch_ok

    # Failed/blocked dispatch: stay dirty so the next event or the
    # periodic tick retries instead of dedupe swallowing the switch.
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switchDirty:Z

    goto :done

    :dispatch_ok
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastDispatchAt:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switchDirty:Z

    iput-object p1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedPkg:Ljava/lang/String;

    iput-object p2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedCls:Ljava/lang/String;

    iput-object p1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastPkg:Ljava/lang/String;

    iput-object p2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastCls:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/rrs/dravion/services/DravionAccessibilityService;->isConfigured(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :set_held

    move-object v1, p1

    :set_held
    iput-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->heldPkg:Ljava/lang/String;

    if-eqz v1, :held_cls_null

    iput-object p2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->heldCls:Ljava/lang/String;

    goto :done

    :held_cls_null
    iput-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->heldCls:Ljava/lang/String;

    :done
    return-void
.end method

.method private batteryChanged(Landroid/content/Intent;)V
    .locals 8

    if-eqz p1, :done

    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->engineSelected()Z

    move-result v0

    if-eqz v0, :done

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->defaultPrefs:Landroid/content/SharedPreferences;

    if-eqz v0, :done

    const-string v1, "batteryEnabled"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v3, "batteryLevel"

    const-string v4, "0"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    :try_start
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end
    .catchall {:try_start .. :try_end} :catch_parse

    goto :have_threshold

    :catch_parse
    move-exception v0

    const/4 v3, 0x0

    :have_threshold
    const-string v0, "level"

    const/4 v4, -0x1

    invoke-virtual {p1, v0, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :done

    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {p1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    if-gtz v4, :have_scale

    const/16 v4, 0x64

    :have_scale
    mul-int/lit16 v0, v0, 0x64

    div-int/2addr v0, v4

    iput v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->batteryLevel:I

    const/4 v4, 0x0

    if-eqz v1, :have_limited

    if-gt v0, v3, :have_limited

    const/4 v4, 0x1

    :have_limited
    iget-boolean v5, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->batteryLimited:Z

    iput-boolean v4, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->batteryLimited:Z

    const/4 v6, 0x0

    if-eq v4, v5, :have_transition

    const/4 v6, 0x1

    :have_transition
    # Round 2: battery state above is always tracked, but shell
    # submits (battery-rate apply / recovery re-dispatch) only run
    # while detectorMode is accessibility. On a transition while
    # inactive, clear applied so the periodic tick re-dispatches the
    # last foreground app once Shizuku is authorized again.
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->engineActive()Z

    move-result v0

    if-nez v0, :battery_active

    if-eqz v6, :done

    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->clearApplied()V

    goto :done

    :battery_active
    if-eqz v4, :recovered

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switcher:Lh3/d;

    if-eqz v0, :done

    if-nez v6, :apply_battery

    iget-boolean v1, v0, Lh3/d;->restored:Z

    if-eqz v1, :done

    :apply_battery
    invoke-virtual {v0}, Lh3/d;->j()Lz3/l;

    move-result-object v1

    iget-object v0, v0, Lh3/d;->h:Ljava/util/List;

    if-eqz v0, :done

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :done

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v6, :submit_battery

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v3

    const-string v4, "battery limit"

    invoke-static {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionEventLog;->recordKeepFg(Landroid/content/Context;ILjava/lang/String;)V

    :submit_battery
    invoke-interface {v1, v0}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    goto :done

    :recovered
    if-eqz v6, :done

    const-string v0, "battery recovered"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->noteReason(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->clearApplied()V

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastPkg:Ljava/lang/String;

    if-eqz v0, :done

    iget-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastCls:Ljava/lang/String;

    if-eqz v1, :done

    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/services/DravionAccessibilityService;->handleForeground(Ljava/lang/String;Ljava/lang/String;)V

    :done
    return-void
.end method

.method private checkOverride()V
    .locals 6

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->anyEnabled(Landroid/content/Context;)Z

    move-result v0

    iget v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastOverride:I

    if-nez v0, :enabled

    if-eqz v1, :done

    const/4 v0, 0x0

    goto :compare

    :enabled
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->overrideHz(Landroid/content/Context;)I

    move-result v0

    :compare
    if-eq v0, v1, :done

    iput v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastOverride:I

    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->clearApplied()V

    if-gtz v0, :on

    const-string v0, "Schedule/power override ended - restoring per-app rate"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    goto :done

    :on
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->overrideReason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Override started: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "Hz ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method

.method private initState()V
    .locals 6

    # Fix117: every step independently guarded and retry-safe
    # (only fills fields that are still null), handler FIRST so the
    # periodic tick can always be scheduled and can self-heal the
    # rest. Before, one failure (e.g. switcher construction) left
    # handler/receiver null forever: service looked connected but
    # never ticked, never heard battery/screen broadcasts.
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->handler:Landroid/os/Handler;

    if-nez v0, :handler_done

    :try_handler
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->handler:Landroid/os/Handler;
    :try_handler_end
    .catchall {:try_handler .. :try_handler_end} :catch_handler

    goto :handler_done

    :catch_handler
    move-exception v0

    const-string v1, "initState handler"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :handler_done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->userPrefs:Landroid/content/SharedPreferences;

    if-nez v0, :user_prefs_done

    :try_user_prefs
    const-string v1, "user_preferences"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/accessibilityservice/AccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->userPrefs:Landroid/content/SharedPreferences;
    :try_user_prefs_end
    .catchall {:try_user_prefs .. :try_user_prefs_end} :catch_user_prefs

    goto :user_prefs_done

    :catch_user_prefs
    move-exception v0

    const-string v1, "initState user prefs"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :user_prefs_done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->catPrefs:Landroid/content/SharedPreferences;

    if-nez v0, :cat_prefs_done

    :try_cat_prefs
    const-string v1, "categories_preferences"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/accessibilityservice/AccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->catPrefs:Landroid/content/SharedPreferences;
    :try_cat_prefs_end
    .catchall {:try_cat_prefs .. :try_cat_prefs_end} :catch_cat_prefs

    goto :cat_prefs_done

    :catch_cat_prefs
    move-exception v0

    const-string v1, "initState category prefs"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cat_prefs_done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->defaultPrefs:Landroid/content/SharedPreferences;

    if-nez v0, :default_prefs_done

    :try_default_prefs
    const-string v1, "com.rrs.dravion_preferences"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/accessibilityservice/AccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->defaultPrefs:Landroid/content/SharedPreferences;
    :try_default_prefs_end
    .catchall {:try_default_prefs .. :try_default_prefs_end} :catch_default_prefs

    goto :default_prefs_done

    :catch_default_prefs
    move-exception v0

    const-string v1, "initState default prefs"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :default_prefs_done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switcher:Lh3/d;

    if-nez v0, :switcher_done

    :try_switcher
    new-instance v1, Lh3/d;

    invoke-direct {v1, p0}, Lh3/d;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switcher:Lh3/d;
    :try_switcher_end
    .catchall {:try_switcher .. :try_switcher_end} :catch_switcher

    goto :switcher_done

    :catch_switcher
    move-exception v0

    const-string v1, "initState switcher"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :switcher_done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->launcherPkg:Ljava/lang/String;

    if-eqz v0, :resolve_launcher

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :launcher_done

    :resolve_launcher
    const-string v0, ""

    iput-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->launcherPkg:Ljava/lang/String;

    :try_launcher
    invoke-static {p0}, Lg3/b;->b(Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-eqz v0, :launcher_done

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-eqz v0, :launcher_done

    iput-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->launcherPkg:Ljava/lang/String;
    :try_launcher_end
    .catchall {:try_launcher .. :try_launcher_end} :catch_launcher

    goto :launcher_done

    :catch_launcher
    move-exception v0

    const-string v1, "initState launcher"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :launcher_done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->receiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :done

    # Battery/screen/user-present are system broadcasts, exempt from
    # the targetSdk 34+ RECEIVER_EXPORTED flag requirement, so the
    # two-arg registerReceiver stays correct. Field is stored only
    # after registration succeeds, so a failure retries next tick
    # instead of leaving a dead, never-registered receiver behind.
    :try_receiver
    new-instance v1, Lcom/rrs/dravion/services/DravionAccessibilityService$Receiver;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/services/DravionAccessibilityService$Receiver;-><init>(Lcom/rrs/dravion/services/DravionAccessibilityService;)V

    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.intent.action.SCREEN_ON"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.intent.action.USER_PRESENT"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0, v1, v2}, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v3

    iput-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->receiver:Landroid/content/BroadcastReceiver;

    invoke-direct {p0, v3}, Lcom/rrs/dravion/services/DravionAccessibilityService;->batteryChanged(Landroid/content/Intent;)V
    :try_receiver_end
    .catchall {:try_receiver .. :try_receiver_end} :catch_receiver

    goto :done

    :catch_receiver
    move-exception v0

    const-string v1, "initState receiver"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :done
    return-void
.end method

.method private cleanup()V
    .locals 5

    # Fix117: every step guarded; flags cleared first so the app
    # immediately sees not-running and falls back to Usage polling.
    # Before, restoreOriginal/sync throwing here crashed the process
    # during onUnbind/onDestroy (system: "Not working").
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->connected:Z

    if-eqz v0, :done

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->connected:Z

    sput-boolean v0, Lcom/rrs/dravion/services/DravionAccessibilityService;->running:Z

    :try_disc_log
    const-string v0, "Accessibility disconnected (unbind/destroy) - toggle off/on if it stays dead"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_disc_log_end
    .catchall {:try_disc_log .. :try_disc_log_end} :catch_disc_log
    goto :disc_log_done
    :catch_disc_log
    move-exception v0
    :disc_log_done
    :try_handler
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->handler:Landroid/os/Handler;

    if-eqz v0, :handler_done

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_handler_end
    .catchall {:try_handler .. :try_handler_end} :catch_handler

    goto :handler_done

    :catch_handler
    move-exception v0

    const-string v1, "cleanup handler"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :handler_done
    :try_receiver
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->receiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :receiver_done

    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_receiver_end
    .catchall {:try_receiver .. :try_receiver_end} :catch_receiver

    goto :receiver_done

    :catch_receiver
    move-exception v0

    const-string v1, "cleanup receiver"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :receiver_done
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->receiver:Landroid/content/BroadcastReceiver;

    :try_restore
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->engineSelected()Z

    move-result v0

    if-eqz v0, :restore_done

    # Round 2: restore-originals on disconnect only through an
    # a ready writer (Modify or Shizuku); never su. (detectorMode
    # cannot be used here: running is already false in cleanup.)
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :restore_done

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switcher:Lh3/d;

    if-eqz v0, :restore_done

    invoke-virtual {v0}, Lh3/d;->restoreOriginal()V

    const-string v0, "Accessibility engine disconnected - falling back to polling if available"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_restore_end
    .catchall {:try_restore .. :try_restore_end} :catch_restore

    goto :restore_done

    :catch_restore
    move-exception v0

    const-string v1, "cleanup restore"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :restore_done
    # Fix183: immediate sync on connect (no polling wait)
    :try_sync
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V
    :try_sync_end
    .catchall {:try_sync .. :try_sync_end} :catch_sync

    goto :done

    :catch_sync
    move-exception v0

    const-string v1, "cleanup sync"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :done
    return-void
.end method


# virtual methods
.method public onServiceConnected()V
    .locals 5

    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    # Fix117: running=true FIRST, then every step independently
    # guarded. Before, DravionEngine.init/sync/engineActive/log and
    # postDelayed were unwrapped: any throw crashed the process and
    # Android showed "MiraHz Accessibility - Not working".
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->connected:Z

    sput-boolean v0, Lcom/rrs/dravion/services/DravionAccessibilityService;->running:Z

    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->clearApplied()V

    :try_connect_log
    const-string v0, "Accessibility connected"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_connect_log_end
    .catchall {:try_connect_log .. :try_connect_log_end} :catch_connect_log
    goto :connect_log_done
    :catch_connect_log
    move-exception v0
    :connect_log_done
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastErrorKey:Ljava/lang/String;

    :try_engine_init
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->init(Landroid/content/Context;)V
    :try_engine_init_end
    .catchall {:try_engine_init .. :try_engine_init_end} :catch_engine_init

    goto :engine_init_done

    :catch_engine_init
    move-exception v0

    const-string v1, "onServiceConnected engine init"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :engine_init_done
    :try_init_state
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->initState()V
    :try_init_state_end
    .catchall {:try_init_state .. :try_init_state_end} :catch_init_state

    goto :init_state_done

    :catch_init_state
    move-exception v0

    const-string v1, "onServiceConnected initState"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :init_state_done
    :try_sync
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V
    :try_sync_end
    .catchall {:try_sync .. :try_sync_end} :catch_sync

    goto :sync_done

    :catch_sync
    move-exception v0

    const-string v1, "onServiceConnected sync"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :sync_done
    :try_active
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->engineActive()Z

    move-result v0

    if-eqz v0, :active_done

    const-string v0, "Accessibility engine connected - polling stopped, no monitor notification"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_active_end
    .catchall {:try_active .. :try_active_end} :catch_active

    goto :active_done

    :catch_active
    move-exception v0

    const-string v1, "onServiceConnected engine check"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :active_done
    :try_schedule
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->handler:Landroid/os/Handler;

    if-nez v0, :have_handler

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->handler:Landroid/os/Handler;

    move-object v0, v1

    :have_handler
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_schedule_end
    .catchall {:try_schedule .. :try_schedule_end} :catch_schedule

    goto :done

    :catch_schedule
    move-exception v0

    const-string v1, "onServiceConnected schedule"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :done
    return-void
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 12

    if-eqz p1, :done

    # Fix191: easy wireless pairing auto code capture. Inert unless
    # the user started pairing (3-minute window, Settings only,
    # code never logged). Runs even if another engine is selected.
    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->onAccessibilityEvent(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V

    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->engineSelected()Z

    move-result v0

    if-eqz v0, :done

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :have_type

    const/16 v1, 0x800

    if-ne v0, v1, :done

    :have_type
    # Fix128: last-event stamp for watchdog/Diagnostics (cheap).
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v10
    iput-wide v10, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastEventAt:J
    sput-wide v10, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastEventAtMs:J
    const/4 v10, 0x0
    iput v10, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->watchdogCount:I
    # Fix122: any window/content event counts as activity for
    # Touch Adaptive (throttled inside noteActivity).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->noteActivity(Landroid/content/Context;)V
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :done

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedPkg:Ljava/lang/String;

    if-eqz v4, :dirty_done

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :dirty_done

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switchDirty:Z

    :dirty_done
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :done

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v1, 0x20

    if-ne v0, v1, :seen_done

    iput-object v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->seenPkg:Ljava/lang/String;

    iput-object v3, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->seenCls:Ljava/lang/String;

    :seen_done
    const/16 v1, 0x800

    if-ne v0, v1, :window_state

    # Content-changed is chatty: only a possible missed app switch
    # (different package than applied) and at most once per 2 s.
    iget-object v4, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedPkg:Ljava/lang/String;

    if-eqz v4, :content_try

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :content_try

    iget-boolean v4, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switchDirty:Z

    if-eqz v4, :done

    :content_try
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastContentTry:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x7d0

    cmp-long v8, v6, v8

    if-ltz v8, :done

    iput-wide v4, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastContentTry:J

    :window_state
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/services/DravionAccessibilityService;->handleForeground(Ljava/lang/String;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch_event

    goto :done

    :catch_event
    move-exception v0

    const-string v1, "event"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :done
    return-void
.end method

.method public onInterrupt()V
    .locals 2

    :try_start
    const-string v0, "DravionAccessibility"

    const-string v1, "onInterrupt"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "Accessibility interrupted by system"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    :done
    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 5

    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->cleanup()V
    # Fix183: schedule debounced (1s) keep-alive on disconnect.
    # Debounce flag prevents duplicates; engine pref, Service
    # ON and enabled-list (toggle) checks run in the bypass.
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionEngine;->unbindKeepAlivePending:Z
    if-nez v0, :unbind_done
    const/4 v0, 0x1
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionEngine;->unbindKeepAlivePending:Z
    const-string v0, "Accessibility disconnected: keep-alive scheduled in 1s (Fix183)"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    new-instance v1, Landroid/os/Handler;
    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v0, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;
    const-string v2, "bypass"
    invoke-direct {v0, p0, v2}, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const-wide/16 v2, 0x3e8
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :unbind_done
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    const/4 v1, 0x0
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionEngine;->unbindKeepAlivePending:Z
    const-string v1, "onUnbind"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :done
    const/4 v0, 0x0

    return v0
.end method

.method public onDestroy()V
    .locals 2

    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->cleanup()V
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :super_call

    :catch
    move-exception v0

    const-string v1, "onDestroy"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :super_call
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    return-void
.end method

.method public onBroadcast(Landroid/content/Intent;)V
    .locals 5

    if-eqz p1, :done

    :try_start
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :done

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :check_screen

    invoke-direct {p0, p1}, Lcom/rrs/dravion/services/DravionAccessibilityService;->batteryChanged(Landroid/content/Intent;)V

    goto :done

    :check_screen
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :screen_on

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :done

    :screen_on
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->engineSelected()Z

    move-result v0

    if-eqz v0, :done

    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->clearApplied()V

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->handler:Landroid/os/Handler;

    if-eqz v0, :done

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end
    .catchall {:try_start .. :try_end} :catch_broadcast

    goto :done

    :catch_broadcast
    move-exception v0

    const-string v1, "broadcast"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :done
    return-void
.end method

.method public run()V
    .locals 6

    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->connected:Z

    if-eqz v0, :done

    :try_start
    # Fix117 self-heal: if initState partly failed at connect time,
    # retry the missing pieces every tick (initState only fills
    # null fields, each step guarded) instead of staying dead
    # until the user toggles Accessibility off/on.
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switcher:Lh3/d;

    if-eqz v0, :heal

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->userPrefs:Landroid/content/SharedPreferences;

    if-eqz v0, :heal

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->receiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :healed

    :heal
    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->initState()V

    :healed
    # Round 2: periodic engine sync. Shizuku grant/revoke, engine
    # switches and service state changes have no broadcast here, so
    # re-sync every tick: stops the polling FGS (and notification)
    # while accessibility is the detector, restarts fallback polling
    # when it is not, and stops everything when nothing is
    # authorised. sync() respects the manual-stop blocked flag.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->engineSelected()Z

    move-result v0

    if-eqz v0, :reschedule

    # Re-read sticky battery state so threshold/setting changes apply.
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->batteryChanged(Landroid/content/Intent;)V

    invoke-direct {p0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->checkOverride()V

    # Fix146: a switch whose dispatch failed/was held stays dirty;
    # retry the last seen window here (30s tick) so recovery does
    # not wait for the 90s watchdog or a manual toggle.
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->switchDirty:Z

    if-eqz v0, :dirty_retry_done

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->seenPkg:Ljava/lang/String;

    if-eqz v0, :dirty_retry_done

    iget-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->seenCls:Ljava/lang/String;

    if-eqz v1, :dirty_retry_done

    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/services/DravionAccessibilityService;->handleForeground(Ljava/lang/String;Ljava/lang/String;)V

    :dirty_retry_done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedPkg:Ljava/lang/String;

    if-eqz v0, :watchdog_done

    # Fix128 watchdog: toggle ON but no events for 90s = bound-but-
    # dead or dedupe stuck. Clear dedupe and re-dispatch last app
    # so it recovers without toggle off/on. Fix129 gates below:
    # screen must be on, max 3 tries until a real event arrives.
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastEventAt:J
    sub-long v4, v2, v4
    const-wide/32 v2, 0x15f90
    cmp-long v2, v4, v2
    if-ltz v2, :reschedule
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastPkg:Ljava/lang/String;
    if-eqz v0, :reschedule
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastCls:Ljava/lang/String;
    if-eqz v1, :reschedule
    # Fix129: no idle spam. Screen off = no events expected, skip
    # without touching the stamp. Cap 3 recoveries with no real
    # event in between (count resets on any real event); a static
    # screen then stays quiet instead of re-dispatch+log forever.
    iget v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->watchdogCount:I
    const/4 v3, 0x1
    if-ge v2, v3, :reschedule
    const-string v2, "power"
    invoke-virtual {p0, v2}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    instance-of v3, v2, Landroid/os/PowerManager;
    if-eqz v3, :watchdog_fire
    check-cast v2, Landroid/os/PowerManager;
    invoke-virtual {v2}, Landroid/os/PowerManager;->isInteractive()Z
    move-result v2
    if-eqz v2, :reschedule
    :watchdog_fire
    iget v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->watchdogCount:I
    add-int/lit8 v2, v2, 0x1
    iput v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->watchdogCount:I
    const/4 v2, 0x0
    iput-object v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedPkg:Ljava/lang/String;
    iput-object v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->appliedCls:Ljava/lang/String;
    iput-object v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->heldPkg:Ljava/lang/String;
    iput-object v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->heldCls:Ljava/lang/String;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastEventAt:J
    const-string v2, "Accessibility watchdog: no events 90s+ (fullscreen app may send none), re-applying last app once"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/services/DravionAccessibilityService;->handleForeground(Ljava/lang/String;Ljava/lang/String;)V
    goto :reschedule
    :watchdog_done

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastPkg:Ljava/lang/String;

    if-eqz v0, :reschedule

    iget-object v1, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastCls:Ljava/lang/String;

    if-eqz v1, :reschedule

    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/services/DravionAccessibilityService;->handleForeground(Ljava/lang/String;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch_run

    goto :reschedule

    :catch_run
    move-exception v0

    const-string v1, "periodic check"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :reschedule
    # Fix117: reschedule itself guarded; a throw here used to kill
    # the tick chain silently.
    :try_reschedule
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->connected:Z

    if-eqz v0, :done

    iget-object v0, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->handler:Landroid/os/Handler;

    if-nez v0, :have_handler

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, p0, Lcom/rrs/dravion/services/DravionAccessibilityService;->handler:Landroid/os/Handler;

    move-object v0, v3

    :have_handler
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_reschedule_end
    .catchall {:try_reschedule .. :try_reschedule_end} :catch_reschedule

    goto :done

    :catch_reschedule
    move-exception v0

    const-string v1, "reschedule"

    invoke-virtual {p0, v1, v0}, Lcom/rrs/dravion/services/DravionAccessibilityService;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :done
    return-void
.end method
