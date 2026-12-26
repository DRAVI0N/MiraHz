.class public Lcom/rrs/dravion/ui/DravionSmart;
.super Ljava/lang/Object;
.source "DravionSmart"

# Fix122: Service Active/Off master switch, Touch Adaptive + Idle
# (LTPO grey-out), Smart Session suggestion. No Thermal, no Camera
# Guard (user rejected both). Precedence: Service OFF > battery
# limit > power saver > schedule > idle drop > per-app/category.
# Idle drop only applies when DravionRules.overrideHz() <= 0, so
# schedule/power/battery always win over the idle drop.

.field private static appCtx:Landroid/content/Context;
.field private static handler:Landroid/os/Handler;
.field private static idleRunnable:Ljava/lang/Runnable;
.field private static lastActivity:J
.field private static lastDrop:J
.field private static lastPkg:Ljava/lang/String;
.field private static lastRate:I
.field private static idleDropped:Z
.field private static sessionPkg:Ljava/lang/String;
.field private static sessionStart:J
.field private static sessionRunnable:Ljava/lang/Runnable;
.field private static sessionLastTick:J
.field private static awaySince:J

.method private constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static serviceOn(Landroid/content/Context;)Z
    .registers 4
    const/4 v0, 0x1
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_service_on"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    :done
    return v0
.end method

.method public static setService(Landroid/content/Context;Z)V
    .registers 6
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :have_ctx
    move-object p0, v0
    :have_ctx
    sput-object p0, Lcom/rrs/dravion/ui/DravionSmart;->appCtx:Landroid/content/Context;
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_service_on"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    # Fix127: commit, so a process death right after toggling can
    # never resurrect the old ON state from disk.
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    if-eqz p1, :turning_off
    const-string v0, "Service turned ON by user"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    goto :sync_now
    :turning_off
    const-string v0, "Service turned OFF by user - monitor stopped, display restored to AUTO"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->cancelIdle()V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->resetSession()V
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSmart;->idleDropped:Z
    sput-object v0, Lcom/rrs/dravion/ui/DravionSmart;->lastPkg:Ljava/lang/String;
    sput v0, Lcom/rrs/dravion/ui/DravionSmart;->lastRate:I
    # Fix127: stop monitor + overlay first, then restore AUTO.
    # FGS onDestroy restoreOriginal queues ahead of the delete
    # batch on the same single shell executor, so AUTO wins last.
    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->stop(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->stop(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :restore_auto
    const-string v0, "Service OFF: no rate writer (Modify system settings off, Shizuku not authorized), AUTO restore may fail"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :restore_auto
    # Fix151: animation scale Service OFF pe restore NAHI hota, lagaya scale chalta rehta hai.
    new-instance v0, Lh3/d;
    invoke-direct {v0, p0}, Lh3/d;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0}, Lh3/d;->restoreToAuto()V
    # Delayed readback verify, logged to Diagnostics.
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->handler()Landroid/os/Handler;
    move-result-object v0
    new-instance v1, Lcom/rrs/dravion/ui/DravionSmart$RestoreVerify;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionSmart$RestoreVerify;-><init>(Landroid/content/Context;)V
    const-wide/16 v2, 0x5dc
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :sync_now
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static toggleService(Landroid/content/Context;)V
    .registers 3
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    const/4 v1, 0x1
    xor-int/2addr v0, v1
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmart;->setService(Landroid/content/Context;Z)V
    return-void
.end method

# Fix133 LTPO detection v2. Old heuristic (min<=10 or >=6 rates,
# cached forever under dr_display_ltpo) misread the user's LTPO
# OPPO Find X9 Pro (PLG110) as standard, so Touch Adaptive stayed
# enabled and its subtitle flipped with the engine. V2 evidence:
# supported modes AND alternative refresh rates (LTPO panels
# expose low/variable rates there), min<=30, >=5 distinct rates,
# or max/min ratio >=3 with max>=90. User-confirmed LTPO model
# PLG110 / Find X9 Pro is a narrow fallback when ColorOS exposes
# only 60/90/120. Result cached under a NEW key so the stale
# false cache is re-detected once; modes logged to Diagnostics.
.method public static isLtpo(Landroid/content/Context;)Z
    .registers 14
    const/4 v0, 0x0
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_display_ltpo_v2"
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :detect
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    goto :done
    :detect
    const/16 v4, 0x3e8
    const/4 v5, 0x0
    new-instance v6, Ljava/util/TreeSet;
    invoke-direct {v6}, Ljava/util/TreeSet;-><init>()V
    const-string v2, "display"
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/hardware/display/DisplayManager;
    if-eqz v2, :model_check
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;
    move-result-object v2
    if-eqz v2, :model_check
    invoke-virtual {v2}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;
    move-result-object v2
    if-eqz v2, :model_check
    array-length v3, v2
    const/4 v7, 0x0
    :loop
    if-ge v7, v3, :loop_done
    aget-object v8, v2, v7
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getRefreshRate()F
    move-result v9
    invoke-static {v9}, Ljava/lang/Math;->round(F)I
    move-result v9
    if-lez v9, :alt_rates
    if-ge v9, v4, :add_rate
    move v4, v9
    :add_rate
    if-le v9, v5, :add_set
    move v5, v9
    :add_set
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    invoke-virtual {v6, v9}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    :alt_rates
    # API31+ only (minSdk 30): no inner try (dex try-overlap).
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v10, 0x1f
    if-lt v9, v10, :next
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getAlternativeRefreshRates()[F
    move-result-object v8
    if-eqz v8, :next
    array-length v9, v8
    const/4 v10, 0x0
    :alt_loop
    if-ge v10, v9, :next
    aget v11, v8, v10
    invoke-static {v11}, Ljava/lang/Math;->round(F)I
    move-result v11
    if-lez v11, :alt_next
    if-ge v11, v4, :alt_add
    move v4, v11
    :alt_add
    if-le v11, v5, :alt_set
    move v5, v11
    :alt_set
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v11
    invoke-virtual {v6, v11}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    :alt_next
    add-int/lit8 v10, v10, 0x1
    goto :alt_loop
    :next
    add-int/lit8 v7, v7, 0x1
    goto :loop
    :loop_done
    const/16 v2, 0x1e
    if-gt v4, v2, :check_count
    const/4 v0, 0x1
    goto :model_check
    :check_count
    invoke-virtual {v6}, Ljava/util/TreeSet;->size()I
    move-result v2
    const/4 v3, 0x5
    if-lt v2, v3, :check_ratio
    const/4 v0, 0x1
    goto :model_check
    :check_ratio
    const/16 v2, 0x5a
    if-lt v5, v2, :model_check
    mul-int/lit8 v2, v4, 0x3
    if-gt v2, v5, :model_check
    const/4 v0, 0x1
    :model_check
    if-nez v0, :cache
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;
    if-eqz v2, :cache
    const-string v3, "PLG110"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :model_ltpo
    const-string v3, "Find X9 Pro"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :cache
    :model_ltpo
    const/4 v0, 0x1
    :cache
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_display_ltpo_v2"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_display_ltpo"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_display_min_hz"
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_display_max_hz"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Display check v2: modes "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " min "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " max "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    if-eqz v0, :log_std
    const-string v2, " -> LTPO, Touch Adaptive greyed out"
    goto :log_it
    :log_std
    const-string v2, " -> standard, Touch Adaptive available"
    :log_it
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    :done
    return v0
.end method

.method public static touchEnabled(Landroid/content/Context;)Z
    .registers 5
    const/4 v0, 0x0
    if-eqz p0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->isLtpo(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_touch_adaptive"
    const/4 v3, 0x1
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    :done
    return v0
.end method

.method public static setTouch(Landroid/content/Context;Z)V
    .registers 5
    if-eqz p0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->isLtpo(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_touch_adaptive"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    if-nez p1, :log_on
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->cancelIdle()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->restoreProfileRate(Landroid/content/Context;)V
    const-string v0, "Touch Adaptive turned OFF"
    goto :log_it
    :log_on
    const-string v0, "Touch Adaptive turned ON"
    :log_it
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static handler()Landroid/os/Handler;
    .registers 3
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmart;->handler:Landroid/os/Handler;
    if-nez v0, :done
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    new-instance v1, Landroid/os/Handler;
    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v1, Lcom/rrs/dravion/ui/DravionSmart;->handler:Landroid/os/Handler;
    move-object v0, v1
    :done
    return-object v0
.end method

.method private static idleRunnable()Ljava/lang/Runnable;
    .registers 2
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmart;->idleRunnable:Ljava/lang/Runnable;
    if-nez v0, :done
    new-instance v0, Lcom/rrs/dravion/ui/DravionSmart$Idle;
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionSmart$Idle;-><init>()V
    sput-object v0, Lcom/rrs/dravion/ui/DravionSmart;->idleRunnable:Ljava/lang/Runnable;
    :done
    return-object v0
.end method


.method public static accessibilityMode(Landroid/content/Context;)Z
    .registers 4
    const/4 v0, 0x0
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "accessibility"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/4 v0, 0x0
    :done
    return v0
.end method

.method private static sessionRunnable()Ljava/lang/Runnable;
    .registers 2
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmart;->sessionRunnable:Ljava/lang/Runnable;
    if-nez v0, :done
    new-instance v0, Lcom/rrs/dravion/ui/DravionSmart$Session;
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionSmart$Session;-><init>()V
    sput-object v0, Lcom/rrs/dravion/ui/DravionSmart;->sessionRunnable:Ljava/lang/Runnable;
    :done
    return-object v0
.end method

.method private static scheduleSessionCheck()V
    .registers 6
    :try_start
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    if-eqz v0, :done
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->handler()Landroid/os/Handler;
    move-result-object v0
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->sessionRunnable()Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    const-wide v2, 0xea60
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static cancelSessionCheck()V
    .registers 3
    :try_start
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->handler()Landroid/os/Handler;
    move-result-object v0
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->sessionRunnable()Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static resetSession()V
    .registers 3
    const/4 v0, 0x0
    sput-object v0, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    const-wide/16 v0, 0x0
    sput-wide v0, Lcom/rrs/dravion/ui/DravionSmart;->sessionStart:J
    sput-wide v0, Lcom/rrs/dravion/ui/DravionSmart;->awaySince:J
    sput-wide v0, Lcom/rrs/dravion/ui/DravionSmart;->sessionLastTick:J
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->cancelSessionCheck()V
    return-void
.end method

.method public static cancelIdle()V
    .registers 3
    :try_start
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->handler()Landroid/os/Handler;
    move-result-object v0
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->idleRunnable()Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static scheduleIdle()V
    .registers 6
    :try_start
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmart;->appCtx:Landroid/content/Context;
    if-eqz v0, :done
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :done
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->touchEnabled(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :done
    # Fix123: idle drop only with Accessibility engine. Usage Access
    # has no touch/scroll signal, so dropping there breaks the
    # per-app rate 4s after every app switch.
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->accessibilityMode(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :done
    sget v1, Lcom/rrs/dravion/ui/DravionSmart;->lastRate:I
    const/16 v2, 0x3c
    if-le v1, v2, :done
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->handler()Landroid/os/Handler;
    move-result-object v0
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->idleRunnable()Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    const-wide/16 v2, 0xfa0
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static applyRate(Landroid/content/Context;I)V
    .registers 5
    if-eqz p0, :done
    if-lez p1, :done
    :try_start
    # Fix127: Service OFF hard gate (idle/session writers).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    new-instance v0, Lh3/d;
    invoke-direct {v0, p0}, Lh3/d;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0}, Lh3/d;->j()Lz3/l;
    move-result-object v0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface {v0, v1}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static restoreProfileRate(Landroid/content/Context;)V
    .registers 4
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionSmart;->idleDropped:Z
    if-eqz v0, :done
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSmart;->idleDropped:Z
    sget v0, Lcom/rrs/dravion/ui/DravionSmart;->lastRate:I
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmart;->applyRate(Landroid/content/Context;I)V
    :done
    return-void
.end method

.method public static noteActivity(Landroid/content/Context;)V
    .registers 8
    if-eqz p0, :done
    # Fix127: Service OFF = no activity handling at all. Before,
    # restoreProfileRate ran before any service check and could
    # write a rate while OFF.
    # Fix128: throttle BEFORE prefs reads; content events flood.
    :try_start
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    sget-wide v2, Lcom/rrs/dravion/ui/DravionSmart;->lastActivity:J
    sub-long v2, v0, v2
    const-wide/16 v4, 0x1f4
    cmp-long v6, v2, v4
    if-ltz v6, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v6
    if-eqz v6, :done
    sput-wide v0, Lcom/rrs/dravion/ui/DravionSmart;->lastActivity:J
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :have_ctx
    move-object p0, v0
    :have_ctx
    sput-object p0, Lcom/rrs/dravion/ui/DravionSmart;->appCtx:Landroid/content/Context;
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->restoreProfileRate(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->accessibilityMode(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->scheduleIdle()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static idleFire()V
    .registers 10
    :try_start
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmart;->appCtx:Landroid/content/Context;
    if-eqz v0, :done
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :done
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->touchEnabled(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :done
    # Fix123: engine switched away from Accessibility while dropped:
    # restore profile rate, never drop in Usage mode.
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->accessibilityMode(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :a11y_ok
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->restoreProfileRate(Landroid/content/Context;)V
    goto :done
    :a11y_ok
    sget-boolean v1, Lcom/rrs/dravion/ui/DravionSmart;->idleDropped:Z
    if-nez v1, :done
    sget v1, Lcom/rrs/dravion/ui/DravionSmart;->lastRate:I
    const/16 v2, 0x3c
    if-le v1, v2, :done
    # Schedule/power/battery override wins over idle drop.
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRules;->overrideHz(Landroid/content/Context;)I
    move-result v1
    if-gtz v1, :done
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v1
    sget-wide v3, Lcom/rrs/dravion/ui/DravionSmart;->lastActivity:J
    sub-long v3, v1, v3
    const-wide/16 v5, 0xf9e
    cmp-long v7, v3, v5
    if-ltz v7, :reschedule
    # Anti-flap: at most one idle drop per 10 seconds.
    sget-wide v3, Lcom/rrs/dravion/ui/DravionSmart;->lastDrop:J
    sub-long v3, v1, v3
    const-wide/16 v5, 0x2710
    cmp-long v7, v3, v5
    if-ltz v7, :reschedule
    const-string v1, "power"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/os/PowerManager;
    if-eqz v1, :drop
    invoke-virtual {v1}, Landroid/os/PowerManager;->isInteractive()Z
    move-result v1
    if-eqz v1, :done
    :drop
    const/16 v1, 0x3c
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionSmart;->applyRate(Landroid/content/Context;I)V
    const/4 v1, 0x1
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionSmart;->idleDropped:Z
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v1
    sput-wide v1, Lcom/rrs/dravion/ui/DravionSmart;->lastDrop:J
    const-string v1, "Touch Adaptive: idle, dropped to 60Hz"
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    goto :done
    :reschedule
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->scheduleIdle()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static batteryTemp(Landroid/content/Context;)I
    .registers 6
    const/4 v0, 0x0
    :try_start
    new-instance v1, Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.BATTERY_CHANGED"
    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    const/4 v2, 0x0
    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v1
    if-eqz v1, :done
    const-string v2, "temperature"
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    const/16 v1, 0xa
    div-int/2addr v0, v1
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    :done
    return v0
.end method


.method private static checkSessionSuggest(Landroid/content/Context;)V
    .registers 13
    if-eqz p0, :done
    :try_start
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    if-eqz v0, :done
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v1
    sget-wide v3, Lcom/rrs/dravion/ui/DravionSmart;->sessionStart:J
    sub-long v3, v1, v3
    const-wide v5, 0xdbba0
    cmp-long v7, v3, v5
    if-ltz v7, :done
    const-wide v5, 0x1b7740
    cmp-long v7, v3, v5
    if-gez v7, :suggest
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->batteryTemp(Landroid/content/Context;)I
    move-result v10
    const/16 v11, 0x26
    if-lt v10, v11, :done
    :suggest
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v7
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "dr_smart_dismiss_"
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    sget-object v6, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    const/4 v6, 0x0
    invoke-interface {v7, v8, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v8
    if-nez v8, :done
    const-string v8, "dr_smart_suggest_pkg"
    invoke-interface {v7, v8, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    if-eqz v6, :store_suggest
    sget-object v9, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :done
    :store_suggest
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v7
    sget-object v9, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v7
    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "Smart Session: long 120Hz session in "
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    sget-object v8, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v8, ", 90Hz may be more stable (see Settings)"
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-static {p0, v7}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static sessionTick()V
    .registers 12
    :try_start
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmart;->appCtx:Landroid/content/Context;
    if-eqz v0, :done
    sget-object v1, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    if-eqz v1, :done
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :service_ok
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->resetSession()V
    goto :done
    :service_ok
    # Screen off = break: reset session, stop timer.
    const-string v2, "power"
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/os/PowerManager;
    if-eqz v2, :screen_ok
    invoke-virtual {v2}, Landroid/os/PowerManager;->isInteractive()Z
    move-result v2
    if-nez v2, :screen_ok
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->resetSession()V
    goto :done
    :screen_ok
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v3
    # Long gap since last tick (doze/process sleep/screen-off missed):
    # that was a break, not continuous play.
    sget-wide v5, Lcom/rrs/dravion/ui/DravionSmart;->sessionLastTick:J
    const-wide/16 v7, 0x0
    cmp-long v9, v5, v7
    if-lez v9, :gap_ok
    sub-long v5, v3, v5
    const-wide v7, 0x493e0
    cmp-long v9, v5, v7
    if-lez v9, :gap_ok
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->resetSession()V
    goto :done
    :gap_ok
    sput-wide v3, Lcom/rrs/dravion/ui/DravionSmart;->sessionLastTick:J
    # Foreground app changed away: allow short break (5 min), then reset.
    sget-object v2, Lcom/rrs/dravion/ui/DravionSmart;->lastPkg:Ljava/lang/String;
    if-eqz v2, :away
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :present
    :away
    sget-wide v5, Lcom/rrs/dravion/ui/DravionSmart;->awaySince:J
    const-wide/16 v7, 0x0
    cmp-long v9, v5, v7
    if-gtz v9, :away_check
    sput-wide v3, Lcom/rrs/dravion/ui/DravionSmart;->awaySince:J
    goto :reschedule
    :away_check
    sub-long v5, v3, v5
    const-wide v7, 0x493e0
    cmp-long v9, v5, v7
    if-lez v9, :reschedule
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->resetSession()V
    goto :done
    :present
    const-wide/16 v5, 0x0
    sput-wide v5, Lcom/rrs/dravion/ui/DravionSmart;->awaySince:J
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->checkSessionSuggest(Landroid/content/Context;)V
    :reschedule
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->scheduleSessionCheck()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static noteDispatch(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 14
    # Fix178: per-app failure self-check (both engines dispatch here).
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionSelfCheck;->noteDispatch(Landroid/content/Context;Ljava/lang/String;I)V
    if-eqz p0, :done
    if-eqz p1, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :have_ctx
    move-object p0, v0
    :have_ctx
    sput-object p0, Lcom/rrs/dravion/ui/DravionSmart;->appCtx:Landroid/content/Context;
    sput-object p1, Lcom/rrs/dravion/ui/DravionSmart;->lastPkg:Ljava/lang/String;
    sput p2, Lcom/rrs/dravion/ui/DravionSmart;->lastRate:I
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSmart;->idleDropped:Z
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->noteActivity(Landroid/content/Context;)V
    # Smart Session: long continuous session at 120Hz.
    # Suggestion only, never auto-changes the rate. Fix123:
    # periodic 60s tick while session active (dispatch dedupe meant
    # no repeat check during one long game session).
    const/16 v0, 0x78
    if-lt p2, v0, :reset_session
    sget-object v0, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    if-eqz v0, :new_session
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :new_session
    # Same app again: long gap since last tick/dispatch = break.
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v3
    sget-wide v5, Lcom/rrs/dravion/ui/DravionSmart;->sessionLastTick:J
    const-wide/16 v7, 0x0
    cmp-long v9, v5, v7
    if-lez v9, :same_ok
    sub-long v5, v3, v5
    const-wide v7, 0x493e0
    cmp-long v9, v5, v7
    if-lez v9, :same_ok
    sput-wide v3, Lcom/rrs/dravion/ui/DravionSmart;->sessionStart:J
    :same_ok
    sput-wide v3, Lcom/rrs/dravion/ui/DravionSmart;->sessionLastTick:J
    const-wide/16 v5, 0x0
    sput-wide v5, Lcom/rrs/dravion/ui/DravionSmart;->awaySince:J
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->checkSessionSuggest(Landroid/content/Context;)V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->scheduleSessionCheck()V
    goto :done
    :new_session
    sput-object p1, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v3
    sput-wide v3, Lcom/rrs/dravion/ui/DravionSmart;->sessionStart:J
    sput-wide v3, Lcom/rrs/dravion/ui/DravionSmart;->sessionLastTick:J
    const-wide/16 v5, 0x0
    sput-wide v5, Lcom/rrs/dravion/ui/DravionSmart;->awaySince:J
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->scheduleSessionCheck()V
    goto :done
    :reset_session
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->resetSession()V
    goto :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static suggestionPkg(Landroid/content/Context;)Ljava/lang/String;
    .registers 5
    const/4 v0, 0x0
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_smart_suggest_pkg"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    :done
    return-object v0
.end method

.method public static applySuggestion(Landroid/content/Context;)V
    .registers 7
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->suggestionPkg(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :done
    const-string v1, "user_preferences"
    const/4 v2, 0x0
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const/16 v2, 0x5a
    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_smart_suggest_pkg"
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    const/4 v1, 0x0
    sput-object v1, Lcom/rrs/dravion/ui/DravionSmart;->sessionPkg:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Smart Session: set "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " to 90Hz"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const/16 v2, 0x5a
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionPillToast;->showRate(Landroid/content/Context;I)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    const/16 v0, 0x5a
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmart;->applyRate(Landroid/content/Context;I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static dismissSuggestion(Landroid/content/Context;)V
    .registers 8
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->suggestionPkg(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "dr_smart_dismiss_"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x1
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_smart_suggest_pkg"
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    const-string v1, "Smart Session suggestion dismissed"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .registers 5
    const/4 v0, 0x0
    if-eqz p0, :done
    :try_start
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-lez v1, :done
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    :done
    return-object v0
.end method

.method public static refreshServiceButton(Landroid/app/Activity;Z)V
    .registers 12
    # Fix160 slim row; Fix208 "Active - detection - writing - Hz".
    # Row id kept (dr_service_button); tap/ON-OFF logic unchanged.
    # Engine = actual detector engine label, Hz = current display
    # refresh rate (read-only display, no rate/engine logic change).
    if-eqz p0, :done
    :try_start
    const-string v0, "dr_service_button"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    if-nez p1, :visible
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    goto :done
    :visible
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v1
    const-string v2, "dr_service_switch"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :sub_part
    check-cast v2, Landroid/widget/Switch;
    invoke-virtual {v2, v1}, Landroid/widget/Switch;->setChecked(Z)V
    :sub_part
    const-string v2, "dr_service_sub"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
    check-cast v2, Landroid/widget/TextView;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    if-eqz v1, :off_state
    const-string v1, "Active"
    goto :state_ready
    :off_state
    const-string v1, "Off"
    :state_ready
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v1, " \u00b7 "
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v4
    const-string v5, "none"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :engine_label
    const-string v4, "No engine"
    goto :engine_ready
    :engine_label
    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionEngine;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    :engine_ready
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    # Fix208: writing engine bhi pill me, short label fit ke liye
    # Fix220: detection line1, writing line2, pura text dots bina
    const-string v4, "\nWriting \u00b7 "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->choice(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v4
    const-string v5, "wireless"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :writer208_shizuku
    const-string v4, "Wireless"
    goto :writer208_ready
    :writer208_shizuku
    const-string v5, "shizuku"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :writer208_modify
    const-string v4, "Shizuku"
    goto :writer208_ready
    :writer208_modify
    const-string v4, "Modify"
    :writer208_ready
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;
    move-result-object v4
    if-eqz v4, :hz_done
    invoke-virtual {v4}, Landroid/view/Display;->getRefreshRate()F
    move-result v5
    invoke-static {v5}, Ljava/lang/Math;->round(F)I
    move-result v5
    if-lez v5, :hz_done
    const-string v4, " \u00b7 "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "Hz"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    :hz_done
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static bindServiceButton(Landroid/app/Activity;)V
    .registers 5
    if-eqz p0, :done
    :try_start
    const-string v0, "dr_service_button"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    new-instance v1, Lcom/rrs/dravion/ui/DravionSmart$1;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionSmart$1;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const/4 v1, 0x1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSmart;->refreshServiceButton(Landroid/app/Activity;Z)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static bindSettings(Landroid/app/Activity;)V
    .registers 10
    if-eqz p0, :done
    :try_start
    # Touch Adaptive row
    const-string v0, "dr_touch_row"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    const-string v1, "dr_touch_switch"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v1
    const-string v2, "dr_touch_sub"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->isLtpo(Landroid/content/Context;)Z
    move-result v3
    if-eqz v0, :smart_card
    if-eqz v3, :touch_normal
    # Fix141 LTPO: switch grey OFF, cannot turn on, but the row
    # stays readable (was alpha .45 whole row: subtitle invisible)
    # and clickable so a tap explains itself with a toast instead
    # of a stuck ripple on a non-clickable row.
    const/high16 v4, 0x3f800000
    invoke-virtual {v0, v4}, Landroid/view/View;->setAlpha(F)V
    const/4 v4, 0x1
    invoke-virtual {v0, v4}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v0, v4}, Landroid/view/View;->setFocusable(Z)V
    new-instance v5, Lcom/rrs/dravion/ui/DravionSmart$2;
    const/4 v6, 0x3
    invoke-direct {v5, p0, v6}, Lcom/rrs/dravion/ui/DravionSmart$2;-><init>(Landroid/app/Activity;I)V
    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const-string v5, "dr_touch_badge"
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :ltpo_badge_done
    const/4 v6, 0x0
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V
    :ltpo_badge_done
    const/4 v4, 0x0
    if-eqz v1, :ltpo_sub
    check-cast v1, Landroid/widget/Switch;
    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setChecked(Z)V
    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setEnabled(Z)V
    :ltpo_sub
    if-eqz v2, :smart_card
    check-cast v2, Landroid/widget/TextView;
    const-string v4, "Your LTPO display already does this"
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :smart_card
    :touch_normal
    const/high16 v4, 0x3f800000
    invoke-virtual {v0, v4}, Landroid/view/View;->setAlpha(F)V
    const-string v5, "dr_touch_badge"
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :touch_badge_done
    const/16 v6, 0x8
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V
    :touch_badge_done
    const/4 v4, 0x1
    invoke-virtual {v0, v4}, Landroid/view/View;->setClickable(Z)V
    new-instance v5, Lcom/rrs/dravion/ui/DravionSmart$2;
    const/4 v6, 0x0
    invoke-direct {v5, p0, v6}, Lcom/rrs/dravion/ui/DravionSmart$2;-><init>(Landroid/app/Activity;I)V
    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    if-eqz v1, :touch_sub
    check-cast v1, Landroid/widget/Switch;
    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setEnabled(Z)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->touchEnabled(Landroid/content/Context;)Z
    move-result v5
    invoke-virtual {v1, v5}, Landroid/widget/Switch;->setChecked(Z)V
    :touch_sub
    if-eqz v2, :smart_card
    check-cast v2, Landroid/widget/TextView;
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->accessibilityMode(Landroid/content/Context;)Z
    move-result v7
    if-eqz v7, :touch_sub_usage
    const-string v4, "Standard display: touch for max rate, idle drops to 60Hz"
    goto :touch_sub_set
    :touch_sub_usage
    const-string v4, "Works with Accessibility engine (Usage Access has no touch signal)"
    :touch_sub_set
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :smart_card
    const-string v0, "dr_smart_card"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->suggestionPkg(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :show_card
    const/16 v2, 0x8
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
    goto :done
    :show_card
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
    const-string v2, "dr_smart_text"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :bind_apply
    check-cast v2, Landroid/widget/TextView;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Long 120Hz session in "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ". 90Hz may be more stable."
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :bind_apply
    const-string v2, "dr_smart_apply"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :bind_dismiss
    new-instance v3, Lcom/rrs/dravion/ui/DravionSmart$2;
    const/4 v4, 0x1
    invoke-direct {v3, p0, v4}, Lcom/rrs/dravion/ui/DravionSmart$2;-><init>(Landroid/app/Activity;I)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :bind_dismiss
    const-string v2, "dr_smart_dismiss"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSmart;->findView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
    new-instance v3, Lcom/rrs/dravion/ui/DravionSmart$2;
    const/4 v4, 0x2
    invoke-direct {v3, p0, v4}, Lcom/rrs/dravion/ui/DravionSmart$2;-><init>(Landroid/app/Activity;I)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method
