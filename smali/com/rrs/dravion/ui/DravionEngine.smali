.class public final Lcom/rrs/dravion/ui/DravionEngine;
.super Ljava/lang/Object;
.source "DravionEngine.java"


# static fields
.field private static volatile appContext:Landroid/content/Context;

.field private static lastKeepAlive:J

.field static keepAliveRetryPending:Z

.field static keepAliveRetryAttempts:I

.field private static keepAliveFromRetry:Z

.field private static keepAliveBypassPending:Z

.field private static keepAliveBypassCount:I

.field private static keepAliveBypassWindow:J

.field public static unbindKeepAlivePending:Z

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
    # Fix178: self-check fallback label (dead-but-running case).
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSelfCheck;->isFallback()Z
    move-result v3
    if-eqz v3, :not_fallback
    const-string v1, "usage"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :fallback_only
    const-string v0, "Usage Access \u2014 Accessibility not working"
    return-object v0
    :fallback_only
    const-string v0, "Accessibility not working \u2014 needs permission"
    return-object v0
    :not_fallback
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
    # for its permission flow. Shizuku or Wireless debugging writes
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

    # Fix191: writer = Modify OR Shizuku OR paired Wireless (writerReady).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->resolve(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z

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
    # Fix122: Service OFF master switch - no detector at all.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :service_on
    return-object v0
    :service_on
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "accessibility"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :polling_mode

    # Accessibility selected: active only while the service is
    # actually running and a writer can write rates. Otherwise fall
    # back to UsageStats polling (disabled/killed/reboot case).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :accessibility_fallback

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityRunning()Z

    move-result v2

    if-eqz v2, :accessibility_fallback

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :accessibility_fallback

    # Fix178: bound-but-dead Accessibility (running, no events) proved
    # by the self-check -> temporary Usage fallback, preference kept.
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSelfCheck;->isFallback()Z

    move-result v2

    if-nez v2, :accessibility_fallback

    const-string v0, "accessibility"

    return-object v0

    :accessibility_fallback
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :return_none

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z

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


.method public static keepAliveAccessibility(Landroid/content/Context;)V
    .locals 9
    # Fix128 keep-alive (original MiraHz code; idea studied from
    # Shizuku-Next manifest/config only): engine=Accessibility,
    # service ON, Shizuku authorized, but service not running
    # (ColorOS killed/unbound it while toggle stayed ON, or removed
    # it from the enabled list). Rebind via authorized Shizuku
    # shell: remove own component, wait, add it back, enabled=1.
    # Throttled to once per 45s. Runs on app open/resume/
    # settings sync only (not boot, not usage tick - Fix120
    # tradeoff stands). Shizuku-only capture, never su.
    # Fix134: unauthorized retries capped at 5 per stuck episode
    # (Fix133 looped every 3s forever: retry cleared pending,
    # sync re-entered here, scheduled again, logged again).
    # v7 = this sync came from the retry runnable itself; such a
    # sync can never re-arm the cap. Only an external sync (app
    # open/resume/manual) after the cap resets the counter.
    sget-boolean v7, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveFromRetry:Z
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveFromRetry:Z
    # Fix183: v8 = throttle-bypass request (disconnect/package),
    # consumed here so it can never leak into a later sync.
    sget-boolean v8, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypassPending:Z
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypassPending:Z
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :pref_ok
    # Engine changed away: stuck episode over, reset cap.
    const/4 v0, 0x0
    sput v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryAttempts:I
    goto :done
    :pref_ok
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :service_ok
    # Service OFF: stuck episode over, reset cap.
    const/4 v0, 0x0
    sput v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryAttempts:I
    goto :done
    :service_ok
    # Fix187: Usage+Modify fallback chal raha hai aur Shizuku nahi
    # hai -> keep-alive retry/toast bilkul nahi.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :keepalive_go
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :keepalive_go
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z
    move-result v0
    if-nez v0, :keepalive_go
    const/4 v0, 0x0
    sput v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryAttempts:I
    goto :done
    :keepalive_go
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityRunning()Z
    move-result v0
    if-eqz v0, :not_running
    # Fix178: running but self-check proved it dead -> rebind anyway.
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSelfCheck;->isFallback()Z
    move-result v0
    if-nez v0, :not_running
    # Running/rebound: stuck cleared, reset cap.
    const/4 v0, 0x0
    sput v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryAttempts:I
    goto :done
    :not_running
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z
    move-result v0
    if-nez v0, :authorized
    # Shizuku binder not ready / unauthorized / stopped: bounded
    # delayed re-sync (3s), max 5 attempts per stuck episode,
    # waiting logged once (first attempt) per episode.
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryPending:Z
    if-nez v0, :done
    sget v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryAttempts:I
    const/4 v1, 0x5
    if-lt v0, v1, :schedule_retry
    # Cap reached. Retry-driven sync stops here for good (no
    # re-arm, no loop); external sync re-arms a fresh episode.
    if-eqz v7, :rearm
    const-string v6, "Accessibility keep-alive: Shizuku still not authorized after 5 retries, stopping until next app open/resume"
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    goto :done
    :rearm
    const/4 v0, 0x0
    sput v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryAttempts:I
    :schedule_retry
    # v0 = attempts so far (0..4); count this attempt first so
    # sync re-entry can never schedule past the cap.
    add-int/lit8 v0, v0, 0x1
    sput v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryAttempts:I
    const/4 v1, 0x1
    if-ne v0, v1, :skip_wait_log
    const-string v6, "Accessibility keep-alive waiting: Shizuku not authorized yet, retrying in 3s"
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :skip_wait_log
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    new-instance v1, Landroid/os/Handler;
    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v0, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;
    # Empty cmd = unauthorized-retry re-sync (null cmd stays the
    # post-rebind re-sync, which must not touch the retry cap).
    const-string v2, ""
    invoke-direct {v0, p0, v2}, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const-wide/16 v2, 0xbb8
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    # Pending set only after the retry is actually queued, so a
    # scheduling failure cannot wedge the flag true forever.
    const/4 v1, 0x1
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryPending:Z
    goto :done
    :authorized
    # Authorized again: stuck episode over, reset cap. The 45s
    # throttle below still bounds rebinds, and the post-rebind
    # 2s re-sync lands here or in :not_running-false, never in
    # the retry scheduler, so it cannot reset into a loop.
    const/4 v0, 0x0
    sput v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveRetryAttempts:I
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    sget-wide v2, Lcom/rrs/dravion/ui/DravionEngine;->lastKeepAlive:J
    # Fix133: lastKeepAlive=0 (fresh process / just rebooted) must
    # not throttle the first attempt; interval 45s (was 2min).
    const-wide/16 v4, 0x0
    cmp-long v4, v2, v4
    if-lez v4, :throttle_ok
    sub-long v2, v0, v2
    const-wide/32 v4, 0xafc8
    cmp-long v4, v2, v4
    if-gez v4, :throttle_ok
    # Fix183: inside 45s throttle. Disconnect/package bypass
    # allowed max 3 per 5min window, then throttle stands.
    if-eqz v8, :done
    sget-wide v2, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypassWindow:J
    const-wide/16 v4, 0x0
    cmp-long v4, v2, v4
    if-lez v4, :bypass_reset_window
    sub-long v2, v0, v2
    const-wide/32 v4, 0x493e0
    cmp-long v4, v2, v4
    if-ltz v4, :bypass_check_count
    :bypass_reset_window
    sput-wide v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypassWindow:J
    const/4 v5, 0x0
    sput v5, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypassCount:I
    :bypass_check_count
    sget v5, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypassCount:I
    const/4 v4, 0x3
    if-ge v5, v4, :done
    add-int/lit8 v5, v5, 0x1
    sput v5, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypassCount:I
    const-string v5, "Accessibility keep-alive: throttle bypass (disconnect/package, capped 3/5min)"
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :throttle_ok
    sput-wide v0, Lcom/rrs/dravion/ui/DravionEngine;->lastKeepAlive:J
    const-string v0, "Accessibility keep-alive: service dead while engine selected, rebinding via Shizuku"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    # Fix129: strip BOTH long and short component forms and any
    # duplicates, preserve every other app, then re-add ours once.
    const-string v2, "OURS=com.rrs.dravion/com.rrs.dravion.services.DravionAccessibilityService; SHORT=com.rrs.dravion/.services.DravionAccessibilityService; CUR=$(settings get secure enabled_accessibility_services); [ \"$CUR\" = null ] && CUR=; NEW=$(printf %s \"$CUR\" | tr ':' '\\n' | grep -vxF -e \"$OURS\" -e \"$SHORT\" | awk 'length($0) && !seen[$0]++' | paste -sd: -); settings put secure enabled_accessibility_services \"$NEW\"; sleep 0.3; if [ -z \"$NEW\" ]; then settings put secure enabled_accessibility_services \"$OURS\"; else settings put secure enabled_accessibility_services \"$NEW:$OURS\"; fi; settings put secure accessibility_enabled 1; CUR2=$(settings get secure enabled_accessibility_services); case \"$CUR2\" in *\"$OURS\"*) ;; *) sleep 1; if [ -z \"$NEW\" ]; then settings put secure enabled_accessibility_services \"$OURS\"; else settings put secure enabled_accessibility_services \"$NEW:$OURS\"; fi; settings put secure accessibility_enabled 1;; esac; settings get secure enabled_accessibility_services"
    new-instance v1, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;
    invoke-direct {v1, p0, v2}, Lcom/rrs/dravion/ui/DravionEngine$KeepAlive;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runTask(Ljava/lang/Runnable;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static keepAliveBypass(Landroid/content/Context;)V
    .locals 3
    # Fix183: disconnect/package-update entry. Only rebind if
    # our component is still in the enabled list (toggle ON but
    # system unbound us). Manual toggle-off removes it, so we
    # never fight the user. Engine pref + Service ON are
    # checked inside keepAliveAccessibility.
    if-eqz p0, :done
    :try_start
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionEngine;->unbindKeepAlivePending:Z
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "enabled_accessibility_services"
    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :skip
    const-string v1, "com.rrs.dravion"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :skip
    const/4 v0, 0x1
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypassPending:Z
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveAccessibility(Landroid/content/Context;)V
    goto :done
    :skip
    const-string v0, "Accessibility keep-alive bypass skipped: component not in enabled list (toggle off)"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method static syncFromKeepAliveRetry(Landroid/content/Context;)V
    .locals 2
    # Fix134: marks the sync as retry-driven so
    # keepAliveAccessibility cannot re-arm its own retry cap.
    const/4 v1, 0x1
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveFromRetry:Z
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :clear
    :catch
    move-exception v0
    :clear
    const/4 v1, 0x0
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveFromRetry:Z
    return-void
.end method

.method public static sync(Landroid/content/Context;)V
    .locals 3

    # Fix117: whole body guarded; lastSyncedMode cached only AFTER
    # start/stop succeeds and cleared on failure, so a failed start
    # is retried on the next sync instead of remembered as done.
    # Fix119: same-mode "usage" with polling dead restarts.
    # Fix120: overlay sync moved AFTER the FGS start/stop decision.
    # Before, overlay startService was issued first, so overlay
    # onCreate (font parse, addView) was queued on the main thread
    # ahead of ForegroundDetectorService creation and could delay
    # promotion past the startForegroundService timeout. Now the
    # FGS create message is queued first; overlay sync (light:
    # prefs + start/stopService, internally guarded) runs last on
    # every path, as before.
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->resolve(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :end

    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->blocked:Z

    if-nez v0, :finish

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/rrs/dravion/ui/DravionEngine;->lastSyncedMode:Ljava/lang/String;

    if-eqz v1, :mode_changed

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :mode_changed

    const-string v1, "usage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :finish

    sget-boolean v1, Lcom/rrs/dravion/usage/UsageAccess;->running:Z

    if-nez v1, :finish

    :mode_changed
    const-string v1, "usage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_start

    # "none" or "accessibility": polling foreground service (and its
    # monitor notification) must not run.
    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->stop(Landroid/content/Context;)V

    goto :synced

    :cond_start
    invoke-static {p0, v0}, Lcom/rrs/dravion/usage/UsageAccess;->startForMode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    # Refused/deferred start is not "synced"; clear the cache so
    # the next resume/sync retries instead of never restarting.
    if-nez v1, :synced

    const/4 v1, 0x0

    sput-object v1, Lcom/rrs/dravion/ui/DravionEngine;->lastSyncedMode:Ljava/lang/String;

    goto :finish

    :synced
    sput-object v0, Lcom/rrs/dravion/ui/DravionEngine;->lastSyncedMode:Ljava/lang/String;

    :finish
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveAccessibility(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->sync(Landroid/content/Context;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :end

    :catch
    move-exception v0

    :try_clear
    const/4 v1, 0x0

    sput-object v1, Lcom/rrs/dravion/ui/DravionEngine;->lastSyncedMode:Ljava/lang/String;

    const-string v1, "Dravion"

    const-string v2, "Engine sync failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_clear_end
    .catchall {:try_clear .. :try_clear_end} :catch_clear

    goto :end

    :catch_clear
    move-exception v0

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

    const-string v2, "Engine not switched: turn on MiraHz Accessibility in Accessibility settings first, then return here. Modify system settings writes the rate; Shizuku/Wireless are optional backups."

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
    # Fix185: explicit Shizuku request still goes to Shizuku;
    # usage/accessibility with a ready writer (Modify on) is done.
    const-string v0, "shizuku"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_writer_flow
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :cond_writer_flow
    const-string v1, "dr_engine_writer_ready"
    const-string v2, "Rate writer is ready."
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
    :cond_writer_flow
    :try_start_2
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->isBinderReady()Z

    move-result v0

    if-nez v0, :cond_binder

    const-string v1, "dr_engine_need_shizuku_start"

    const-string v2, "Turn on Modify system settings (main rate writer), or use optional Shizuku/Wireless debugging."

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

    const-string v2, "Engine not switched: grant Usage Access in Permissions/settings first. Modify system settings writes the rate; Shizuku/Wireless are optional backups."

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
