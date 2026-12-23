.class public final Lcom/rrs/dravion/ui/DravionRules;
.super Ljava/lang/Object;
.source "DravionRules.java"

# Fix74 Stage3: time schedule + power saver rules. Defaults OFF.
# Precedence: existing battery limit (service m flag, lowest rate)
#   > power saver rule > time schedule > per-app/category > Auto.
# When an override ends the poller clears its dedupe, so the
# per-app/category rate is re-applied, or originals restored if Auto.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2
    const-string v0, "dravion_rules"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
    return-object p0
.end method

.method public static anyEnabled(Landroid/content/Context;)Z
    .locals 3
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "sched_on"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, "power_on"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :yes
    const/4 v0, 0x1
    return v0
    :catch
    move-exception v0
    const/4 v0, 0x0
    return v0
.end method

.method private static clampHz(I)I
    .locals 1
    const/16 v0, 0x1e
    if-lt p0, v0, :def
    const/16 v0, 0xf0
    if-gt p0, v0, :def
    return p0
    :def
    const/16 p0, 0x3c
    return p0
.end method

.method private static powerSave(Landroid/content/Context;)Z
    .locals 3
    const/4 v0, 0x0
    :try_start
    const-string v1, "power"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/os/PowerManager;
    if-eqz v1, :done
    invoke-virtual {v1}, Landroid/os/PowerManager;->isPowerSaveMode()Z
    move-result v0
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :catch
    move-exception v1
    return v0
.end method

.method private static batteryLevel(Landroid/content/Context;)I
    .locals 5
    const/16 v0, 0x64
    :try_start
    new-instance v1, Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.BATTERY_CHANGED"
    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    const/4 v2, 0x0
    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v1
    if-eqz v1, :done
    const-string v2, "level"
    const/4 v3, -0x1
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    const-string v3, "scale"
    const/16 v4, 0x64
    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v1
    if-lez v1, :done
    if-ltz v2, :done
    mul-int/lit8 v2, v2, 0x64
    div-int/2addr v2, v1
    move v0, v2
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :catch
    move-exception v1
    return v0
.end method

.method private static inSchedule(Landroid/content/SharedPreferences;)Z
    .locals 5
    const-string v0, "sched_start"
    const/16 v1, 0x16
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    const-string v1, "sched_end"
    const/4 v2, 0x7
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v1
    if-ne v0, v1, :window
    const/4 v0, 0x0
    return v0
    :window
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v2
    const/16 v3, 0xb
    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I
    move-result v2
    if-ge v0, v1, :overnight
    if-lt v2, v0, :no
    if-ge v2, v1, :no
    const/4 v0, 0x1
    return v0
    :overnight
    if-ge v2, v0, :yes
    if-lt v2, v1, :yes
    :no
    const/4 v0, 0x0
    return v0
    :yes
    const/4 v0, 0x1
    return v0
.end method

.method public static overrideHz(Landroid/content/Context;)I
    .locals 5
    const/4 v0, 0x0
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "power_on"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :schedule
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->powerSave(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :power
    const-string v2, "power_thresh"
    const/16 v3, 0x14
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    if-lez v2, :schedule
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->batteryLevel(Landroid/content/Context;)I
    move-result v3
    if-gt v3, v2, :schedule
    :power
    const-string v2, "power_hz"
    const/16 v3, 0x3c
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRules;->clampHz(I)I
    move-result v0
    goto :done
    :schedule
    const-string v2, "sched_on"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :done
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRules;->inSchedule(Landroid/content/SharedPreferences;)Z
    move-result v2
    if-eqz v2, :done
    const-string v2, "sched_hz"
    const/16 v3, 0x3c
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRules;->clampHz(I)I
    move-result v0
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :catch
    move-exception v1
    const/4 v0, 0x0
    return v0
.end method

.method public static overrideReason(Landroid/content/Context;)Ljava/lang/String;
    .locals 4
    const-string v0, ""
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "power_on"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :schedule
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->powerSave(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :power
    const-string v2, "power_thresh"
    const/16 v3, 0x14
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    if-lez v2, :schedule
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->batteryLevel(Landroid/content/Context;)I
    move-result v3
    if-gt v3, v2, :schedule
    :power
    const-string v0, "power saver rule"
    goto :done
    :schedule
    const-string v2, "sched_on"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :done
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRules;->inSchedule(Landroid/content/SharedPreferences;)Z
    move-result v2
    if-eqz v2, :done
    const-string v0, "time schedule"
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v1
    return-object v0
.end method
