.class public final Lcom/rrs/dravion/ui/DravionEngine;
.super Ljava/lang/Object;
.source "DravionEngine.java"


# static fields
.field private static volatile appContext:Landroid/content/Context;

.field private static volatile pendingKey:Ljava/lang/String;

.field private static volatile lastSyncedMode:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2

    if-eqz p0, :cond_end

    sget-object v0, Lcom/rrs/dravion/ui/DravionEngine;->appContext:Landroid/content/Context;

    if-nez v0, :cond_end

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_store_original

    move-object p0, v0

    :cond_store_original
    sput-object p0, Lcom/rrs/dravion/ui/DravionEngine;->appContext:Landroid/content/Context;

    :cond_end
    return-void
.end method

.method private static resolve(Landroid/content/Context;)Landroid/content/Context;
    .locals 1

    if-eqz p0, :cond_use_static

    return-object p0

    :cond_use_static
    sget-object v0, Lcom/rrs/dravion/ui/DravionEngine;->appContext:Landroid/content/Context;

    return-object v0
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/rrs/dravion/ui/DravionEngine;->appContext:Landroid/content/Context;

    return-object v0
.end method

.method public static isShizukuAuthorized()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.rrs.dravion.shizuku.ShizukuAccess"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "hasPermission"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :end

    :catch_0
    move-exception v1

    :end
    return v0
.end method

.method public static canUseShizuku()Z
    .locals 1

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z

    move-result v0

    return v0
.end method

.method public static isUsageGranted(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->resolve(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_deny

    const/4 v0, 0x0

    return v0

    :cond_deny
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->isGranted(Landroid/content/Context;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v1

    const/4 v0, 0x0

    return v0
.end method

.method public static preference(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    # Fix100: only Usage Access and Accessibility are selectable
    # detection engines. A saved legacy "shizuku" value migrates to
    # "usage" (same UsageStats detection; Shizuku permission still
    # writes the refresh rate in both modes).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->resolve(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p0
    if-nez p0, :read_pref
    const-string v0, "usage"
    return-object v0
    :read_pref
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_active_engine"
    const-string v2, "usage"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionEngine;->canonical(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    if-eqz v2, :migrate
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done
    :migrate
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_active_engine"
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v3
    :catch
    move-exception v0
    const-string v0, "usage"
    return-object v0
.end method

.method public static label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->resolve(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_no_context

    const-string v0, "usage"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_access

    const-string v0, "dr_engine_usage_label"

    const-string v1, "Usage Access"

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_access
    const-string v0, "accessibility"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_usage_label

    const-string v0, "dr_engine_accessibility_label"

    const-string v1, "Accessibility"

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_usage_label
    # Legacy "shizuku"/unknown values display as Usage Access.
    const-string v0, "dr_engine_usage_label"

    const-string v1, "Usage Access"

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_no_context
    const-string v0, "Usage Access"

    return-object v0
.end method

.method public static effectiveEngine(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    # Fix115: show the engine ACTUALLY in use (detectorMode), not the
    # saved preference. Accessibility off/killed -> Usage Access
    # fallback label; neither available -> clear none label.
    # Fix116: Accessibility enabled but not running -> say so and
    # ask for an off/on toggle, keeping the actual fallback visible.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityStuck(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :not_stuck
    const-string v1, "usage"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :stuck_only
    const-string v1, "dr_engine_stuck_usage_label"
    const-string v2, "Usage Access \u2014 Accessibility not running, toggle it off/on"
    goto :stuck_label
    :stuck_only
    const-string v1, "dr_engine_stuck_label"
    const-string v2, "Accessibility not running \u2014 toggle it off/on"
    :stuck_label
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :not_stuck
    const-string v1, "none"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :actual_label
    const-string v1, "dr_engine_none_label"
    const-string v2, "None \u2014 needs permission"
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :actual_label
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEngine;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static next(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    # Fix100: two detection engines only.
    const-string v0, "usage"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :to_usage

    const-string v0, "accessibility"

    return-object v0

    :to_usage
    const-string v0, "usage"

    return-object v0
.end method

.method public static nextForSwitch(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    # Cycle usage -> accessibility, skipping engines that
    # are not ready yet. If the other engine is not ready, return it
    # for its permission flow. Shizuku permission is the rate writer
    # for both engines, not a selectable engine.
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEngine;->next(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEngine;->isReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :try_following

    return-object v0

    :try_following
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionEngine;->next(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :return_next

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEngine;->isReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :return_next

    return-object v1

    :return_next
    return-object v0
.end method

.method public static openAccessibilitySettings(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :done

    :try_start
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "Could not open Accessibility settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method

.method private static canonical(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_default

    const-string v0, "accessibility"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_default

    const-string v0, "accessibility"

    return-object v0

    :cond_default
    # "usage", legacy "shizuku" and unknown values all migrate to usage.
    const-string v1, "usage"

    return-object v1
.end method

.method public static setPreference(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->resolve(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_save

    return-void

    :cond_save
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEngine;->canonical(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dr_active_engine"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :cond_unblock

    :catch_0
    move-exception v0

    :cond_unblock
    const/4 v0, 0x0

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->blocked:Z

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    return-void
.end method

.method public static isReady(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    # Both detection engines need Shizuku permission to write rates.
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z

    move-result v1

    if-nez v1, :cond_writer_ready

    const/4 v0, 0x0

    return v0

    :cond_writer_ready
    const-string v0, "accessibility"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_usage

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v0

    return v0

    :cond_usage
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public static isActiveReady(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEngine;->isReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    return v1
.end method

.method public static isAccessibilityRunning()Z
    .locals 1

    sget-boolean v0, Lcom/rrs/dravion/services/DravionAccessibilityService;->running:Z

    return v0
.end method

.method public static isAccessibilityStuck(Landroid/content/Context;)Z
    .locals 2

    # Fix116: enabled in Settings but service process not running
    # (killed / not bound). User must toggle it off and on.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :not_stuck

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityRunning()Z

    move-result v0

    if-nez v0, :not_stuck

    const/4 v0, 0x1

    return v0

    :not_stuck
    const/4 v0, 0x0

    return v0
.end method

.method public static isAccessibilityEnabled(Landroid/content/Context;)Z
    .locals 6

    const/4 v0, 0x0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->resolve(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :done

    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "accessibility_enabled"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :done

    const-string v2, "enabled_accessibility_services"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :done

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.rrs.dravion"

    const-string v4, "com.rrs.dravion.services.DravionAccessibilityService"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :enabled

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :done

    :enabled
    const/4 v0, 0x1
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v1

    const/4 v0, 0x0

    :done
    return v0
.end method

.method public static detectorMode(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->resolve(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "none"

    if-nez p0, :cond_key

    return-object v0

    :cond_key
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "accessibility"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :polling_mode

    # Accessibility selected: active only while the service is
    # actually running and Shizuku can write rates. Otherwise fall
    # back to UsageStats polling (disabled/killed/reboot case).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :accessibility_fallback

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityRunning()Z

    move-result v2

    if-eqz v2, :accessibility_fallback

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z

    move-result v2

    if-eqz v2, :accessibility_fallback

    const-string v0, "accessibility"

    return-object v0

    :accessibility_fallback
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :return_none

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z

    move-result v2

    if-eqz v2, :return_none

    const-string v0, "usage"

    return-object v0

    :polling_mode
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :return_none

    # Fix65 bug hunt: monitor must not run (and fall back to su) when
    # the selected engine is not authorised, e.g. Shizuku not granted.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isActiveReady(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :return_none

    const-string v0, "usage"

    :return_none
    return-object v0
.end method

.method public static sync(Landroid/content/Context;)V
    .locals 3

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->resolve(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :end

    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->sync(Landroid/content/Context;)V

    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->blocked:Z

    if-nez v0, :end

    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    # Fix115: resume recheck calls sync every time; only start/stop
    # polling+notification when the actual mode changed (no flicker).
    sget-object v1, Lcom/rrs/dravion/ui/DravionEngine;->lastSyncedMode:Ljava/lang/String;
    if-eqz v1, :mode_changed
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :end
    :mode_changed
    sput-object v0, Lcom/rrs/dravion/ui/DravionEngine;->lastSyncedMode:Ljava/lang/String;

    const-string v1, "usage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_start

    # "none" or "accessibility": polling foreground service (and its
    # monitor notification) must not run.
    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->stop(Landroid/content/Context;)V

    goto :end

    :cond_start
    invoke-static {p0, v0}, Lcom/rrs/dravion/usage/UsageAccess;->startForMode(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :end

    :catch_0
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "Engine sync failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :end
    return-void
.end method

.method public static requestSwitch(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 2

    if-nez p0, :cond_check

    const/4 v0, 0x0

    return v0

    :cond_check
    :try_start_0
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEngine;->isReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_pending

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEngine;->setPreference(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    sput-object v0, Lcom/rrs/dravion/ui/DravionEngine;->pendingKey:Ljava/lang/String;

    const/4 v0, 0x1

    return v0

    :cond_pending
    sput-object p1, Lcom/rrs/dravion/ui/DravionEngine;->pendingKey:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEngine;->openPermission(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method public static applyPending(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/rrs/dravion/ui/DravionEngine;->pendingKey:Ljava/lang/String;

    if-nez v1, :cond_check

    return v0

    :cond_check
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEngine;->isReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_end

    const/4 v2, 0x0

    sput-object v2, Lcom/rrs/dravion/ui/DravionEngine;->pendingKey:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEngine;->setPreference(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :end

    :catch_0
    move-exception v1

    :cond_end
    :end
    return v0
.end method

.method public static openPermission(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 5

    if-eqz p0, :end

    const-string v0, "usage"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_not_usage

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_shizuku

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->openSettings(Landroid/content/Context;)V

    return-void

    :cond_not_usage
    const-string v0, "accessibility"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_shizuku

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_shizuku

    :try_start_access
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const-string v1, "dr_engine_need_accessibility"

    const-string v2, "Engine not switched: turn on MiraHz Accessibility in Accessibility settings first, then return here. Shizuku must also be authorized."

    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_access
    .catchall {:try_start_access .. :try_end_access} :catch_access

    return-void

    :catch_access
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "Could not open Accessibility settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
    const-string v0, "legacy_removed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_shizuku

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :end

    :catch_1
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "Could not open system settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :end

    :cond_shizuku
    :try_start_2
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->isBinderReady()Z

    move-result v0

    if-nez v0, :cond_binder

    const-string v1, "dr_engine_need_shizuku_start"

    const-string v2, "Start Shizuku first, then grant access to MiraHz."

    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :end

    :cond_binder
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->hasPermission()Z

    move-result v0

    if-eqz v0, :cond_request

    # Shizuku writer is authorized; Usage Access detection is still needed for usage mode.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_shizuku_ready

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->openSettings(Landroid/content/Context;)V

    const-string v1, "dr_engine_need_usage"

    const-string v2, "Engine not switched: grant Usage Access in Permissions/settings first. Shizuku permission still writes rates."

    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :end

    :cond_shizuku_ready
    const-string v1, "dr_engine_shizuku_ready"

    const-string v2, "Shizuku access is already granted."

    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :end

    :cond_request
    sget v0, Lcom/rrs/dravion/shizuku/ShizukuAccess;->REQUEST_CODE:I

    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->requestPermission(I)V

    const-string v1, "dr_engine_request_shizuku"

    const-string v2, "Approve MiraHz in Shizuku, then return here."

    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    goto :end

    :catch_2
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "Could not request Shizuku permission"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :end
    return-void
.end method
