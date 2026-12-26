.class public final Lcom/rrs/dravion/ui/DravionUi;
.super Ljava/lang/Object;
.source "DravionUi.java"


# static fields
.field public static final K_AMOLED:Ljava/lang/String; = "dr_amoled"

.field public static final K_ANIM:Ljava/lang/String; = "dr_animation"

.field public static final K_DYNAMIC:Ljava/lang/String; = "dr_dynamic"

.field public static final K_ENGINE:Ljava/lang/String; = "dr_active_engine"

.field public static final K_GRID:Ljava/lang/String; = "dr_grid_density"

.field public static final K_LANGUAGE:Ljava/lang/String; = "dr_language"

.field public static final K_THEME:Ljava/lang/String; = "dr_theme"

.field public static final LANGUAGE_NAMES:[Ljava/lang/String;

.field public static final LANGUAGE_VALUES:[Ljava/lang/String;

.field public static final PREFS:Ljava/lang/String; = "dravion_ui"

.field private static final TAG:Ljava/lang/String; = "Dravion"

.field private static lastPermissionsStart:J

# Fix27: last bottom dialog shown, so a leaked/stacked modal can be dismissed.
.field private static sBottomDialog:Ljava/lang/ref/WeakReference;

# Fix58: cache name->resource id; getIdentifier is slow and was
# called per adapter bind (installTouch/retint/tile label paths).
.field private static sResIdCache:Ljava/util/HashMap;

# Fix89: 0=unknown, 1=available, 2=unavailable on this ROM.
.field private static sAppNightModeState:I

# Fix42: sheet backdrop blur refcount + blurred decor view.



# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/rrs/dravion/ui/DravionUi;->sResIdCache:Ljava/util/HashMap;

    .line 37
    const-string v0, "system"

    const-string v1, "en"

    const-string v2, "ms"

    const-string v3, "bn"

    const-string v4, "hi"

    const-string v5, "ar"

    const-string v6, "zh-CN"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/ui/DravionUi;->LANGUAGE_VALUES:[Ljava/lang/String;

    .line 38
    const-string v1, ""

    const-string v2, "English"

    const-string v3, "Bahasa Melayu"

    const-string v4, "\u09ac\u09be\u0982\u09b2\u09be"

    const-string v5, "\u0939\u093f\u0928\u094d\u0926\u0940"

    const-string v6, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    const-string v7, "\u7b80\u4f53\u4e2d\u6587"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/ui/DravionUi;->LANGUAGE_NAMES:[Ljava/lang/String;

    .line 40
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/rrs/dravion/ui/DravionUi;->lastPermissionsStart:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    return-void
.end method


.method public static freshInstall(Landroid/content/Context;)Z
    .registers 7
    # Fix192: fresh install (firstInstallTime == lastUpdateTime)
    # gets new defaults; updated existing installs keep old
    # behaviour when a key was never explicitly saved.
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v1
    iget-wide v2, v1, Landroid/content/pm/PackageInfo;->firstInstallTime:J
    iget-wide v4, v1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    cmp-long v0, v2, v4
    if-nez v0, :not_fresh
    const/4 v0, 0x1
    return v0
    :not_fresh
    const/4 v0, 0x0
    return v0
    :try_end
    .catchall {:try_start .. :try_end} :fresh_catch
    :fresh_catch
    move-exception v0
    const/4 v0, 0x0
    return v0
.end method

.method public static accent(Landroid/content/Context;)Ljava/lang/String;
    .registers 5
    # Fix192: fresh install default accent = custom #ABFF19;
    # saved choice respected; existing install with no saved
    # accent keeps old lime default.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_accent"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :no_saved_accent
    const-string v1, "dr_accent"
    const-string v2, "lime"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :lime_accent
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :accent_ready
    :lime_accent
    const-string v0, "lime"
    :accent_ready
    return-object v0
    :no_saved_accent
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->freshInstall(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :lime_accent
    const-string v0, "custom"
    return-object v0
.end method

.method public static amoled(Landroid/content/Context;)Z
    .registers 3

    .line 62
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "dr_amoled"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static amoledActive(Landroid/content/Context;)Z
    .registers 2

    .line 137
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method public static animId(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    .line 442
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "anim"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static animation(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 58
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "dr_animation"

    const-string v1, "medium"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static applyBackTransition(Landroid/app/Activity;)V
    .registers 3

    # Fix49: motion switch OFF = instant transition
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :motion_on_back
    const-string v0, "dr_none"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0, v0}, Landroid/app/Activity;->overridePendingTransition(II)V
    return-void
    :motion_on_back

    .line 463
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->animation(Landroid/content/Context;)Ljava/lang/String;    # Fix44: restore invoke removed by Fix43 script (stray move-result crash)

    move-result-object v0

    .line 464
    const-string v1, "low"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 465
    const-string v0, "dr_low_back_in"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const-string v1, "dr_low_back_out"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    goto :goto_43

    .line 466
    :cond_1c
    const-string v1, "high"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 467
    const-string v0, "dr_high_back_in"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const-string v1, "dr_high_back_out"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    goto :goto_43

    .line 469
    :cond_34
    const-string v0, "dr_back_in"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const-string v1, "dr_back_out"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V
    :try_end_43
    .catchall {:try_start_0 .. :try_end_43} :catchall_44

    .line 473
    :goto_43
    goto :goto_4c

    .line 471
    :catchall_44
    move-exception p0

    .line 472
    const-string v0, "Dravion"

    const-string v1, "applyBackTransition failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 474
    :goto_4c
    return-void
.end method

.method private static applicationNightModeAvailable()Z
    .registers 5

    # Fix89: some ROMs (device log: ColorOS SDK 37) do not expose
    # UiModeManager.get/setApplicationNightMode despite SDK >= 31.
    # Probe once by reflection and cache the result, so activities do
    # not throw/log NoSuchMethodError on every create. When absent,
    # forceNightConfig + theme overlays below remain the mechanism
    # that already works on that device.
    sget v0, Lcom/rrs/dravion/ui/DravionUi;->sAppNightModeState:I
    const/4 v1, 0x1
    if-ne v0, v1, :check_unavailable
    return v1
    :check_unavailable
    const/4 v1, 0x2
    if-ne v0, v1, :probe
    const/4 v0, 0x0
    return v0
    :probe
    :try_probe_start
    const-class v0, Landroid/app/UiModeManager;
    const-string v1, "getApplicationNightMode"
    const/4 v2, 0x0
    new-array v2, v2, [Ljava/lang/Class;
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    const-string v1, "setApplicationNightMode"
    const/4 v2, 0x1
    new-array v2, v2, [Ljava/lang/Class;
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v4, 0x0
    aput-object v3, v2, v4
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    const/4 v0, 0x1
    sput v0, Lcom/rrs/dravion/ui/DravionUi;->sAppNightModeState:I
    return v0
    :try_probe_end
    .catchall {:try_probe_start .. :try_probe_end} :probe_catch
    :probe_catch
    move-exception v0
    const/4 v0, 0x2
    sput v0, Lcom/rrs/dravion/ui/DravionUi;->sAppNightModeState:I
    const/4 v0, 0x0
    return v0
.end method

.method public static syncApplicationNightMode(Landroid/content/Context;)V
    .registers 6

    # Fix66: sync UiModeManager application night mode with the saved
    # theme BEFORE effectiveDark/forceNightConfig read or force any
    # configuration. Stale MODE_NIGHT_NO from a previous Light choice
    # made System render light on a dark phone. Only set when changed
    # (unconditional set can trigger a second recreate / black flash).
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1f
    if-lt v0, v1, :sync_done
    invoke-static {}, Lcom/rrs/dravion/ui/DravionUi;->applicationNightModeAvailable()Z
    move-result v0
    if-eqz v0, :sync_done
    :try_sync_start
    const-string v0, "uimode"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/UiModeManager;
    if-eqz v0, :sync_done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "light"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :sync_not_light
    const/4 v1, 0x1
    goto :sync_value_ready
    :sync_not_light
    const-string v2, "dark"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :sync_system
    const/4 v1, 0x2
    goto :sync_value_ready
    :sync_system
    const/4 v1, 0x0
    :sync_value_ready
    invoke-virtual {v0}, Landroid/app/UiModeManager;->getApplicationNightMode()I
    move-result v2
    if-eq v2, v1, :sync_done
    invoke-virtual {v0, v1}, Landroid/app/UiModeManager;->setApplicationNightMode(I)V
    :try_sync_end
    .catchall {:try_sync_start .. :try_sync_end} :sync_catch
    :sync_done
    return-void
    :sync_catch
    move-exception v0
    instance-of v1, v0, Ljava/lang/NoSuchMethodError;
    if-eqz v1, :sync_log
    const/4 v1, 0x2
    sput v1, Lcom/rrs/dravion/ui/DravionUi;->sAppNightModeState:I
    return-void
    :sync_log
    const-string v1, "Dravion"
    const-string v2, "syncApplicationNightMode failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method public static applyBeforeCreate(Landroid/app/Activity;)V
    .registers 5

    .line 233
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionEngine;->init(Landroid/content/Context;)V

    .line 234
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->migrateLegacy(Landroid/content/Context;)V

    # Fix66: reset stale application night mode first
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->syncApplicationNightMode(Landroid/content/Context;)V

    .line 235
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v0

    .line 236
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_47

    invoke-static {}, Lcom/rrs/dravion/ui/DravionUi;->applicationNightModeAvailable()Z

    move-result v1

    if-eqz v1, :cond_47

    .line 238
    :try_start_18
    const-string v1, "uimode"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/UiModeManager;

    .line 239
    if-eqz v1, :cond_3e

    .line 240
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 241
    const-string v3, "light"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    const/4 v2, 0x1

    goto :goto_3b

    :cond_30
    const-string v3, "dark"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    const/4 v2, 0x2

    goto :goto_3b

    :cond_3a
    # Fix65: system = MODE_NIGHT_AUTO (0), not MODE_NIGHT_CUSTOM (3)
    const/4 v2, 0x0

    .line 242
    :goto_3b
    # Fix43: only set when changed; unconditional set can trigger a
    # second config recreate (black flash).
    invoke-virtual {v1}, Landroid/app/UiModeManager;->getApplicationNightMode()I
    move-result v3
    if-eq v3, v2, :night_mode_done
    invoke-virtual {v1, v2}, Landroid/app/UiModeManager;->setApplicationNightMode(I)V
    :night_mode_done
    :try_end_3e
    .catchall {:try_start_18 .. :try_end_3e} :catchall_3f

    .line 246
    :cond_3e
    goto :goto_47

    .line 244
    :catchall_3f
    move-exception v1

    instance-of v2, v1, Ljava/lang/NoSuchMethodError;

    if-eqz v2, :night_mode_log

    const/4 v2, 0x2

    sput v2, Lcom/rrs/dravion/ui/DravionUi;->sAppNightModeState:I

    goto :cond_47

    :night_mode_log
    .line 245
    const-string v2, "Dravion"

    const-string v3, "setApplicationNightMode failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 248
    :cond_47
    :goto_47
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->forceNightConfig(Landroid/content/Context;Z)V

    .line 249
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyLocale(Landroid/app/Activity;)V

    .line 250
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyOverlays(Landroid/app/Activity;)V

    # Fix34: palette colors are resolved from the activity theme, so
    # any palette cached by the previous activity (old theme/accent
    # overlay) is stale for this one. Drop it; first bind recomputes
    # against this activity's overlays + night configuration.
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAccent;->invalidatePalette()V

    .line 251
    return-void
.end method

.method public static applyAfterCreate(Landroid/app/Activity;)V
    .registers 5

    # Fix65: re-apply overlays AFTER super.onCreate. The AppCompat
    # delegate (follow-system DayNight) runs inside super.onCreate and
    # resets uiMode/configuration; overlays applied only before super
    # could be lost/overridden, so Dark/AMOLED did nothing on device.
    # Applying again here, before any inflation in onCreate, makes the
    # forced Dark/Light/DynamicDark/AMOLED/Accent overlays win.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyOverlays(Landroid/app/Activity;)V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAccent;->invalidatePalette()V
    # Fix127: Diagnostics proof line for accent apply on device.
    :try_accent_log
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Theme applied accent="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " dynamic="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " dark="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " primary=#"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v1
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmooth;->shouldLogTheme(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :try_accent_log_end
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_accent_log_end
    .catchall {:try_accent_log .. :try_accent_log_end} :accent_log_catch
    goto :accent_log_done
    :accent_log_catch
    move-exception v0
    :accent_log_done
    :try_diag_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "theme applied dark="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " dynamic="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " amoled="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Dravion"
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_diag_end
    .catchall {:try_diag_start .. :try_diag_end} :diag_catch
    return-void
    :diag_catch
    move-exception v0
    return-void
.end method

.method public static applyForwardTransition(Landroid/app/Activity;)V
    .registers 3

    # Fix49: motion switch OFF = instant transition
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :motion_on_fwd
    const-string v0, "dr_none"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0, v0}, Landroid/app/Activity;->overridePendingTransition(II)V
    return-void
    :motion_on_fwd

    .line 448
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->animation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 449
    const-string v1, "low"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 450
    const-string v0, "dr_low_in"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const-string v1, "dr_low_out"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    goto :goto_43

    .line 451
    :cond_1c
    const-string v1, "high"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 452
    const-string v0, "dr_high_in"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const-string v1, "dr_high_out"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    goto :goto_43

    .line 454
    :cond_34
    const-string v0, "dr_slide_in"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const-string v1, "dr_slide_out"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->animId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V
    :try_end_43
    .catchall {:try_start_0 .. :try_end_43} :catchall_44

    .line 458
    :goto_43
    goto :goto_4c

    .line 456
    :catchall_44
    move-exception p0

    .line 457
    const-string v0, "Dravion"

    const-string v1, "applyForwardTransition failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 459
    :goto_4c
    return-void
.end method

.method private static applyLocale(Landroid/app/Activity;)V
    .registers 4

    .line 267
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->language(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->localeFor(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    .line 268
    if-nez v0, :cond_b

    return-void

    .line 269
    :cond_b
    invoke-static {v0}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 270
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 271
    new-instance v1, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 272
    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 273
    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->setLayoutDirection(Ljava/util/Locale;)V

    .line 274
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    .line 277
    goto :goto_31

    .line 275
    :catchall_29
    move-exception p0

    .line 276
    const-string v0, "Dravion"

    const-string v1, "applyLocale failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 278
    :goto_31
    return-void
.end method

.method private static applyOverlays(Landroid/app/Activity;)V
    .registers 6

    # Fix141 order: Dark/Light -> Dynamic (if on) -> Accent (only
    # if Dynamic off) -> AMOLED LAST. Accent/Dynamic dark overlays
    # carry tinted drSheet/drCard/drDock surfaces; applied after
    # AMOLED they made sheets greenish/teal-dark and dock style
    # inconsistent in AMOLED (user screenshots). AMOLED overlay
    # sets only surfaces/text, so accent primary/pill/glow stay.
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v0
    # Fix64: forced Dark/Light overlay by saved theme (AppCompat
    # DayNight delegate stayed follow-system; setDefaultNightMode
    # shrunk out, so Dark/AMOLED did nothing on a light system).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "dark"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :theme_not_dark
    const-string v1, "ThemeOverlay.Dravion.Dark"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->applyOverlayByName(Landroid/app/Activity;Ljava/lang/String;)V
    goto :theme_overlay_done
    :theme_not_dark
    const-string v2, "light"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :theme_system
    const-string v1, "ThemeOverlay.Dravion.Light"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->applyOverlayByName(Landroid/app/Activity;Ljava/lang/String;)V
    goto :theme_overlay_done
    :theme_system
    # Fix66: System must not rely on values-night + a config that may
    # have been forced light by the previous manual choice. Apply the
    # Dark/Light overlay explicitly from the phone night mode.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :system_light_overlay
    const-string v1, "ThemeOverlay.Dravion.Dark"
    goto :system_overlay_ready
    :system_light_overlay
    const-string v1, "ThemeOverlay.Dravion.Light"
    :system_overlay_ready
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->applyOverlayByName(Landroid/app/Activity;Ljava/lang/String;)V
    :theme_overlay_done
    if-eqz v0, :after_dynamic
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 0x1f
    if-lt v1, v2, :after_dynamic
    # Fix65: dynamic palette must match effective dark/light, not the
    # (follow-system) configuration, or Dark is overridden by the
    # light dynamic palette and appears to do nothing.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :dynamic_light
    const-string v1, "ThemeOverlay.Dravion.DynamicDark"
    goto :dynamic_ready
    :dynamic_light
    const-string v1, "ThemeOverlay.Dravion.Dynamic"
    :dynamic_ready
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->applyOverlayByName(Landroid/app/Activity;Ljava/lang/String;)V

    :after_dynamic
    if-nez v0, :amoled_last
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->capitalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :accent_light_prefix
    const-string v3, "ThemeOverlay.Dravion.AccentDark."
    goto :accent_prefix_ready
    :accent_light_prefix
    const-string v3, "ThemeOverlay.Dravion.Accent."
    :accent_prefix_ready
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->applyOverlayByName(Landroid/app/Activity;Ljava/lang/String;)V
    :amoled_last
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :done_try
    const-string v1, "ThemeOverlay.Dravion.Amoled"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->applyOverlayByName(Landroid/app/Activity;Ljava/lang/String;)V
    :done_try
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    :done
    return-void

    :catch_0
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "applyOverlays failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method private static applyOverlayByName(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 6

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "style"
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :missing
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object p0
    const/4 v1, 0x1
    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V
    return-void

    :missing
    const-string v0, "Dravion"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string p1, " not found in resources"
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public static capitalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 538
    if-eqz p0, :cond_29

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_29

    .line 539
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 538
    :cond_29
    :goto_29
    const-string p0, ""

    return-object p0
.end method

.method public static color(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 6

    .line 412
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 413
    if-nez p1, :cond_11

    return p2

    .line 415
    :cond_11
    :try_start_11
    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_16

    return p0

    .line 416
    :catchall_16
    move-exception p0

    .line 417
    return p2
.end method

.method public static colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    .registers 7

    # Fix26: custom accent colors are derived at runtime.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->customActive(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :not_custom
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionAccent;->isAccentAttr(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_custom
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionAccent;->customAttrColor(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    return v0
    :not_custom
    .line 388
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 389
    if-nez p1, :cond_8

    const/4 v0, 0x0

    goto :goto_12

    :cond_8
    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 390
    :goto_12
    if-nez v0, :cond_15

    goto :goto_16

    :cond_15
    move p2, v0

    .line 391
    :goto_16
    if-eqz p2, :cond_43

    .line 392
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 393
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p2, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p2

    if-eqz p2, :cond_43

    .line 394
    iget p2, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p2, v1, :cond_37

    iget p2, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p2, v1, :cond_37

    .line 395
    iget p0, v0, Landroid/util/TypedValue;->data:I

    return p0

    .line 397
    :cond_37
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I
    :try_end_39
    .catchall {:try_start_0 .. :try_end_39} :catchall_44

    if-eqz p1, :cond_43

    .line 399
    :try_start_3b
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_41
    .catchall {:try_start_3b .. :try_end_41} :catchall_42

    return p0

    .line 400
    :catchall_42
    move-exception p0

    .line 407
    :cond_43
    goto :goto_5d

    .line 405
    :catchall_44
    move-exception p0

    .line 406
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "colorAttr failed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Dravion"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 408
    :goto_5d
    return p3
.end method

.method public static continueToMain(Landroid/app/Activity;)V
    .registers 3

    .line 512
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/rrs/dravion/ui/DravionUi;->lastPermissionsStart:J

    .line 514
    :try_start_6
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.rrs.dravion.views.TabActivity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 515
    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 516
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 517
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 518
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyForwardTransition(Landroid/app/Activity;)V
    :try_end_1f
    .catchall {:try_start_6 .. :try_end_1f} :catchall_20

    .line 521
    goto :goto_28

    .line 519
    :catchall_20
    move-exception p0

    .line 520
    const-string v0, "Dravion"

    const-string v1, "Could not open TabActivity"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 522
    :goto_28
    return-void
.end method

.method public static dp(Landroid/content/Context;I)I
    .registers 2

    .line 383
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 367
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionUi;->drawableId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 368
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 370
    :cond_8
    :try_start_8
    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_d

    return-object p0

    .line 371
    :catchall_d
    move-exception p0

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Drawable lookup failed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Dravion"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 373
    return-object v1
.end method

.method public static drawableId(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    const-string v0, "drawable"

    invoke-static {p0, v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static dynamic(Landroid/content/Context;)Z
    .registers 5
    # Fix192: Dynamic default OFF on fresh install (default
    # colour #ABFF19 shows); saved choice respected; existing
    # install with no saved key keeps old default ON.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_dynamic"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :no_saved_dynamic
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
    :no_saved_dynamic
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->freshInstall(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :dynamic_off
    const/4 v0, 0x1
    return v0
    :dynamic_off
    const/4 v0, 0x0
    return v0
.end method


.method public static effectiveDark(Landroid/content/Context;)Z
    .registers 6

    # Fix66: system branch must read the PHONE night mode, not the
    # app-process configuration. Resources.getSystem()/activity config
    # reflect the previous application night-mode override (e.g. Light
    # = MODE_NIGHT_NO) and the config wrapContext forced, so System
    # stayed light on a dark phone. UiModeManager.getNightMode() is
    # the system-wide setting: 2=YES dark, 1=NO light, 0=AUTO/3=CUSTOM
    # fall back to the system uiMode (scheduled dark).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "dark"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :not_dark
    const/4 v0, 0x1
    return v0
    :not_dark
    const-string v1, "light"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :system_theme
    const/4 v0, 0x0
    return v0
    :system_theme
    :try_uimode_start
    const-string v0, "uimode"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/UiModeManager;
    if-eqz v0, :fallback_config
    invoke-virtual {v0}, Landroid/app/UiModeManager;->getNightMode()I
    move-result v0
    const/4 v1, 0x2
    if-ne v0, v1, :not_night_yes
    const/4 v0, 0x1
    return v0
    :not_night_yes
    const/4 v1, 0x1
    if-ne v0, v1, :fallback_config
    const/4 v0, 0x0
    return v0
    :try_uimode_end
    .catchall {:try_uimode_start .. :try_uimode_end} :uimode_catch
    goto :fallback_config
    :uimode_catch
    move-exception v0
    :fallback_config
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I
    and-int/lit8 v0, v0, 0x30
    const/16 v1, 0x20
    if-ne v0, v1, :config_light
    const/4 v0, 0x1
    return v0
    :config_light
    const/4 v0, 0x0
    return v0
.end method

.method public static ensureFresh(Landroid/app/Activity;)Z
    .registers 5

    # Fix36: Fix35 resume insets re-request removed (freeze regression).
    .line 338
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 339
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    .line 340
    instance-of v2, v1, Ljava/lang/String;
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_54

    const-string v3, "dr-skin:"

    if-eqz v2, :cond_3b

    :try_start_12
    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->signature(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    .line 342
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 343
    const/4 p0, 0x1

    return p0

    .line 346
    :cond_3b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->signature(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    :try_end_53
    .catchall {:try_start_12 .. :try_end_53} :catchall_54

    .line 350
    :cond_53
    goto :goto_5c

    .line 348
    :catchall_54
    move-exception p0

    .line 349
    const-string v0, "Dravion"

    const-string v1, "ensureFresh failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 351
    :goto_5c
    const/4 p0, 0x0

    return p0
.end method

.method public static font(Landroid/content/Context;ZI)Landroid/graphics/Typeface;
    .registers 5

    .line 423
    const/16 v0, 0x1f4

    const/16 v1, 0x258

    if-eqz p1, :cond_13

    .line 424
    if-lt p2, v1, :cond_b

    const-string p1, "jetbrains_mono_semibold"

    goto :goto_26

    :cond_b
    if-lt p2, v0, :cond_10

    const-string p1, "jetbrains_mono_medium"

    goto :goto_26

    :cond_10
    const-string p1, "jetbrains_mono_regular"

    goto :goto_26

    .line 426
    :cond_13
    const/16 p1, 0x2bc

    if-lt p2, p1, :cond_1a

    const-string p1, "space_grotesk_bold"

    goto :goto_26

    .line 427
    :cond_1a
    if-lt p2, v1, :cond_1f

    const-string p1, "space_grotesk_semibold"

    goto :goto_26

    .line 428
    :cond_1f
    if-lt p2, v0, :cond_24

    const-string p1, "space_grotesk_medium"

    goto :goto_26

    .line 429
    :cond_24
    const-string p1, "space_grotesk_regular"

    .line 431
    :goto_26
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const-string v0, "font"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, p1, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 432
    if-eqz p1, :cond_40

    .line 434
    :try_start_36
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_3e
    .catchall {:try_start_36 .. :try_end_3e} :catchall_3f

    return-object p0

    .line 435
    :catchall_3f
    move-exception p0

    .line 438
    :cond_40
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object p0
.end method

.method private static forceNightConfig(Landroid/content/Context;Z)V
    .registers 4

    .line 255
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 256
    new-instance v0, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 257
    iget v1, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, -0x31

    .line 258
    if-eqz p1, :cond_16

    const/16 p1, 0x20

    goto :goto_18

    :cond_16
    const/16 p1, 0x10

    :goto_18
    or-int/2addr p1, v1

    iput p1, v0, Landroid/content/res/Configuration;->uiMode:I

    .line 259
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    .line 262
    goto :goto_2b

    .line 260
    :catchall_23
    move-exception p0

    .line 261
    const-string p1, "Dravion"

    const-string v0, "forceNightConfig failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 263
    :goto_2b
    return-void
.end method

.method public static grid(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 54
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "dr_grid_density"

    const-string v1, "compact"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static gridColumns(Landroid/content/Context;)I
    .registers 5

    # Fix121 (user-approved Option A): grid smaller, +1 column per
    # density. Fix39 responsive: density base columns on phone portrait
    # (<=480dp), +1 column per extra 110dp width, capped at 12. Guards
    # undefined/0 screenWidthDp.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->grid(Landroid/content/Context;)Ljava/lang/String;    # Fix44: restore invoke removed by Fix43 script (stray move-result crash)
    move-result-object v0
    const-string v1, "large"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    const/4 v2, 0x4
    if-nez v1, :base_ready
    const-string v1, "default"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    const/4 v2, 0x5
    if-nez v1, :base_ready
    # Fix162: compact is 5 columns too (was 6); single-word app
    # names broke across two lines at 6. Large stays 4 (user
    # density choice), default/compact 5 on phone portrait.
    const/4 v2, 0x5
    :base_ready
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    iget p0, p0, Landroid/content/res/Configuration;->screenWidthDp:I
    const/16 v0, 0x1e0
    if-gt p0, v0, :wide
    return v2
    :wide
    sub-int/2addr p0, v0
    const/16 v0, 0x6e
    div-int/2addr p0, v0
    add-int/2addr v2, p0
    const/16 v0, 0xc
    if-le v2, v0, :cap_ok
    move v2, v0
    :cap_ok
    return v2
.end method

.method public static gridLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 105
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->grid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 106
    const-string v1, "large"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "dr_large"

    const-string v1, "Large"

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 107
    :cond_15
    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "dr_default"

    const-string v1, "Default"

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 108
    :cond_26
    const-string v0, "dr_compact"

    const-string v1, "Compact"

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 8

    # Fix58: cached getIdentifier. UI-thread callers (bind/retint/
    # installTouch); plain HashMap is enough. Null-safe: returns 0.
    if-eqz p0, :zero

    if-eqz p1, :zero

    if-nez p2, :go

    :zero
    const/4 v0, 0x0

    return v0

    :go
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/rrs/dravion/ui/DravionUi;->sResIdCache:Ljava/util/HashMap;

    if-eqz v1, :lookup

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :lookup

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :lookup
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    move-object v3, p0

    invoke-virtual {v2, p2, p1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    # Fix161: resId(ctx, type, name). Fix160 tile/filter passed
    # (name, type), getIdentifier returned 0, inflate(0) crashed.
    # If the normal lookup misses, retry swapped so a swapped
    # caller can never hand inflate/setContentView a 0 id again.
    if-nez p0, :cache_put

    invoke-virtual {v2, p1, p2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    :cache_put
    if-eqz v1, :done

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :done
    return p0
.end method

.method public static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    const-string v0, "id"

    invoke-static {p0, v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static isNight(Landroid/content/Context;)Z
    .registers 2

    # Fix66: status/nav icon flags must match the palette actually
    # applied (effectiveDark), not a possibly stale forced config.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result p0
    return p0
.end method

.method public static language(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 70
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "dr_language"

    const-string v1, "system"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static languageLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .line 112
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->language(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 113
    const-string v1, "System Default"

    const-string v2, "dr_system_default"

    if-eqz v0, :cond_34

    const-string v3, "system"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    goto :goto_34

    .line 114
    :cond_13
    const/4 v3, 0x0

    :goto_14
    sget-object v4, Lcom/rrs/dravion/ui/DravionUi;->LANGUAGE_VALUES:[Ljava/lang/String;

    array-length v5, v4

    if-ge v3, v5, :cond_2f

    .line 115
    aget-object v4, v4, v3

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 116
    const/4 p0, 0x1

    if-ne v3, p0, :cond_27

    const-string p0, "English"

    return-object p0

    .line 117
    :cond_27
    sget-object p0, Lcom/rrs/dravion/ui/DravionUi;->LANGUAGE_NAMES:[Ljava/lang/String;

    aget-object p0, p0, v3

    return-object p0

    .line 114
    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 120
    :cond_2f
    invoke-static {p0, v2, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 113
    :cond_34
    :goto_34
    invoke-static {p0, v2, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static localeFor(Ljava/lang/String;)Ljava/util/Locale;
    .registers 5

    .line 172
    const/4 v0, 0x0

    if-eqz p0, :cond_36

    const-string v1, "system"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_36

    .line 173
    :cond_c
    const-string v1, "zh-CN"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    sget-object p0, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;

    return-object p0

    .line 175
    :cond_17
    :try_start_17
    invoke-static {p0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p0
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_1c

    return-object p0

    .line 176
    :catchall_1c
    move-exception v1

    .line 177
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bad locale tag: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "Dravion"

    invoke-static {v2, p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 178
    return-object v0

    .line 172
    :cond_36
    :goto_36
    return-object v0
.end method

.method public static migrateLegacy(Landroid/content/Context;)V
    .registers 13

    .line 143
    const-string v0, "system"

    const-string v1, "appearance_mode"

    const-string v2, "Dravion"

    const-string v3, "dr_theme"

    :try_start_8
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 144
    invoke-interface {v4, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_86

    if-eqz v5, :cond_13

    return-void

    .line 145
    :cond_13
    nop

    .line 147
    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_16
    const-string v7, "androidx.preference.e"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 148
    const-string v8, "a"

    new-array v9, v5, [Ljava/lang/Class;

    const-class v10, Landroid/content/Context;

    const/4 v11, 0x0

    aput-object v10, v9, v11

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v7, v6, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 149
    instance-of v7, p0, Landroid/content/SharedPreferences;

    if-eqz v7, :cond_38

    check-cast p0, Landroid/content/SharedPreferences;
    :try_end_37
    .catchall {:try_start_16 .. :try_end_37} :catchall_39

    move-object v6, p0

    .line 152
    :cond_38
    goto :goto_3f

    .line 150
    :catchall_39
    move-exception p0

    .line 151
    :try_start_3a
    const-string v7, "Legacy preference store not readable"

    invoke-static {v2, v7, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 153
    :goto_3f
    if-nez v6, :cond_42

    return-void

    .line 154
    :cond_42
    invoke-interface {v6, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_51

    const-string p0, "appearance_accent"

    invoke-interface {v6, p0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_51

    return-void

    .line 155
    :cond_51
    invoke-interface {v6, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 156
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 157
    const-string v4, "amoled"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_5f
    .catchall {:try_start_3a .. :try_end_5f} :catchall_86

    const-string v6, "dark"

    if-eqz v4, :cond_6c

    .line 158
    :try_start_63
    invoke-interface {v1, v3, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 159
    const-string p0, "dr_amoled"

    invoke-interface {v1, p0, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_82

    .line 160
    :cond_6c
    const-string v4, "light"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7f

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7b

    goto :goto_7f

    .line 163
    :cond_7b
    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_82

    .line 161
    :cond_7f
    :goto_7f
    invoke-interface {v1, v3, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 165
    :goto_82
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_85
    .catchall {:try_start_63 .. :try_end_85} :catchall_86

    .line 168
    goto :goto_8c

    .line 166
    :catchall_86
    move-exception p0

    .line 167
    const-string v0, "Legacy appearance migration failed"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 169
    :goto_8c
    return-void
.end method




.method public static applyResponsive(Landroid/app/Activity;)V
    .registers 6

    # Fix39 responsive: cap dock width on wide screens (landscape/tablet),
    # centered. Phone portrait (<=600dp) untouched.
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I
    const/16 v1, 0x258
    if-gt v0, v1, :wide
    return-void
    :wide
    const-string v0, "dr_dock"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    if-nez v0, :have_dock_id
    return-void
    :have_dock_id
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-nez v0, :have_dock
    return-void
    :have_dock
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    if-nez v1, :have_params
    return-void
    :have_params
    const/16 v2, 0x230
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
    instance-of v2, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v2, :apply_params
    # Fix118: cast a COPY in v3; v1 must stay LayoutParams for the
    # setLayoutParams merge below (same register-reuse trap as
    # updateDynamic: cast on one path only widens the join type).
    move-object v3, v1
    check-cast v3, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    const/16 v2, 0x51
    iput v2, v3, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->gravity:I
    :apply_params
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method public static onContent(Landroid/app/Activity;)V
    .registers 9

    # Fix24: edge-to-edge (targetSdk 35+) system-bar insets for main screens.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionInsets;->apply(Landroid/app/Activity;)V
    # Fix39 responsive dock cap, isolated.
    :try_responsive_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyResponsive(Landroid/app/Activity;)V
    :try_responsive_end
    .catchall {:try_responsive_start .. :try_responsive_end} :responsive_catch
    goto :responsive_done
    :responsive_catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "applyResponsive failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :responsive_done
    # Fix26: retint lime-base surfaces to the custom accent (no-op otherwise).
    # Fix27: isolated so a retint failure can never break screen setup.
    :try_retint_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->retintActivity(Landroid/app/Activity;)V
    :try_retint_end
    .catchall {:try_retint_start .. :try_retint_end} :retint_catch
    goto :retint_done
    :retint_catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "retintActivity failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :retint_done
    # Fix49: colored shadows + ripples (no-op when switch off)
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->applyActivity(Landroid/app/Activity;)V

    .line 314
    :try_start_0
    # Fix51: status bar matches header (drSheet), nav matches dock (drDock)
    const-string v0, "drWindow"
    const v1, 0x1010031
    const v2, -0xb0a12
    invoke-static {p0, v0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/view/Window;->setStatusBarColor(I)V
    const-string v0, "drWindow"
    const v1, 0x1010031
    const v2, -0xb0a12
    invoke-static {p0, v0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V
    # Fix69: seamless status/nav bars. Edge-to-edge (targetSdk 37)
    # ignores bar colours and the system contrast scrim paints a
    # different shade + line over the page colour. Disable contrast
    # enforcement so drWindow page bg shows through seamlessly;
    # icon light/dark flags below keep icons readable.
    const/4 v0, 0x0
    invoke-virtual {v1, v0}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V
    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    # Fix169: edge-to-edge top. Transparent status bar with the
    # exact page background (drWindow, accent-mapped the same way
    # retintActivity maps surfaces) as the window background, so
    # the page colour continues behind the clock/icons. Header
    # clearance still comes from DravionInsets (real status-bar
    # inset, nothing hardcoded); icon light/dark flags below
    # follow isNight (dark icons in Light, light in Dark/AMOLED).
    # The dr_top_fade view (App List header) gets a soft vertical
    # gradient of that same colour: opaque through the header
    # corner zone, fading to transparent below, no elevation or
    # shadow of its own. v1 (window) is preserved for decor below.
    const-string v0, "drWindow"
    const v2, 0x1010031
    const v3, -0xb0a12
    invoke-static {p0, v0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v0
    const/4 v2, 0x0
    invoke-static {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v0
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct {v2, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V
    const-string v2, "dr_top_fade"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :fade_done_169
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :fade_done_169
    const/4 v3, 0x3
    new-array v7, v3, [I
    const/4 v4, 0x0
    aput v0, v7, v4
    const/4 v4, 0x1
    aput v0, v7, v4
    const v4, 0xffffff
    and-int/2addr v4, v0
    const/4 v5, 0x2
    aput v4, v7, v5
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;
    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;
    invoke-direct {v4, v5, v7}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
    const/4 v3, 0x3
    new-array v3, v3, [F
    const/4 v5, 0x0
    const/4 v6, 0x0
    aput v6, v3, v5
    const/4 v5, 0x1
    const v6, 0x3f000000
    aput v6, v3, v5
    const/4 v5, 0x2
    const v6, 0x3f800000
    aput v6, v3, v5
    invoke-virtual {v4, v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setColors([I[F)V
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setElevation(F)V
    :fade_done_169

    .line 318
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 319
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    .line 320
    nop

    .line 321
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->isNight(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_28

    and-int/lit16 v1, v1, -0x2011

    goto :goto_2a

    .line 322
    :cond_28
    or-int/lit16 v1, v1, 0x2010

    .line 323
    :goto_2a
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 324
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dr-skin:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->signature(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    :try_end_47
    .catchall {:try_start_0 .. :try_end_47} :catchall_48

    .line 327
    goto :goto_50

    .line 325
    :catchall_48
    move-exception p0

    .line 326
    const-string v0, "Dravion"

    const-string v1, "onContent failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 328
    :goto_50
    return-void
.end method



# Fix48: solid sheets, single gentle dim for every sheet/dialog.

# Fix111: single sheet instance + opaque + fully expanded.
# Dismiss any previous sheet/dialog, remember this one, force
# BottomSheetBehavior expanded/skipCollapsed/fitToContents via
# reflection (obfuscated Material class), decor+sheet alpha=1,
# sheet container background = opaque dr_bottom_sheet_bg, dim.
# Fix140: install the slider touch lock (see SeekLock). Safe on
# null; Motion never overwrites SeekBar touch listeners
# (applyOne SeekBar exclusion), so the lock survives styling.
.method public static lockSeek(Landroid/widget/SeekBar;)V
    .locals 1
    if-eqz p0, :done
    :try_start
    new-instance v0, Lcom/rrs/dravion/ui/DravionUi$SeekLock;
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionUi$SeekLock;-><init>()V
    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

# Fix140: requestDisallowInterceptTouchEvent on every ancestor.
.method public static lockSeekParents(Landroid/view/View;Z)V
    .locals 2
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    :loop
    if-eqz v0, :done_try
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    instance-of v1, v0, Landroid/view/View;
    if-eqz v1, :done_try
    check-cast v0, Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    goto :loop
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static guardSheet(Landroid/app/Dialog;)V
    .locals 1
    const/4 v0, 0x0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->guardSheet(Landroid/app/Dialog;Z)V
    return-void
.end method

# Fix160: draggable=true only for the filter sheet (swipe down
# discards pending choices). Every other sheet keeps drag OFF.
.method public static guardSheet(Landroid/app/Dialog;Z)V
    .locals 6
    if-eqz p0, :done
    :try_prev
    sget-object v0, Lcom/rrs/dravion/ui/DravionUi;->sBottomDialog:Ljava/lang/ref/WeakReference;
    if-eqz v0, :prev_done
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Dialog;
    if-eqz v0, :prev_done
    if-eq v0, p0, :prev_done
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z
    move-result v1
    if-eqz v1, :prev_done
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :prev_done
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/rrs/dravion/ui/DravionUi;->sBottomDialog:Ljava/lang/ref/WeakReference;
    :try_end_prev
    .catchall {:try_prev .. :try_end_prev} :prev_catch
    goto :behavior
    :prev_catch
    move-exception v0
    :behavior
    # Fix126: Material is obfuscated, reflection on getBehavior/
    # setDraggable never matched, drag stayed ON on every sheet
    # (filter/confirm/permissions/rate). Direct access instead:
    # dialog = bottomsheet/a, field f = BottomSheetBehavior;
    # behavior fields from styleable attr order in constructor:
    # b=fitToContents(idx5) D=skipCollapsed(idx10)
    # E=draggable(idx3, gated in intercept/nested pre-scroll)
    # B(Z)=setHideable, D(I)=setState. All callers setContentView
    # before guardSheet, so behavior exists; null/instanceof
    # guards + catchall keep opaque/dim fallback if it does not.
    :try_b
    instance-of v0, p0, Lcom/google/android/material/bottomsheet/a;
    if-eqz v0, :b_done
    move-object v0, p0
    check-cast v0, Lcom/google/android/material/bottomsheet/a;
    iget-object v0, v0, Lcom/google/android/material/bottomsheet/a;->f:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    if-eqz v0, :b_done
    const/4 v1, 0x1
    iput-boolean v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->D:Z
    iput-boolean p1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->E:Z
    const/4 v1, 0x1
    iput-boolean v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->b:Z
    invoke-virtual {v0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->B(Z)V
    const/4 v1, 0x3
    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->D(I)V
    :b_done
    :try_end_b
    .catchall {:try_b .. :try_end_b} :b_catch
    goto :opaque
    :b_catch
    move-exception v0
    :opaque
    :try_o
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :o_done
    # Fix112: truly opaque sheet window, no window alpha animation
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/Window;->setWindowAnimations(I)V
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    # Fix114: parents must not clip sheet card shadows
    move-object v5, v0
    check-cast v5, Landroid/view/ViewGroup;
    const/4 v1, 0x0
    invoke-virtual {v5, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V
    invoke-virtual {v5, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V
    const v1, 0x7f0900a2
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :o_done
    const/high16 v1, 0x3f800000
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    move-object v5, v0
    check-cast v5, Landroid/view/ViewGroup;
    const/4 v1, 0x0
    invoke-virtual {v5, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V
    invoke-virtual {v5, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V
    # Fix139: design_bottom_sheet container transparent + no
    # elevation. It previously got dr_bottom_sheet_bg too, so two
    # rounded surfaces stacked and a square/duplicate edge showed
    # behind the sheet corners. Content root is the ONE surface
    # (dr_rate_sheet / permissions root both carry the bg).
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V
    int-to-float v1, v1
    invoke-virtual {v0, v1}, Landroid/view/View;->setElevation(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationZ(F)V
    :o_done
    :try_end_o
    .catchall {:try_o .. :try_end_o} :o_catch
    goto :dim
    :o_catch
    move-exception v0
    :dim
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applySheetDim(Landroid/app/Dialog;)V
    :done
    return-void
.end method

.method public static applySheetDim(Landroid/app/Dialog;)V
    .locals 3
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :done_try
    const v1, 0x3ee66666    # 0.45f Fix112
    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V
    const/4 v1, 0x2    # FLAG_DIM_BEHIND
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "sheet dim failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :done
    return-void
.end method

.method public static showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .locals 5

    # Fix27: never stack bottom dialogs. If a previous one is still
    # showing (e.g. leaked by an exception after show()), dismiss it
    # first so it cannot sit invisible and consume all touches.
    :try_prev_start
    sget-object v0, Lcom/rrs/dravion/ui/DravionUi;->sBottomDialog:Ljava/lang/ref/WeakReference;
    if-eqz v0, :prev_done
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Dialog;
    if-eqz v0, :prev_done
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z
    move-result v1
    if-eqz v1, :prev_done
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :prev_done
    :try_prev_end
    .catchall {:try_prev_start .. :try_prev_end} :prev_catch
    goto :create
    :prev_catch
    move-exception v0
    :create
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
    if-eqz v0, :done
    # If show() throws after the window was added, dismiss before
    # rethrowing: caller toasts, but no modal window is leaked.
    # Fix43: dim before show (no undimmed first frame)
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->applySheetDim(Landroid/app/Dialog;)V
    :try_show_start
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_show_end
    .catchall {:try_show_start .. :try_show_end} :show_catch
    goto :shown
    :show_catch
    move-exception v1
    :try_dismiss_start
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_dismiss_end
    .catchall {:try_dismiss_start .. :try_dismiss_end} :dismiss_catch
    goto :rethrow
    :dismiss_catch
    move-exception v2
    :rethrow
    throw v1
    :shown
    :try_remember_start
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v1, Lcom/rrs/dravion/ui/DravionUi;->sBottomDialog:Ljava/lang/ref/WeakReference;
    :try_remember_end
    .catchall {:try_remember_start .. :try_remember_end} :remember_catch
    goto :style
    :remember_catch
    move-exception v1
    :style
    # Window styling failures must not kill a usable dialog.
    :try_style_start
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :style_done
    const/16 v2, 0x50
    invoke-virtual {v1, v2}, Landroid/view/Window;->setGravity(I)V
    const v2, 0x7f0800b1
    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V
    # Dim set by applySheetDim (0.25 since Fix56).
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-virtual {v1, v2, v3}, Landroid/view/Window;->setLayout(II)V
    :style_done
    :try_style_end
    .catchall {:try_style_start .. :try_style_end} :style_catch
    goto :retint
    :style_catch
    move-exception v1
    const-string v2, "Dravion"
    const-string v3, "bottom dialog styling failed"
    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :retint
    # Retint must never kill or leak the dialog, even if the accent
    # class itself fails to load/verify at this call site.
    :try_retint_start
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->retintDialog(Landroid/app/Dialog;)V
    :try_retint_end
    .catchall {:try_retint_start .. :try_retint_end} :retint_catch
    goto :done
    :retint_catch
    move-exception v1
    const-string v2, "Dravion"
    const-string v3, "bottom dialog retint failed"
    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :done
    # Fix224: title/message/button text explicit readable colour
    # (dialog theme attrs resolved pale-on-pale in light app on a
    # dark phone: Delete/Backup bottom card title + buttons
    # invisible). Immediate + posted (after retint post).
    const/4 v1, 0x1
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->fixDialogText224(Landroid/app/AlertDialog;Z)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->applyDialog(Landroid/app/Dialog;)V
    return-object v0
.end method

# Fix224: bottom-card title/message/button text colour from the
# actual sheet background luminance, not dialog theme attrs (night
# config mismatch made them pale on a pale sheet). Light sheet =
# dark text + darkened accent buttons; dark/AMOLED sheet = pale
# text + lightened accent buttons. Custom content untouched:
# only alertTitle/message entry-name views + dialog buttons.
.method public static fixDialogText224(Landroid/app/AlertDialog;Z)V
    .locals 9
    if-eqz p0, :done224
    :try_start224
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :done224
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done224
    const-string v2, "drSheet"
    const/4 v3, 0x0
    const v4, -0x181225
    invoke-static {v0, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v2
    invoke-static {v2}, Landroid/graphics/Color;->luminance(I)F
    move-result v2
    const v3, 0x3eb33333
    cmpl-float v2, v2, v3
    if-lez v2, :dark_sheet224
    const v5, -0xe8e3ef
    const v6, -0xbbbfc6
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v7
    const v8, -0x1000000
    const v2, 0x3f1eb852
    invoke-static {v7, v8, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v7
    goto :apply224
    :dark_sheet224
    const v5, -0x161020
    const v6, -0x362f44
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v7
    const/4 v8, -0x1
    const v2, 0x3f4ccccd
    invoke-static {v7, v8, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v7
    :apply224
    invoke-static {v0, v1, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->dialogTextWalk224(Landroid/content/Context;Landroid/view/View;II)V
    const/4 v2, -0x1
    invoke-static {p0, v2, v7}, Lcom/rrs/dravion/ui/DravionUi;->dialogButton224(Landroid/app/AlertDialog;II)V
    const/4 v2, -0x2
    invoke-static {p0, v2, v7}, Lcom/rrs/dravion/ui/DravionUi;->dialogButton224(Landroid/app/AlertDialog;II)V
    const/4 v2, -0x3
    invoke-static {p0, v2, v7}, Lcom/rrs/dravion/ui/DravionUi;->dialogButton224(Landroid/app/AlertDialog;II)V
    if-eqz p1, :try_end224
    new-instance v2, Lcom/rrs/dravion/ui/DravionUi$DialogText224;
    invoke-direct {v2, p0}, Lcom/rrs/dravion/ui/DravionUi$DialogText224;-><init>(Landroid/app/AlertDialog;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end224
    .catchall {:try_start224 .. :try_end224} :catch224
    return-void
    :catch224
    move-exception v0
    :done224
    return-void
.end method

.method private static dialogButton224(Landroid/app/AlertDialog;II)V
    .locals 2
    :try_start224
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;
    move-result-object v0
    if-eqz v0, :try_end224
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V
    const v1, 0x3f800000
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAlpha(F)V
    :try_end224
    .catchall {:try_start224 .. :try_end224} :catch224
    return-void
    :catch224
    move-exception v0
    return-void
.end method

.method private static dialogTextWalk224(Landroid/content/Context;Landroid/view/View;II)V
    .locals 6
    if-eqz p1, :done224
    :try_start224
    instance-of v0, p1, Landroid/widget/TextView;
    if-eqz v0, :check_group224
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v0
    const/4 v1, -0x1
    if-eq v0, v1, :check_group224
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "alertTitle"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_message224
    move-object v1, p1
    check-cast v1, Landroid/widget/TextView;
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextColor(I)V
    # Fix225: bottom-card head (alertTitle) bold, app bold font +
    # BOLD style so fallback DEFAULT bhi bold rahe. Message normal.
    const/4 v2, 0x0
    const/16 v3, 0x2bc
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->font(Landroid/content/Context;ZI)Landroid/graphics/Typeface;
    move-result-object v2
    const/4 v3, 0x1
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    const v1, 0x3f800000
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V
    goto :check_group224
    :check_message224
    const-string v1, "message"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_group224
    move-object v1, p1
    check-cast v1, Landroid/widget/TextView;
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextColor(I)V
    const v1, 0x3f800000
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V
    :check_group224
    instance-of v0, p1, Landroid/view/ViewGroup;
    if-eqz v0, :try_end224
    move-object v0, p1
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    const/4 v2, 0x0
    :child_loop224
    if-ge v2, v1, :try_end224
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-static {p0, v3, p2, p3}, Lcom/rrs/dravion/ui/DravionUi;->dialogTextWalk224(Landroid/content/Context;Landroid/view/View;II)V
    add-int/lit8 v2, v2, 0x1
    goto :child_loop224
    :try_end224
    .catchall {:try_start224 .. :try_end224} :catch224
    return-void
    :catch224
    move-exception v0
    :done224
    return-void
.end method

.method public static permissionsReady(Landroid/content/Context;)Z
    .registers 3

    # Fix100 first-run gate: Shizuku writer plus at least one
    # detection permission. Usage Access and Accessibility are each
    # optional individually; neither alone blocks Continue if the
    # other is granted. Existing ready users (Usage + Shizuku) stay ready.
    # Fix191: writer is Modify OR Shizuku OR paired Wireless;
    # Modify alone cannot write peak/min (Fix190), so a shell
    # writer (Shizuku/Wireless) is needed for reliable rates.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :not_ready

    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->isGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :ready

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v0

    return v0

    :ready
    const/4 v0, 0x1

    return v0

    :not_ready
    const/4 v0, 0x0

    return v0
.end method

.method public static openPermissionsIfNeeded(Landroid/app/Activity;)V
    .registers 7

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v5

    const-string v1, "dr_perm_page_seen"
    const/4 v2, 0x0
    invoke-interface {v5, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0

    if-eqz v0, :should_show
    return-void

    :should_show
    const/4 v2, 0x1
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 493
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 494
    sget-wide v2, Lcom/rrs/dravion/ui/DravionUi;->lastPermissionsStart:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v2, v2, v4

    const-string v3, "Dravion"

    if-gez v2, :cond_16

    .line 495
    const-string p0, "Permissions launch skipped by loop guard"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    return-void

    .line 498
    :cond_16
    sput-wide v0, Lcom/rrs/dravion/ui/DravionUi;->lastPermissionsStart:J

    .line 500
    :try_start_18
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.rrs.dravion.views.PermissionsActivity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 501
    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 502
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "dr_perm_page_seen"

    const/4 v4, 0x1

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 503
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyForwardTransition(Landroid/app/Activity;)V
    :try_end_2e
    .catchall {:try_start_18 .. :try_end_2e} :catchall_2f

    .line 506
    goto :goto_35

    .line 504
    :catchall_2f
    move-exception p0

    .line 505
    const-string v0, "Could not open PermissionsActivity"

    invoke-static {v3, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 507
    :goto_35
    return-void
.end method

.method public static requestNotificationPermissionIfNeeded(Landroid/app/Activity;)V
    .registers 6

    # Fix24: normal runtime POST_NOTIFICATIONS dialog once on first start.
    # No Settings redirect here; the Permissions page button remains the
    # user-tapped fallback after a denial. Flag prevents nagging.
    if-eqz p0, :done
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z
    move-result v0
    if-nez v0, :done
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z
    move-result v0
    if-nez v0, :done
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x21
    if-lt v0, v1, :done
    const-string v0, "android.permission.POST_NOTIFICATIONS"
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_notification_prompted"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-nez v3, :done
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const/4 v3, 0x1
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    const/4 v1, 0x1
    new-array v1, v1, [Ljava/lang/String;
    const/4 v2, 0x0
    aput-object v0, v1, v2
    const/16 v2, 0x6c1
    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :done
    return-void
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 46
    const-string v0, "dravion_ui"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static applyPillElevation(Landroid/view/View;Z)V
    .registers 8

    # Fix65: selected segment/chip pill accent shadow, same levels
    # as DravionMotion tiles, respecting Animations & effects +
    # Shadow intensity. Unselected pills are flat.
    if-eqz p0, :done
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz p1, :flat_pill
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :flat_pill
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->shadowLevel(Landroid/content/Context;)I
    move-result v1
    if-eqz v1, :flat_pill
    const/4 v2, 0x4
    const/4 v3, 0x1
    if-eq v1, v3, :elev_ready
    const/16 v2, 0x8
    const/4 v3, 0x2
    if-eq v1, v3, :elev_ready
    const/16 v2, 0xa
    :elev_ready
    # Fix67: same theme-aware dark shadow as tiles/cards.
    move v4, v1
    invoke-static {v0, v2, v1}, Lcom/rrs/dravion/ui/DravionMotion;->themedElevationDp(Landroid/content/Context;II)I
    move-result v2
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {p0, v1}, Landroid/view/View;->setElevation(F)V
    const/high16 v2, 0x3f000000
    mul-float/2addr v2, v1
    invoke-virtual {p0, v2}, Landroid/view/View;->setTranslationZ(F)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v1
    invoke-static {v0, v1, v4}, Lcom/rrs/dravion/ui/DravionMotion;->shadowColor(Landroid/content/Context;II)I
    move-result v1
    invoke-virtual {p0, v1}, Landroid/view/View;->setOutlineAmbientShadowColor(I)V
    invoke-virtual {p0, v1}, Landroid/view/View;->setOutlineSpotShadowColor(I)V
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v1, :done
    const/4 v1, 0x1
    invoke-virtual {p0, v1}, Landroid/view/View;->setClipToOutline(Z)V
    goto :done
    :flat_pill
    const/4 v1, 0x0
    int-to-float v1, v1
    invoke-virtual {p0, v1}, Landroid/view/View;->setElevation(F)V
    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationZ(F)V
    :done
    return-void
.end method

.method public static select([Landroid/widget/TextView;I)V
    .registers 6

    const/4 v0, 0x0
    move v1, v0
    :goto_2
    array-length v2, p0
    if-ge v1, v2, :cond_14
    aget-object v2, p0, v1
    if-eqz v2, :cond_11
    if-ne v1, p1, :cond_d
    const/4 v3, 0x1
    goto :goto_e
    :cond_d
    move v3, v0
    :goto_e
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSelected(Z)V
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->applyPillElevation(Landroid/view/View;Z)V
    :cond_11
    add-int/lit8 v1, v1, 0x1
    goto :goto_2
    :cond_14
    if-ltz p1, :select_done
    array-length v2, p0
    if-ge p1, v2, :select_done
    aget-object v2, p0, p1
    if-eqz v2, :select_done
    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static {v3, v2}, Lcom/rrs/dravion/ui/DravionMotion;->pop(Landroid/content/Context;Landroid/view/View;)V
    :select_done
    return-void
.end method

.method public static setContentView(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 5

    .line 378
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 379
    if-eqz p1, :cond_13

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    .line 380
    :cond_13
    return-void
.end method

.method public static setLanguage(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 8

    .line 211
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dr_language"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 212
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionUi;->localeFor(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p1

    .line 213
    if-eqz p1, :cond_1a

    invoke-static {p1}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 214
    :cond_1a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_5b

    .line 216
    :try_start_20
    const-string v0, "locale"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 217
    if-eqz v0, :cond_52

    .line 218
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_31

    invoke-static {}, Landroid/os/LocaleList;->getEmptyLocaleList()Landroid/os/LocaleList;

    move-result-object p1

    goto :goto_3b

    :cond_31
    new-instance v3, Landroid/os/LocaleList;

    new-array v4, v2, [Ljava/util/Locale;

    aput-object p1, v4, v1

    invoke-direct {v3, v4}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    move-object p1, v3

    .line 219
    :goto_3b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setApplicationLocales"

    new-array v2, v2, [Ljava/lang/Class;

    const-class v5, Landroid/os/LocaleList;

    aput-object v5, v2, v1

    invoke-virtual {v3, v4, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_52
    .catchall {:try_start_20 .. :try_end_52} :catchall_53

    .line 223
    :cond_52
    goto :goto_5b

    .line 221
    :catchall_53
    move-exception p1

    .line 222
    const-string v0, "Dravion"

    const-string v1, "LocaleManager.setApplicationLocales failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 225
    :cond_5b
    :goto_5b
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 226
    return-void
.end method

.method public static signature(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->grid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->animation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->language(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # Fix34: effective dark state, so a System-mode system dark
    # toggle changes the signature (theme string stays "system")
    # and ensureFresh recreates on resume.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->rawCustom(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->shadowLevel(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->rippleEnabled(Landroid/content/Context;)Z
    move-result v2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static startActivity(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 5

    .line 478
    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 479
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 480
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 481
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyForwardTransition(Landroid/app/Activity;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 485
    goto :goto_4d

    .line 482
    :catchall_10
    move-exception v0

    .line 483
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startActivity failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Dravion"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 484
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dr_open_fail"

    const-string v2, "Could not open screen: "

    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 486
    :goto_4d
    return-void
.end method

.method public static str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 86
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 87
    if-eqz v0, :cond_17

    .line 88
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_18

    .line 89
    if-eqz p0, :cond_17

    return-object p0

    .line 93
    :cond_17
    goto :goto_31

    .line 91
    :catchall_18
    move-exception p0

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "String lookup failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Dravion"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 94
    :goto_31
    return-object p2
.end method

.method public static theme(Landroid/content/Context;)Ljava/lang/String;
    .registers 5
    # Fix192: Light theme default on fresh install; saved choice
    # respected; existing install with no saved key keeps System.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_theme"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :no_saved_theme
    const-string v2, "system"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :no_saved_theme
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->freshInstall(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :system_theme
    const-string v0, "light"
    return-object v0
    :system_theme
    const-string v0, "system"
    return-object v0
.end method

.method public static themeLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 98
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 99
    const-string v1, "dark"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "dr_dark"

    const-string v1, "Dark"

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 100
    :cond_15
    const-string v1, "system"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "dr_theme_system"

    const-string v1, "System"

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 101
    :cond_26
    const-string v0, "dr_light"

    const-string v1, "Light"

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 526
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 528
    goto :goto_a

    .line 527
    :catchall_9
    move-exception p0

    .line 529
    :goto_a
    return-void
.end method

.method public static wrapContext(Landroid/content/Context;)Landroid/content/Context;
    .registers 6

    .line 185
    :try_start_0
    # Fix66: sync before forcing uiMode into the wrapped configuration
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->syncApplicationNightMode(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->migrateLegacy(Landroid/content/Context;)V

    .line 186
    new-instance v0, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 187
    nop

    .line 188
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->language(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->localeFor(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    .line 189
    const/4 v2, 0x1

    if-eqz v1, :cond_27

    .line 190
    invoke-static {v1}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 191
    invoke-virtual {v0, v1}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 192
    invoke-virtual {v0, v1}, Landroid/content/res/Configuration;->setLayoutDirection(Ljava/util/Locale;)V

    .line 193
    move v1, v2

    goto :goto_28

    .line 189
    :cond_27
    const/4 v1, 0x0

    .line 195
    :goto_28
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v3

    .line 196
    iget v4, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v4, v4, -0x31

    .line 197
    if-eqz v3, :cond_35

    const/16 v3, 0x20

    goto :goto_37

    :cond_35
    const/16 v3, 0x10

    :goto_37
    or-int/2addr v3, v4

    .line 198
    iget v4, v0, Landroid/content/res/Configuration;->uiMode:I

    if-eq v3, v4, :cond_3f

    .line 199
    iput v3, v0, Landroid/content/res/Configuration;->uiMode:I

    .line 200
    goto :goto_40

    .line 198
    :cond_3f
    move v2, v1

    .line 202
    :goto_40
    if-nez v2, :cond_43

    return-object p0

    .line 203
    :cond_43
    invoke-virtual {p0, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0
    :try_end_47
    .catchall {:try_start_0 .. :try_end_47} :catchall_48

    return-object p0

    .line 204
    :catchall_48
    move-exception v0

    .line 205
    const-string v1, "Dravion"

    const-string v2, "attachBaseContext locale/theme wrap failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 206
    return-object p0
.end method
