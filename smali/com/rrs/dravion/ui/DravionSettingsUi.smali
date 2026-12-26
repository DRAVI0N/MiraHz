.class public final Lcom/rrs/dravion/ui/DravionSettingsUi;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# Fix89: guard so programmatic switch updates do not re-trigger writes.
.field private static sShowRateUpdating:Z

.field private static sStuckToastShown:Z

# direct methods
.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Ljava/lang/String;)I
    .registers 2

    .line 21
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 2

    .line 21
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->toggleEngine(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 1

    .line 21
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/app/Activity;)V
    .registers 1

    .line 21
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateDynamic(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 21
    invoke-static/range {p0 .. p5}, Lcom/rrs/dravion/ui/DravionSettingsUi;->chooseList(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)V
    .registers 3

    .line 21
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->filter(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Landroid/app/Activity;)V
    .registers 1

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->showReset(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$700(Landroid/app/Activity;I)V
    .registers 2

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->confirmReset(Landroid/app/Activity;I)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;I)V
    .registers 2

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->doReset(Landroid/app/Activity;I)V

    return-void
.end method

.method private static appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 6

    .line 27
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "androidx.preference.e"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 28
    const-string v2, "a"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    aput-object v4, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 29
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 30
    instance-of v2, v1, Landroid/content/SharedPreferences;

    if-eqz v2, :cond_24

    check-cast v1, Landroid/content/SharedPreferences;
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_25

    return-object v1

    .line 32
    :cond_24
    goto :goto_26

    .line 31
    :catchall_25
    move-exception v1

    .line 33
    :goto_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_preferences"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static bind(Landroid/app/Activity;Landroid/view/View;)V
    .registers 8

    .line 67
    const-string v0, "dr_settings_version"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 68
    const/4 v1, 0x0

    if-eqz v0, :cond_47

    .line 69
    const-string v2, "0.5.11"

    .line 71
    :try_start_11
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 72
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v4, :cond_23

    iget-object v2, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_24

    .line 74
    :cond_23
    goto :goto_25

    .line 73
    :catchall_24
    move-exception v3

    .line 75
    :goto_25
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dr_config_engine"

    const-string v5, "MiraHz Configuration"

    invoke-static {p0, v4, v5}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u2022 v"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    :cond_47
    const-string v0, "dr_row_appearance"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 79
    if-eqz v0, :cond_5b

    .line 80
    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$1;

    invoke-direct {v2, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_5b
    const-string v0, "dr_row_battery"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 108
    if-eqz v0, :cond_83

    .line 109
    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$3;

    invoke-direct {v2, p1, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$3;-><init>(Landroid/view/View;Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    :cond_83
    const-string v0, "dr_row_permissions"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 122
    if-eqz v0, :cond_97

    .line 123
    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$4;

    invoke-direct {v2, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$4;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "dr_row_reset"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_97

    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$14;

    invoke-direct {v2, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$14;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "dr_row_diagnostics"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :cond_97
    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$16;
    invoke-direct {v2, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$16;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "dr_row_backup"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :cond_97
    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$16;
    const-string v3, "backup"
    invoke-direct {v2, p0, v3}, Lcom/rrs/dravion/ui/DravionSettingsUi$16;-><init>(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "dr_row_schedules"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :cond_97
    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$16;
    const-string v3, "rules"
    invoke-direct {v2, p0, v3}, Lcom/rrs/dravion/ui/DravionSettingsUi$16;-><init>(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    :cond_97
    .line 142
    const-string v0, "dr_battery_switch"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 143
    if-eqz v0, :cond_d0

    .line 144
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "batteryEnabled"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 145
    new-instance v1, Lcom/rrs/dravion/ui/DravionSettingsUi$6;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const-string v2, "dr_battery_row"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v2
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :cond_d0
    new-instance v3, Lcom/rrs/dravion/ui/DravionSettingsUi$15;
    invoke-direct {v3, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi$15;-><init>(Landroid/widget/Switch;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    # Fix89: Show refresh rate overlay toggle. Initial state from the
    # persisted choice, then an async SurfaceFlinger query (Shizuku
    # authorized only) corrects it to the actual overlay state.
    const-string v0, "dr_show_rate_switch"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Switch;
    if-eqz v0, :cond_d0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "dr_show_refresh_rate"
    const/4 v1, 0x0
    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V
    new-instance v1, Lcom/rrs/dravion/ui/DravionSettingsUi$17;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$17;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    const-string v2, "dr_show_rate_row"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v2
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :show_rate_query
    new-instance v3, Lcom/rrs/dravion/ui/DravionSettingsUi$15;
    invoke-direct {v3, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi$15;-><init>(Landroid/widget/Switch;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :show_rate_query
    const/4 v1, 0x2
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->requestShowRate(Landroid/app/Activity;Landroid/widget/Switch;I)V
    # Fix204: Developer show_refresh_rate direct route (Modify
    # system settings putInt, no shell). Shell write did not turn
    # it on on ColorOS; direct write + readback is the phone check,
    # honest toast if ColorOS ignores the key.
    const-string v0, "dr_dev_rate_switch"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Switch;
    if-eqz v0, :dev_rate_bind_done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->devShowRateOn(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V
    new-instance v1, Lcom/rrs/dravion/ui/DravionSettingsUi$DevRateClick;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$DevRateClick;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    const-string v2, "dr_dev_rate_row"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v2
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :dev_rate_bind_done
    new-instance v3, Lcom/rrs/dravion/ui/DravionSettingsUi$15;
    invoke-direct {v3, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi$15;-><init>(Landroid/widget/Switch;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :dev_rate_bind_done

    .line 154
    :cond_d0
    # Fix94: overlay size/colour sliders (independent of switch row).
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->bindOverlaySliders(Landroid/app/Activity;Landroid/view/View;)V
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionBootStart;->bindSettings(Landroid/app/Activity;Landroid/view/View;)V
    # Fix214: Modify/Wireless rows moved to Permissions page
    # (Writing engine section); no Settings rows to bind.
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionAnimScale;->bind(Landroid/app/Activity;Landroid/view/View;)V
    const-string v0, "dr_overlay_engine_row"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :overlay_engine_bind_done
    new-instance v1, Lcom/rrs/dravion/ui/DravionSettingsUi$22;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$22;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :overlay_engine_bind_done
    const-string v0, "dr_battery_level_row"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 155
    if-eqz v0, :cond_e4

    .line 156
    new-instance v1, Lcom/rrs/dravion/ui/DravionSettingsUi$7;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    :cond_e4
    const-string v0, "dr_refresh_mode_row"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 166
    if-eqz v0, :cond_f8

    .line 167
    new-instance v1, Lcom/rrs/dravion/ui/DravionSettingsUi$8;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$8;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    :cond_f8
    const-string v0, "dr_settings_search"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 177
    if-eqz v0, :cond_10e

    .line 178
    new-instance v1, Lcom/rrs/dravion/ui/DravionSettingsUi$9;

    invoke-direct {v1, p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi$9;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 193
    :cond_10e
    if-nez v0, :cond_113

    const-string v0, ""

    goto :goto_11b

    :cond_113
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_11b
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->filter(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)V

    .line 194
    return-void
.end method

.method private static chooseList(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 270
    invoke-static {p0, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->stringArray(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 271
    invoke-static {p0, p3}, Lcom/rrs/dravion/ui/DravionSettingsUi;->stringArray(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 272
    array-length v0, p2

    if-eqz v0, :cond_4b

    array-length v0, p3

    if-nez v0, :cond_f

    goto :goto_4b

    .line 273
    :cond_f
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p4, p5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 274
    nop

    .line 275
    const/4 v0, 0x0

    move v1, v0

    :goto_1a
    array-length v2, p3

    if-ge v1, v2, :cond_2b

    .line 276
    aget-object v2, p3, v1

    invoke-virtual {v2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 277
    nop

    .line 278
    move v0, v1

    goto :goto_2b

    .line 275
    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 281
    :cond_2b
    :goto_2b
    # Fix28: sheet picker instead of AlertDialog single-choice (see
    # DravionRatePicker). Same title/labels/checked/listener.
    :try_sheet_start
    new-instance p5, Lcom/rrs/dravion/ui/DravionSettingsUi$10;
    invoke-direct {p5, p3, p0, p4}, Lcom/rrs/dravion/ui/DravionSettingsUi$10;-><init>([Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {p0, p1, p2, v0, p5}, Lcom/rrs/dravion/ui/DravionRatePicker;->show(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)V
    :try_sheet_end
    .catchall {:try_sheet_start .. :try_sheet_end} :sheet_catch
    goto :sheet_done
    :sheet_catch
    move-exception p5
    const-string p1, "settings option sheet"
    invoke-static {p0, p1, p5}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :sheet_done
    .line 295
    return-void

    .line 272
    :cond_4b
    :goto_4b
    return-void
.end method

.method private static filterRow(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8
    invoke-static {p0, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-static {p3, p4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->has(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v1
    if-eqz v0, :done
    if-eqz v1, :hide
    const/4 v2, 0x0
    goto :set
    :hide
    const/16 v2, 0x8
    :set
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
    :done
    return v1
.end method

.method private static syncCard(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z
    .registers 9
    invoke-static {p0, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const/4 v5, 0x0
    if-eqz v0, :done
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :set
    check-cast v0, Landroid/view/ViewGroup;
    const/4 v1, 0x0
    :loop
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
    if-ge v1, v2, :set
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual {v3}, Landroid/view/View;->getId()I
    move-result v4
    if-lez v4, :next
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I
    move-result v4
    if-nez v4, :next
    const/4 v5, 0x1
    :next
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :set
    if-eqz v5, :hide
    const/4 v1, 0x0
    goto :apply
    :hide
    const/16 v1, 0x8
    :apply
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    invoke-static {p1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->fixDividers(Landroid/view/View;Ljava/lang/String;)V
    :done
    return v5
.end method

.method private static setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    .registers 6
    invoke-static {p0, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    if-eqz p3, :hide
    const/4 v1, 0x0
    goto :set
    :hide
    const/16 v1, 0x8
    :set
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :done
    return-void
.end method

.method private static filter(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)V
    .registers 15
    move-object v10, p0
    move-object v11, p1
    if-nez p2, :norm
    const-string p2, ""
    goto :ready
    :norm
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p2
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p2
    :ready
    # Fix157: grouped sections Engine/Battery/Automation/Appearance/Refresh overlay/Animation/Data.
    # Every row filtered by its own keywords; a card and its section
    # label show only when a row inside them matches.
    const-string v0, "dr_engine_card"
    const-string v1, "active engine switch usage accessibility detection writing modify wireless shizuku permission writes rates battery notification"
    invoke-static {v10, v11, v0, v1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->filterRow(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v9
    const/16 v0, 0x15
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "dr_refresh_mode_row"
    const/16 v2, 0x0
    aput-object v1, v0, v2
    const-string v1, "dr_row_permissions"
    const/16 v2, 0x1
    aput-object v1, v0, v2
    const-string v1, "dr_row_schedules"
    const/16 v2, 0x2
    aput-object v1, v0, v2
    const-string v1, "dr_row_battery"
    const/16 v2, 0x3
    aput-object v1, v0, v2
    const-string v1, "dr_battery_row"
    const/16 v2, 0x4
    aput-object v1, v0, v2
    const-string v1, "dr_battery_level_row"
    const/16 v2, 0x5
    aput-object v1, v0, v2
    const-string v1, "dr_row_appearance"
    const/16 v2, 0x6
    aput-object v1, v0, v2
    const-string v1, "dr_show_rate_row"
    const/16 v2, 0x7
    aput-object v1, v0, v2
    const-string v1, "dr_overlay_engine_row"
    const/16 v2, 0x8
    aput-object v1, v0, v2
    const-string v1, "dr_overlay_size_row"
    const/16 v2, 0x9
    aput-object v1, v0, v2
    const-string v1, "dr_overlay_accent_row"
    const/16 v2, 0xa
    aput-object v1, v0, v2
    const-string v1, "dr_overlay_color_row"
    const/16 v2, 0xb
    aput-object v1, v0, v2
    const-string v1, "dr_row_backup"
    const/16 v2, 0xc
    aput-object v1, v0, v2
    const-string v1, "dr_row_diagnostics"
    const/16 v2, 0xd
    aput-object v1, v0, v2
    const-string v1, "dr_row_reset"
    const/16 v2, 0xe
    aput-object v1, v0, v2
    const-string v1, "dr_overlay_pill_row"
    const/16 v2, 0xf
    aput-object v1, v0, v2
    const-string v1, "dr_overlay_opacity_row"
    const/16 v2, 0x10
    aput-object v1, v0, v2
    const-string v1, "dr_overlay_hz_color_row"
    const/16 v2, 0x11
    aput-object v1, v0, v2
    const-string v1, "dr_overlay_idle_dim_row"
    const/16 v2, 0x12
    aput-object v1, v0, v2
    const-string v1, "dr_touch_row"
    const/16 v2, 0x13
    aput-object v1, v0, v2
    const-string v1, "dr_boot_autostart_row"
    const/16 v2, 0x14
    aput-object v1, v0, v2
    move-object v7, v0
    const/16 v0, 0x15
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "refresh method override auto aosp forced engine"
    const/16 v2, 0x0
    aput-object v1, v0, v2
    const-string v1, "permissions usage access shizuku accessibility modify system settings wireless debugging pairing overlay notification engine detection writing"
    const/16 v2, 0x1
    aput-object v1, v0, v2
    const-string v1, "schedule schedules night power saver battery saver rule time automation"
    const/16 v2, 0x2
    aput-object v1, v0, v2
    const-string v1, "battery refresh threshold limit method automation"
    const/16 v2, 0x3
    aput-object v1, v0, v2
    const-string v1, "battery limit threshold 60hz automation"
    const/16 v2, 0x4
    aput-object v1, v0, v2
    const-string v1, "battery threshold level percent automation"
    const/16 v2, 0x5
    aput-object v1, v0, v2
    const-string v1, "appearance theme light dark system grid density compact default large animation amoled dynamic colors language accent color colour motion shadow ripple haptic vibration effects switch display"
    const/16 v2, 0x6
    aput-object v1, v0, v2
    const-string v1, "show refresh rate overlay hz developer options display"
    const/16 v2, 0x7
    aput-object v1, v0, v2
    const-string v1, "overlay engine panel live estimate auto surfaceflinger latency shizuku hz display"
    const/16 v2, 0x8
    aput-object v1, v0, v2
    const-string v1, "overlay size slider text font sp preview display"
    const/16 v2, 0x9
    aput-object v1, v0, v2
    const-string v1, "overlay accent switch use color colour display"
    const/16 v2, 0xa
    aput-object v1, v0, v2
    const-string v1, "overlay colour color slider hue text font sp preview display"
    const/16 v2, 0xb
    aput-object v1, v0, v2
    const-string v1, "backup restore save load file export import settings data about"
    const/16 v2, 0xc
    aput-object v1, v0, v2
    const-string v1, "diagnostics log foreground engine error hz refresh data about"
    const/16 v2, 0xd
    aput-object v1, v0, v2
    const-string v1, "reset values applications categories clear default auto data about"
    const/16 v2, 0xe
    aput-object v1, v0, v2
    const-string v1, "overlay pill background drag move hz display"
    const/16 v2, 0xf
    aput-object v1, v0, v2
    const-string v1, "overlay opacity transparent alpha slider hz display"
    const/16 v2, 0x10
    aput-object v1, v0, v2
    const-string v1, "overlay colour color by refresh rate hz display"
    const/16 v2, 0x11
    aput-object v1, v0, v2
    const-string v1, "overlay dim idle fade hz display"
    const/16 v2, 0x12
    aput-object v1, v0, v2
    const-string v1, "touch adaptive idle ltpo scroll rate automation"
    const/16 v2, 0x13
    aput-object v1, v0, v2
    const-string v1, "start after restart boot autostart background reboot engine"
    const/16 v2, 0x14
    aput-object v1, v0, v2
    move-object v8, v0
    const/4 v5, 0x0
    :loop
    const/16 v0, 0x15
    if-ge v5, v0, :cards
    aget-object v0, v7, v5
    aget-object v1, v8, v5
    invoke-static {v10, v11, v0, v1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->filterRow(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :cards
    const-string v0, "dr_dev_rate_row"
    const-string v1, "developer refresh rate show_refresh_rate system modify settings hz display overlay"
    invoke-static {v10, v11, v0, v1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->filterRow(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v6
    or-int/2addr v9, v6
    # Fix158: Show refresh rate OFF -> neeche ke 8 overlay options
    # hidden, search me bhi (filterRow upar query se dikha sakta tha).
    # Rows array indices 8-11 aur 15-18 overlay wale hain. Switch
    # checked hi sach hai (async result applyShowRateUi se aata hai,
    # wahan refilter hota hai). Settings/prefs untouched, yaad rehte.
    const-string v0, "dr_show_rate_switch"
    invoke-static {v10, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :overlay_gate_done
    check-cast v0, Landroid/widget/Switch;
    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z
    move-result v0
    if-nez v0, :overlay_gate_done
    const/4 v5, 0x0
    :gate_loop
    const/16 v0, 0x14
    if-ge v5, v0, :overlay_gate_done
    const/16 v0, 0x8
    if-lt v5, v0, :gate_next
    const/16 v0, 0xc
    if-lt v5, v0, :gate_hide
    const/16 v0, 0xf
    if-lt v5, v0, :gate_next
    const/16 v0, 0x13
    if-ge v5, v0, :gate_next
    :gate_hide
    aget-object v0, v7, v5
    invoke-static {v10, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :gate_next
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :gate_next
    add-int/lit8 v5, v5, 0x1
    goto :gate_loop
    :overlay_gate_done
    const-string v0, "dr_engine_rows_card"
    invoke-static {v10, v11, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->syncCard(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z
    move-result v0
    or-int/2addr v9, v0
    const-string v0, "dr_engine_label"
    invoke-static {v10, v11, v0, v9}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    const-string v0, "dr_battery_card"
    invoke-static {v10, v11, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->syncCard(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z
    move-result v6
    const-string v0, "dr_battery_label"
    invoke-static {v10, v11, v0, v6}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    or-int/2addr v9, v6
    const-string v0, "dr_automation_card"
    invoke-static {v10, v11, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->syncCard(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z
    move-result v6
    const-string v0, "dr_automation_label"
    invoke-static {v10, v11, v0, v6}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    or-int/2addr v9, v6
    const-string v0, "dr_appearance_card"
    invoke-static {v10, v11, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->syncCard(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z
    move-result v6
    const-string v0, "dr_appearance_label"
    invoke-static {v10, v11, v0, v6}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    or-int/2addr v9, v6
    const-string v0, "dr_display_card"
    invoke-static {v10, v11, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->syncCard(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z
    move-result v6
    const-string v0, "dr_display_label"
    invoke-static {v10, v11, v0, v6}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    or-int/2addr v9, v6
    const-string v0, "dr_rows_card"
    invoke-static {v10, v11, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->syncCard(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Z
    move-result v6
    const-string v0, "dr_data_label"
    invoke-static {v10, v11, v0, v6}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    or-int/2addr v9, v6
    # Fix156: Animation card + label join search (was always visible).
    const-string v0, "dr_anim_card"
    const-string v1, "animation scale window transition animator speed simple advanced preset shizuku wireless"
    invoke-static {v10, v11, v0, v1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->filterRow(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v6
    const-string v0, "dr_anim_label"
    invoke-static {v10, v11, v0, v6}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    or-int/2addr v9, v6
    invoke-virtual {p2}, Ljava/lang/String;->length()I
    move-result v4
    if-eqz v4, :show_version
    const/4 v5, 0x0
    goto :version
    :show_version
    const/4 v5, 0x1
    :version
    const-string v0, "dr_settings_version"
    invoke-static {v10, v11, v0, v5}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    const/4 v5, 0x0
    if-eqz v4, :empty
    if-nez v9, :empty
    const/4 v5, 0x1
    :empty
    const-string v0, "dr_settings_empty"
    invoke-static {v10, v11, v0, v5}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setVis(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;Z)V
    return-void
.end method

.method private static fixDividers(Landroid/view/View;Ljava/lang/String;)V
    .registers 8
    # Hide divider Views in a card unless a visible row is on both
    # sides (settings search left stray divider lines). Fix75: run
    # for the battery card too, not only the rows card.
    if-eqz p0, :done
    move-object v0, p1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static {v1, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p0
    if-eqz p0, :done
    instance-of v0, p0, Landroid/view/ViewGroup;
    if-eqz v0, :done
    check-cast p0, Landroid/view/ViewGroup;
    const/4 v0, 0x0
    const/4 v1, 0x0
    const/4 v2, 0x0
    :loop
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v3
    if-ge v0, v3, :done
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual {v3}, Landroid/view/View;->getId()I
    move-result v4
    if-gtz v4, :row_child
    # divider: hide for now, remember it
    const/16 v4, 0x8
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V
    move-object v2, v3
    goto :next
    :row_child
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I
    move-result v4
    if-nez v4, :next
    if-eqz v1, :seen_row
    if-eqz v2, :seen_row
    const/4 v4, 0x0
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V
    :seen_row
    const/4 v1, 0x1
    const/4 v2, 0x0
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    return-void
.end method

.method private static has(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 298
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method private static id(Landroid/app/Activity;Ljava/lang/String;)I
    .registers 2

    .line 37
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static open(Landroid/app/Activity;)V
    .registers 3

    .line 41
    const-string v0, "dravion_settings"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->setContentView(Landroid/app/Activity;Ljava/lang/String;)V

    .line 42
    const-string v0, "dr_settings_root"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 43
    if-eqz v0, :cond_19

    .line 44
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->bind(Landroid/app/Activity;Landroid/view/View;)V

    .line 45
    const-string v1, "dr-settings-bound"

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 47
    :cond_19
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->onContent(Landroid/app/Activity;)V

    .line 48
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateDynamic(Landroid/app/Activity;)V

    .line 49
    return-void
.end method

.method public static bindPage(Landroid/app/Activity;Landroid/view/View;)V
    .registers 4

    if-eqz p0, :done
    if-eqz p1, :done

    const-string v0, "dr-settings-bound"
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->bind(Landroid/app/Activity;Landroid/view/View;)V
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    new-instance v0, Lcom/rrs/dravion/ui/DravionSettingsUi$11;
    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$11;-><init>(Landroid/app/Activity;)V
    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :done
    return-void
.end method

.method public static refreshInline(Landroid/app/Activity;)V
    .registers 1

    if-eqz p0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->applyPending(Landroid/content/Context;)Z
    # Fix115: recheck actual engine on every resume; sync polling/
    # notification to it (mode-change guarded), then refresh pill.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateDynamic(Landroid/app/Activity;)V
    :done
    return-void
.end method

.method public static refresh(Landroid/app/Activity;)V
    .registers 4

    .line 52
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->ensureFresh(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 53
    :cond_7
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->applyPending(Landroid/content/Context;)Z

    const-string v0, "dr_settings_root"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 54
    if-nez v0, :cond_17

    .line 55
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->open(Landroid/app/Activity;)V

    .line 56
    return-void

    .line 58
    :cond_17
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "dr-settings-bound"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    .line 59
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->bind(Landroid/app/Activity;Landroid/view/View;)V

    .line 60
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 62
    :cond_29
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateDynamic(Landroid/app/Activity;)V

    .line 63
    return-void
.end method

.method private static stringArray(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    .line 259
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "array"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 260
    const/4 v0, 0x0

    if-nez p1, :cond_14

    new-array p0, v0, [Ljava/lang/String;

    return-object p0

    .line 262
    :cond_14
    :try_start_14
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0
    :try_end_1c
    .catchall {:try_start_14 .. :try_end_1c} :catchall_1d

    return-object p0

    .line 263
    :catchall_1d
    move-exception p0

    .line 264
    new-array p0, v0, [Ljava/lang/String;

    return-object p0
.end method


.method private static showReset(Landroid/app/Activity;)V
    .registers 7
    # Fix106: Reset values uses THE one shared sheet XML via
    # DravionRatePicker (dr_rate_sheet + dr_rate_option_row),
    # same style as rate sheet. Checked=-1: no row preselected.
    if-eqz p0, :done
    :try_start
    const v0, 0x7f1000c7
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x2
    new-array v1, v1, [Ljava/lang/CharSequence;
    const v2, 0x7f1000c8
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    aput-object v2, v1, v3
    const v2, 0x7f1000c9
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x1
    aput-object v2, v1, v3
    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$12;
    invoke-direct {v2, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$12;-><init>(Landroid/app/Activity;)V
    const/4 v3, -0x1
    invoke-static {p0, v0, v1, v3, v2}, Lcom/rrs/dravion/ui/DravionRatePicker;->show(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const-string v1, "reset values dialog"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :done
    return-void
.end method


.method private static confirmReset(Landroid/app/Activity;I)V
    .registers 8
    # Fix106: confirm on THE one shared sheet XML (showConfirm).
    if-eqz p0, :done
    :try_start
    const v0, 0x7f1000c7
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x1
    new-array v1, v1, [Ljava/lang/Object;
    if-nez p1, :categories
    const v2, 0x7f1000c8
    goto :have_label
    :categories
    const v2, 0x7f1000c9
    :have_label
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    aput-object v2, v1, v3
    const v2, 0x7f1000ca
    invoke-virtual {p0, v2, v1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    const v2, 0x7f100055
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Lcom/rrs/dravion/ui/DravionSettingsUi$13;
    invoke-direct {v3, p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi$13;-><init>(Landroid/app/Activity;I)V
    invoke-static {p0, v0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionRateSheet;->showConfirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const-string v1, "reset confirm dialog"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :done
    return-void
.end method


.method private static doReset(Landroid/app/Activity;I)V
    .registers 5

    if-eqz p0, :done

    :try_start
    if-nez p1, :categories

    const-string v0, "user_preferences"

    goto :have_file

    :categories
    const-string v0, "categories_preferences"

    :have_file
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "dr_values_reset"
    const-string v1, "Values reset"
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V

    # Refresh every page/pill from the cleared prefs.
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    const-string v1, "reset values"

    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    :done
    return-void
.end method

.method private static toggleEngine(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 2

    # Fix214: Detection pill opens the same popup sheet as
    # Writing engine (was tap-to-toggle).
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->showDetectionSheet(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method

.method private static updateDynamic(Landroid/app/Activity;)V
    .registers 12
    # Fix122: save Activity in v10 (p0 gets reused as TextView later)
    move-object v10, p0

    # Fix184: Modify system settings status refresh (return from
    # the system page lands here through refresh/refreshInline).
    # Fix214: moved rows refresh on Permissions page instead.

    .line 219
    const-string v0, "dr_settings_root"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 220
    if-nez v0, :cond_d

    return-void

    .line 222
    :cond_d
    const-string v1, "dr_engine_pill"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 223
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateEngine(Landroid/app/Activity;Landroid/widget/TextView;)V

    # Fix118: overlay value in v3, NOT v1. v1 is the engine pill
    # (TextView) and the Fix43 block below binds its click listener.
    # Reusing v1 here merged View (null path, cast skipped) with
    # TextView at :overlay_engine_value_done -> VerifyError, whole
    # class rejected, launch crash (Fix117 phone log).
    const-string v3, "dr_overlay_engine_value"
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v3
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :overlay_engine_value_done
    check-cast v3, Landroid/widget/TextView;
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayEngineLabel(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :overlay_engine_value_done

    # Fix43: Active Engine pill was decorative; bind existing toggle.
    if-eqz v1, :engine_pill_done
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setClickable(Z)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setFocusable(Z)V
    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$5;
    invoke-direct {v2, p0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi$5;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :engine_pill_done
    # Fix197: Writing engine card under Detection engine card.
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->bind(Landroid/app/Activity;Landroid/view/View;)V

    .line 225
    const-string v1, "dr_appearance_summary"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 226
    const-string v2, " \u00b7 "

    if-eqz v1, :cond_58

    .line 227
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->themeLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 228
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->gridLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->languageLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 227
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 231
    :cond_58
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "batteryEnabled"

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 232
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v5, "batteryLevel"

    const-string v6, "15"

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 233
    const-string v5, "dr_battery_summary"

    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 234
    const-string v6, "%"

    if-eqz v5, :cond_af

    .line 235
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dr_battery_limit_on"

    const-string v9, "Battery limit on"

    invoke-static {p0, v8, v9}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 236
    const-string v7, "dr_battery_limit_off"

    const-string v8, "Battery limit off"

    invoke-static {p0, v7, v8}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 237
    if-eqz v1, :cond_ab

    goto :goto_ac

    :cond_ab
    move-object v2, v7

    :goto_ac
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    :cond_af
    const-string v2, "dr_battery_switch"

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Switch;

    .line 240
    if-eqz v2, :cond_c6

    invoke-virtual {v2}, Landroid/widget/Switch;->isChecked()Z

    move-result v5

    if-eq v5, v1, :cond_c6

    invoke-virtual {v2, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 241
    :cond_c6
    const-string v1, "dr_battery_level_value"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 242
    if-eqz v1, :cond_e8

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    :cond_e8
    const-string v1, "override_values"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->stringArray(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 245
    const-string v2, "override_entries"

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->stringArray(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 246
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v5, "overrideRefreshMode"

    const-string v6, "AUTO"

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    # Fix101: keep saved value; entry label may become Auto (Forced on ColorOS).
    move-object v7, v3

    .line 247
    nop

    .line 248
    nop

    :goto_102
    array-length v5, v1

    if-ge v4, v5, :cond_116

    array-length v5, v2

    if-ge v4, v5, :cond_116

    .line 249
    aget-object v5, v1, v4

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_113

    .line 250
    aget-object v3, v2, v4

    .line 251
    goto :goto_116

    .line 248
    :cond_113
    add-int/lit8 v4, v4, 0x1

    goto :goto_102

    .line 254
    :cond_116
    :goto_116
    invoke-static {v3, v7}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->displayLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "dr_refresh_mode_value"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 255
    if-eqz p0, :cond_127

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    :cond_127
    # Fix122: Touch Adaptive row + Smart Session card refresh.
    invoke-static {v10}, Lcom/rrs/dravion/ui/DravionSmart;->bindSettings(Landroid/app/Activity;)V
    return-void
.end method

.method private static updateEngine(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 6

    if-eqz p1, :cond_9
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->effectiveEngine(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    if-eqz v1, :set_text
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :toast_check
    :set_text
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :toast_check
    # Fix133: toast at most once per process while stuck (old code
    # toasted on every pill text change, and the pill flips
    # Accessibility<->Usage on each open: toast spam in video).
    # Re-arms only when the stuck state clears. Only when the
    # user actually selected the Accessibility engine; the saved
    # preference is never overwritten by the fallback.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityStuck(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :stuck
    const/4 v1, 0x0
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionSettingsUi;->sStuckToastShown:Z
    goto :cond_9
    :stuck
    # Fix187: Usage+Modify mode me Shizuku retry toast nahi.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :toast_go
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :toast_go
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z
    move-result v1
    if-nez v1, :toast_go
    goto :cond_9
    :toast_go
    sget-boolean v1, Lcom/rrs/dravion/ui/DravionSettingsUi;->sStuckToastShown:Z
    if-nez v1, :cond_9
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "accessibility"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_9
    const/4 v1, 0x1
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionSettingsUi;->sStuckToastShown:Z
    const-string v1, "dr_engine_stuck_toast"
    const-string v2, "Accessibility is enabled but not running. MiraHz is retrying via Shizuku; if it stays, toggle MiraHz Accessibility off and on in Accessibility settings."
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :cond_9
    return-void
.end method

.method public static devShowRateOn(Landroid/content/Context;)Z
    .registers 5
    const/4 v0, 0x0
    if-eqz p0, :dev_rate_done
    :try_dev_read
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "show_refresh_rate"
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
    if-eqz v1, :dev_rate_done
    const/4 v0, 0x1
    :try_dev_read_end
    .catch Ljava/lang/Throwable; {:try_dev_read .. :try_dev_read_end} :dev_read_catch
    goto :dev_rate_done
    :dev_read_catch
    move-exception v1
    const/4 v0, 0x0
    :dev_rate_done
    return v0
.end method

.method public static setDevShowRate(Landroid/app/Activity;Landroid/widget/Switch;Z)V
    .registers 11
    if-eqz p0, :dev_set_done
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :dev_can_write
    const-string v0, "Permission needed: Modify system settings"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    if-eqz p1, :dev_set_done
    xor-int/lit8 v0, p2, 0x1
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V
    return-void
    :dev_can_write
    :try_dev_write
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "show_refresh_rate"
    invoke-static {v1, v2, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    move-result v3
    const/4 v4, -0x1
    invoke-static {v1, v2, v4}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v4
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Developer show_refresh_rate direct Modify write put="
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, " value="
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, " readback="
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    if-ne v4, p2, :dev_mismatch
    if-eqz p2, :dev_off_ok
    const-string v0, "Developer show_refresh_rate written (1). If no system number appears, ColorOS ignores this key; MiraHz overlay still works"
    goto :dev_toast
    :dev_off_ok
    const-string v0, "Developer show_refresh_rate written (0)"
    goto :dev_toast
    :dev_mismatch
    const-string v0, "Developer show_refresh_rate write did not stick. See Diagnostics"
    if-eqz p1, :dev_toast
    xor-int/lit8 v3, p2, 0x1
    invoke-virtual {p1, v3}, Landroid/widget/Switch;->setChecked(Z)V
    :dev_toast
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_dev_write_end
    .catch Ljava/lang/Throwable; {:try_dev_write .. :try_dev_write_end} :dev_write_catch
    goto :dev_set_done
    :dev_write_catch
    move-exception v0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const-string v0, "Developer show_refresh_rate write failed. See Diagnostics"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    if-eqz p1, :dev_set_done
    xor-int/lit8 v0, p2, 0x1
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V
    :dev_set_done
    return-void
.end method

.method public static requestShowRate(Landroid/app/Activity;Landroid/widget/Switch;I)V
    .registers 6
    # value: 0=off, 1=on, 2=query current SurfaceFlinger state.
    if-eqz p0, :done
    if-eqz p1, :done
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionSettingsUi;->sShowRateUpdating:Z
    if-nez v0, :done
    if-nez p2, :not_off
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->stop(Landroid/content/Context;)V
    :not_off
    const/4 v0, 0x2
    if-ne p2, v0, :check_shizuku
    sget-boolean v0, Lcom/rrs/dravion/services/DravionRateOverlayService;->running:Z
    if-eqz v0, :check_shizuku
    const/4 v0, 0x1
    const/4 v1, 0x0
    invoke-static {p0, p1, v0, v1, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->applyShowRateUi(Landroid/app/Activity;Landroid/widget/Switch;ZLjava/lang/String;Z)V
    return-void
    :check_shizuku
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->hasPermission()Z
    move-result v0
    if-nez v0, :authorized
    const/4 v0, 0x2
    if-eq p2, v0, :query_unauthorized
    if-nez p2, :on_unauthorized
    # Off: own overlay already stopped above; persist off, success.
    const/4 v0, 0x0
    const/4 v1, 0x1
    invoke-static {p0, p1, p2, v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->applyShowRateUi(Landroid/app/Activity;Landroid/widget/Switch;ZLjava/lang/String;Z)V
    return-void
    :on_unauthorized
    const-string v0, "Shizuku is not authorized"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->fallbackShowRate(Landroid/app/Activity;Landroid/widget/Switch;Ljava/lang/String;)V
    return-void
    :query_unauthorized
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_show_refresh_rate"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :done
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->start(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    const/4 v0, 0x1
    const/4 v1, 0x0
    invoke-static {p0, p1, v0, v1, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->applyShowRateUi(Landroid/app/Activity;Landroid/widget/Switch;ZLjava/lang/String;Z)V
    return-void
    # Revert the switch and say exactly why. No su fallback.
    const/4 v0, 0x1
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSettingsUi;->sShowRateUpdating:Z
    xor-int/lit8 v0, p2, 0x1
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSettingsUi;->sShowRateUpdating:Z
    const-string v0, "Show refresh rate failed: Shizuku is not authorized"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
    :authorized
    new-instance v0, Lcom/rrs/dravion/ui/DravionSettingsUi$18;
    invoke-direct {v0, p0, p1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi$18;-><init>(Landroid/app/Activity;Landroid/widget/Switch;I)V
    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runTask(Ljava/lang/Runnable;)V
    :done
    return-void
.end method

.method private static showRateSuccess(Ljava/lang/String;)Z
    .registers 4
    # Capture is "rc\nstdout\nstderr". rc=0 is not enough: ColorOS denies
    # SurfaceFlinger transact 1034 to shell with rc=0 and stdout
    # Parcel(Error: 0xffffffffffffffff "Operation not permitted").
    # Treating that as success made a denied query read as OFF and
    # persist OFF over the saved choice. Reject Parcel errors outright
    # so query/write denial takes the restore/fallback paths instead.
    if-eqz p0, :bad
    const-string v0, "0\n"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :bad
    const-string v0, "Parcel(Error"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :bad
    const-string v0, "Operation not permitted"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :bad
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

.method private static showRateChecked(Ljava/lang/String;)Z
    .registers 3
    # Query reply Parcel: boolean true is a non-zero int word.
    if-eqz p0, :bad
    const-string v0, "00000001"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

.method private static showRateFailure(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Show refresh rate failed: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    if-nez p0, :have
    const-string p0, "Shizuku is not authorized"
    :have
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v1
    const/16 v2, 0xb4
    if-le v1, v2, :append
    const/4 v1, 0x0
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    :append
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static handleShowRateResult(Landroid/app/Activity;Landroid/widget/Switch;ILjava/lang/String;Ljava/lang/String;)V
    .registers 11
    # Runs on the ShizukuShell worker. p2: 0/1 write, 2 query.
    # p3: write capture, p4: query capture.
    const/4 v3, 0x2
    if-ne p2, v3, :write
    invoke-static {p4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->showRateSuccess(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :query_ok
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v3
    const-string v4, "dr_show_refresh_rate"
    const/4 v5, 0x0
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :done
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->start(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :done
    const/4 v3, 0x1
    const/4 v4, 0x0
    const/4 v5, 0x1
    goto :post
    :query_ok
    invoke-static {p4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->showRateChecked(Ljava/lang/String;)Z
    move-result v3
    const/4 v4, 0x0
    const/4 v5, 0x1
    goto :post
    :write
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionSettingsUi;->showRateSuccess(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :write_failed
    invoke-static {p4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->showRateSuccess(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :query_failed
    invoke-static {p4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->showRateChecked(Ljava/lang/String;)Z
    move-result v3
    if-ne v3, p2, :mismatch
    move v3, p2
    const/4 v4, 0x0
    const/4 v5, 0x1
    goto :post
    :write_failed
    move-object v3, p3
    goto :maybe_fallback
    :query_failed
    move-object v3, p4
    goto :maybe_fallback
    :mismatch
    move-object v3, p4
    :maybe_fallback
    if-nez p2, :fallback_on
    # Off: own overlay already stopped; SF denial does not matter.
    const/4 v3, 0x0
    const/4 v4, 0x0
    const/4 v5, 0x1
    goto :post
    :fallback_on
    invoke-static {p0, p1, v3}, Lcom/rrs/dravion/ui/DravionSettingsUi;->fallbackShowRate(Landroid/app/Activity;Landroid/widget/Switch;Ljava/lang/String;)V
    return-void
    :fail
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionSettingsUi;->showRateFailure(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    xor-int/lit8 v3, p2, 0x1
    const/4 v5, 0x0
    :post
    move-object v1, p0
    move-object v2, p1
    new-instance v0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;
    invoke-direct/range {v0 .. v5}, Lcom/rrs/dravion/ui/DravionSettingsUi$19;-><init>(Landroid/app/Activity;Landroid/widget/Switch;ZLjava/lang/String;Z)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :done
    return-void
.end method

.method public static fallbackShowRate(Landroid/app/Activity;Landroid/widget/Switch;Ljava/lang/String;)V
    .registers 12
    # SurfaceFlinger denied/unavailable: use Dravion own overlay.
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->canDraw(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :need_permission
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->start(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :need_permission
    # Fix155: own overlay is the normal path (no SF transact is
    # attempted), so do not claim "denied" on every toggle. Say it
    # once, clearly, then stay quiet.
    const/4 v2, 0x1
    const/4 v3, 0x0
    :ov_try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v5
    const-string v6, "dr_overlay_toast_shown"
    const/4 v7, 0x0
    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v7
    if-nez v7, :toast_done
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v5
    const/4 v7, 0x1
    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v5
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V
    const-string v3, "MiraHz overlay on. Drag it to move it"
    :toast_done
    :ov_try_end
    .catch Ljava/lang/Throwable; {:ov_try_start .. :ov_try_end} :ov_catch
    goto :toast_after
    :ov_catch
    move-exception v5
    :toast_after
    const/4 v4, 0x1
    goto :post
    :need_permission
    :try_start
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "package:"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :guide_done
    :catch
    move-exception v0
    :guide_done
    const/4 v2, 0x0
    const-string v3, "Allow MiraHz to display over other apps, then turn Show refresh rate on again"
    # persist=0: a denied/unavailable overlay must never overwrite the
    # saved choice with OFF; the switch reverts, the preference stays.
    const/4 v4, 0x0
    :post
    # incoming v2=checked v3=message v4=persist
    move v5, v4
    move-object v4, v3
    move v3, v2
    move-object v2, p1
    move-object v1, p0
    new-instance v0, Lcom/rrs/dravion/ui/DravionSettingsUi$19;
    invoke-direct/range {v0 .. v5}, Lcom/rrs/dravion/ui/DravionSettingsUi$19;-><init>(Landroid/app/Activity;Landroid/widget/Switch;ZLjava/lang/String;Z)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public static applyShowRateUi(Landroid/app/Activity;Landroid/widget/Switch;ZLjava/lang/String;Z)V
    .registers 9
    if-eqz p0, :done
    if-eqz p1, :done
    const/4 v0, 0x1
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSettingsUi;->sShowRateUpdating:Z
    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setChecked(Z)V
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSettingsUi;->sShowRateUpdating:Z
    if-eqz p4, :toast
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_show_refresh_rate"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :toast
    if-eqz p3, :refilter
    invoke-static {p0, p3}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :refilter
    # Fix158: final switch state ke hisaab se overlay options
    # hide/show, current search query ka bhi dhyaan (filter gate).
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    const-string v1, "dr_settings_search"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    const-string v2, ""
    if-eqz v1, :do_filter
    check-cast v1, Landroid/widget/EditText;
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    if-eqz v1, :do_filter
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    :do_filter
    invoke-static {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->filter(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)V
    :done
    return-void
.end method

# Fix94: overlay size (8..32sp, default 12) and colour hue
# (-1 = follow theme, else 0..359) sliders. Persisted in dravion_ui
# prefs, included in backup/restore, applied live by the overlay
# service tick (theme key includes size+hue) and by the Settings
# preview below. Shadow is auto: dark shadow behind light text,
# light shadow behind dark text, so transparent text stays readable.
# Fix116: overlay engine panel (default) / live / auto, dravion_ui
# prefs, backup included. Auto label shows active engine written
# by the overlay service to dr_overlay_active.
.method public static overlayEngine(Landroid/content/Context;)Ljava/lang/String;
    .registers 4
    const-string v0, "panel"
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_overlay_engine"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :validate
    :catch
    move-exception v1
    const-string v0, "panel"
    :validate
    const-string v1, "live"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done
    const-string v1, "auto"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done
    const-string v0, "panel"
    :done
    return-object v0
.end method

.method public static overlayEngineLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 5
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayEngine(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "live"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_auto
    const-string v0, "Live estimate"
    return-object v0
    :check_auto
    const-string v1, "auto"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :panel
    const-string v0, "panel"
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_overlay_active"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :auto_label
    :catch
    move-exception v1
    :auto_label
    const-string v1, "live"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :auto_panel
    const-string v0, "Auto (Live estimate)"
    return-object v0
    :auto_panel
    const-string v0, "Auto (Panel mode)"
    return-object v0
    :panel
    const-string v0, "Panel mode"
    return-object v0
.end method

.method public static chooseOverlayEngine(Landroid/app/Activity;)V
    .registers 7
    if-eqz p0, :done
    const/4 v0, 0x3
    new-array v0, v0, [Ljava/lang/CharSequence;
    const/4 v1, 0x0
    const-string v2, "Panel mode (Shizuku)"
    aput-object v2, v0, v1
    const/4 v1, 0x1
    const-string v2, "Live estimate (~)"
    aput-object v2, v0, v1
    const/4 v1, 0x2
    const-string v2, "Auto (Panel, fallback Live)"
    aput-object v2, v0, v1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayEngine(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    const-string v3, "live"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :check_auto
    const/4 v2, 0x1
    goto :show
    :check_auto
    const-string v3, "auto"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :show
    const/4 v2, 0x2
    :show
    new-instance v3, Lcom/rrs/dravion/ui/DravionSettingsUi$23;
    invoke-direct {v3, p0}, Lcom/rrs/dravion/ui/DravionSettingsUi$23;-><init>(Landroid/app/Activity;)V
    const-string v1, "Overlay engine"
    :try_start
    invoke-static {p0, v1, v0, v2, v3}, Lcom/rrs/dravion/ui/DravionRatePicker;->show(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const-string v1, "overlay engine sheet"
    invoke-static {p0, v1, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :done
    return-void
.end method

.method public static setOverlayEngine(Landroid/app/Activity;I)V
    .registers 5
    if-ltz p1, :done
    const/4 v0, 0x2
    if-gt p1, v0, :done
    const-string v0, "panel"
    if-eqz p1, :save
    const/4 v1, 0x1
    if-ne p1, v1, :auto
    const-string v0, "live"
    goto :save
    :auto
    const-string v0, "auto"
    :save
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_overlay_engine"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :update
    :catch
    move-exception v0
    :update
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateDynamic(Landroid/app/Activity;)V
    if-eqz p1, :panel219
    const/4 v0, 0x1
    if-ne p1, v0, :auto219
    const-string v0, "Live estimate applied"
    goto :engine_pill219
    :auto219
    const-string v0, "Auto overlay applied"
    goto :engine_pill219
    :panel219
    const-string v0, "Panel mode applied"
    :engine_pill219
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :done
    return-void
.end method

.method public static overlaySize(Landroid/content/Context;)I
    .registers 4
    const/16 v0, 0xc
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_overlay_text_sp"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :clamp
    :catch
    move-exception v1
    const/16 v0, 0xc
    :clamp
    const/16 v1, 0x8
    if-ge v0, v1, :max
    move v0, v1
    :max
    const/16 v1, 0x20
    if-le v0, v1, :done
    move v0, v1
    :done
    return v0
.end method

.method public static overlayHue(Landroid/content/Context;)I
    .registers 4
    const/4 v0, -0x1
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_overlay_hue"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :clamp
    :catch
    move-exception v1
    const/4 v0, -0x1
    :clamp
    if-gez v0, :max
    const/4 v0, -0x1
    goto :done
    :max
    const/16 v1, 0x167
    if-le v0, v1, :done
    move v0, v1
    :done
    return v0
.end method

.method public static overlayAccent(Landroid/content/Context;)Z
    .registers 4
    const/4 v0, 0x0
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_overlay_accent"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/4 v0, 0x0
    :done
    return v0
.end method


# Fix155 overlay options: pill background (default on), opacity
# 30..100 (default 100), colour by Hz (default off), dim when
# idle (default on). All in dravion_ui prefs, backup included,
# applied live by the overlay tick theme key + alpha.
.method public static overlayBool(Landroid/content/Context;Ljava/lang/String;Z)Z
    .registers 5
    move v0, p2
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    move v0, p2
    :done
    return v0
.end method

.method public static overlayPill(Landroid/content/Context;)Z
    .registers 4
    const-string v0, "dr_overlay_pill"
    const/4 v1, 0x1
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayBool(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public static overlayHzColor(Landroid/content/Context;)Z
    .registers 4
    const-string v0, "dr_overlay_hz_color"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayBool(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public static overlayIdleDim(Landroid/content/Context;)Z
    .registers 4
    const-string v0, "dr_overlay_idle_dim"
    const/4 v1, 0x1
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayBool(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public static overlayOpacity(Landroid/content/Context;)I
    .registers 4
    const/16 v0, 0x64
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_overlay_opacity"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :clamp
    :catch
    move-exception v1
    const/16 v0, 0x64
    :clamp
    const/16 v1, 0x1e
    if-ge v0, v1, :max
    move v0, v1
    :max
    const/16 v1, 0x64
    if-le v0, v1, :done
    move v0, v1
    :done
    return v0
.end method

.method public static onOverlayToggle(Landroid/app/Activity;Landroid/view/View;IZ)V
    .registers 8
    # kind: 0 pill, 1 colour-by-Hz, 2 dim-when-idle
    if-eqz p0, :done
    const-string v0, "dr_overlay_pill"
    if-eqz p2, :save
    const/4 v1, 0x1
    if-ne p2, v1, :idle_key
    const-string v0, "dr_overlay_hz_color"
    goto :save
    :idle_key
    const-string v0, "dr_overlay_idle_dim"
    :save
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1, v0, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :preview
    :catch
    move-exception v1
    :preview
    if-eqz p1, :pill219
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateOverlayPreview(Landroid/app/Activity;Landroid/view/View;)V
    :pill219
    if-eqz p2, :pill_pill219
    const/4 v0, 0x1
    if-ne p2, v0, :pill_idle219
    const-string v0, "Overlay colour by Hz"
    goto :pill_show219
    :pill_idle219
    const-string v0, "Overlay dim when idle"
    goto :pill_show219
    :pill_pill219
    const-string v0, "Overlay pill background"
    :pill_show219
    invoke-static {p0, v0, p3}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    :done
    return-void
.end method

.method private static bindOverlaySwitch(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;ZI)V
    .registers 9
    :try_start
    invoke-static {p0, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Switch;
    if-eqz v0, :done
    invoke-virtual {v0, p3}, Landroid/widget/Switch;->setChecked(Z)V
    new-instance v1, Lcom/rrs/dravion/ui/DravionSettingsUi$24;
    invoke-direct {v1, p0, p1, p4}, Lcom/rrs/dravion/ui/DravionSettingsUi$24;-><init>(Landroid/app/Activity;Landroid/view/View;I)V
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static overlayTextColor(Landroid/content/Context;I)I
    .registers 7
    # Fix96: accent switch wins over hue slider. Callers pass a
    # themed context (activity / overlay wrapper) so preset, custom
    # and Dynamic accent all resolve live via DravionAccent.primary.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayAccent(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :hue_check
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    return v0
    :hue_check
    # p1 = theme colour fallback (colorOnSurface). Hue -1 keeps it.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayHue(Landroid/content/Context;)I
    move-result v0
    if-gez v0, :hue
    return p1
    :hue
    const/4 v1, 0x3
    new-array v1, v1, [F
    int-to-float v2, v0
    const/4 v3, 0x0
    aput v2, v1, v3
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :light
    const v2, 0x3f0ccccd
    const/high16 v3, 0x3f800000
    goto :sat_done
    :light
    const v2, 0x3f59999a
    const v3, 0x3f3851ec
    :sat_done
    const/4 v4, 0x1
    aput v2, v1, v4
    const/4 v4, 0x2
    aput v3, v1, v4
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I
    move-result v0
    return v0
.end method

.method public static overlayShadowColor(I)I
    .registers 6
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I
    move-result v0
    int-to-float v0, v0
    const v1, 0x3e991687
    mul-float/2addr v0, v1
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I
    move-result v1
    int-to-float v1, v1
    const v2, 0x3f1645a2
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I
    move-result v1
    int-to-float v1, v1
    const v2, 0x3de978d5
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    const/high16 v1, 0x437f0000
    div-float/2addr v0, v1
    const v1, 0x3f19999a
    cmpg-float v2, v0, v1
    if-lez v2, :light_shadow
    const v0, -0x67000000
    return v0
    :light_shadow
    const v0, 0x99ffffff
    return v0
.end method

.method private static findSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/SeekBar;
    .registers 5
    invoke-static {p0, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/SeekBar;
    return-object v0
.end method

.method private static findText(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5
    invoke-static {p0, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    return-object v0
.end method

.method public static bindOverlaySliders(Landroid/app/Activity;Landroid/view/View;)V
    .registers 8
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    const-string v0, "dr_overlay_size_seek"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/SeekBar;
    move-result-object v0
    const-string v1, "dr_overlay_color_seek"
    invoke-static {p0, p1, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/SeekBar;
    move-result-object v1
    if-eqz v0, :done
    if-eqz v1, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlaySize(Landroid/content/Context;)I
    move-result v2
    add-int/lit8 v2, v2, -0x8
    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayHue(Landroid/content/Context;)I
    move-result v2
    add-int/lit8 v2, v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V
    new-instance v2, Lcom/rrs/dravion/ui/DravionSettingsUi$20;
    invoke-direct {v2, p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi$20;-><init>(Landroid/app/Activity;Landroid/view/View;)V
    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    # Fix140: same touch lock as picker sliders (page scroll steal)
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->lockSeek(Landroid/widget/SeekBar;)V
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->lockSeek(Landroid/widget/SeekBar;)V
    # Fix96: accent switch. Set checked before listener so binding
    # never rewrites the pref; then grey/enable colour slider.
    const-string v3, "dr_overlay_accent_switch"
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    move-result v3
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/Switch;
    if-eqz v3, :accent_bind_done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayAccent(Landroid/content/Context;)Z
    move-result v4
    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setChecked(Z)V
    new-instance v4, Lcom/rrs/dravion/ui/DravionSettingsUi$21;
    invoke-direct {v4, p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi$21;-><init>(Landroid/app/Activity;Landroid/view/View;)V
    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    :accent_bind_done
    # Fix155: opacity slider (Option 4 shared style) + pill /
    # colour-by-Hz / dim-when-idle switches. Checked set before
    # listener inside bindOverlaySwitch, so binding never rewrites.
    const-string v2, "dr_overlay_opacity_seek"
    invoke-static {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/SeekBar;
    move-result-object v2
    if-eqz v2, :opacity_bind_done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayOpacity(Landroid/content/Context;)I
    move-result v3
    add-int/lit8 v3, v3, -0x1e
    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V
    new-instance v3, Lcom/rrs/dravion/ui/DravionSettingsUi$20;
    invoke-direct {v3, p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi$20;-><init>(Landroid/app/Activity;Landroid/view/View;)V
    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionUi;->lockSeek(Landroid/widget/SeekBar;)V
    :opacity_bind_done
    const-string v2, "dr_overlay_pill_switch"
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayPill(Landroid/content/Context;)Z
    move-result v3
    const/4 v4, 0x0
    invoke-static {p0, p1, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->bindOverlaySwitch(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;ZI)V
    const-string v2, "dr_overlay_hz_color_switch"
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayHzColor(Landroid/content/Context;)Z
    move-result v3
    const/4 v4, 0x1
    invoke-static {p0, p1, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->bindOverlaySwitch(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;ZI)V
    const-string v2, "dr_overlay_idle_dim_switch"
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayIdleDim(Landroid/content/Context;)Z
    move-result v3
    const/4 v4, 0x2
    invoke-static {p0, p1, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->bindOverlaySwitch(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;ZI)V
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->applyOverlayAccentState(Landroid/app/Activity;Landroid/view/View;)V
    # Preview uses the same bundled font as the overlay.
    const-string v0, "dr_overlay_preview"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findText(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    if-eqz v0, :preview_done
    :font_try_start
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    const-string v2, "dravion_bold.ttf"
    invoke-static {v1, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v1
    if-eqz v1, :font_done
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :font_done
    :font_try_end
    .catch Ljava/lang/Throwable; {:font_try_start .. :font_try_end} :font_catch
    goto :preview_done
    :font_catch
    move-exception v1
    :preview_done
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateOverlayPreview(Landroid/app/Activity;Landroid/view/View;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static onOverlaySlider(Landroid/app/Activity;Landroid/view/View;)V
    .registers 8
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    const-string v0, "dr_overlay_size_seek"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/SeekBar;
    move-result-object v0
    const-string v1, "dr_overlay_color_seek"
    invoke-static {p0, p1, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/SeekBar;
    move-result-object v1
    if-eqz v0, :done
    if-eqz v1, :done
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I
    move-result v0
    add-int/lit8 v0, v0, 0x8
    invoke-virtual {v1}, Landroid/widget/SeekBar;->getProgress()I
    move-result v1
    add-int/lit8 v1, v1, -0x1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "dr_overlay_text_sp"
    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "dr_overlay_hue"
    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v4, "dr_overlay_opacity_seek"
    invoke-static {p0, p1, v4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/SeekBar;
    move-result-object v4
    if-eqz v4, :opacity_save_done
    invoke-virtual {v4}, Landroid/widget/SeekBar;->getProgress()I
    move-result v4
    add-int/lit8 v4, v4, 0x1e
    const-string v3, "dr_overlay_opacity"
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    :opacity_save_done
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateOverlayPreview(Landroid/app/Activity;Landroid/view/View;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static updateOverlayPreview(Landroid/app/Activity;Landroid/view/View;)V
    .registers 10
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlaySize(Landroid/content/Context;)I
    move-result v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayHue(Landroid/content/Context;)I
    move-result v1
    const-string v2, "dr_overlay_size_value"
    invoke-static {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findText(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    if-eqz v2, :size_label_done
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "sp"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :size_label_done
    const-string v2, "dr_overlay_color_value"
    invoke-static {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findText(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    if-eqz v2, :color_label_done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayAccent(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :not_accent_label
    const-string v3, "Accent"
    goto :color_label_set
    :not_accent_label
    if-gez v1, :hue_label
    const-string v3, "Theme"
    goto :color_label_set
    :hue_label
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "\u00b0"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    :color_label_set
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :color_label_done
    const-string v2, "dr_overlay_preview"
    invoke-static {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findText(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    if-eqz v2, :done
    int-to-float v3, v0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    const-string v3, "colorOnSurface"
    const/4 v4, 0x0
    const/4 v5, -0x1
    invoke-static {p0, v3, v4, v5}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v3
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayTextColor(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayShadowColor(I)I
    move-result v3
    const/high16 v4, 0x40400000
    const/4 v5, 0x0
    const/high16 v6, 0x3f800000
    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V
    # Fix155 preview mirrors opacity + pill background.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayOpacity(Landroid/content/Context;)I
    move-result v4
    const-string v5, "dr_overlay_opacity_value"
    invoke-static {p0, p1, v5}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findText(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v5
    if-eqz v5, :opacity_label_done
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "%"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :opacity_label_done
    int-to-float v5, v4
    const/high16 v6, 0x42c80000
    div-float/2addr v5, v6
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setAlpha(F)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayPill(Landroid/content/Context;)Z
    move-result v4
    if-eqz v4, :preview_no_pill
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v5, 0x0
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRateSheet;->innerColor(Landroid/content/Context;)I
    move-result v5
    const v6, 0xffffff
    and-int/2addr v5, v6
    const v6, -0x26000000
    or-int/2addr v5, v6
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v5, 0x64
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    int-to-float v5, v5
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v4, 0xe
    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    const/4 v5, 0x6
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    invoke-virtual {v2, v4, v5, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V
    goto :preview_pill_done
    :preview_no_pill
    const/4 v4, 0x0
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackgroundColor(I)V
    invoke-virtual {v2, v4, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V
    :preview_pill_done
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

# Fix96: accent switch on -> colour slider greyed out and inert
# (disabled, desaturated, faded, unfocusable, hidden from
# accessibility); off -> fully restored, previous hue untouched
# because onOverlaySlider only ever rewrites the same progress.
.method public static applyOverlayAccentState(Landroid/app/Activity;Landroid/view/View;)V
    .registers 8
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    const-string v0, "dr_overlay_color_seek"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->findSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/widget/SeekBar;
    move-result-object v0
    if-eqz v0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayAccent(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :enable
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V
    const/4 v1, 0x2
    invoke-virtual {v0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V
    const v1, 0x3eb33333
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    new-instance v1, Landroid/graphics/ColorMatrix;
    invoke-direct {v1}, Landroid/graphics/ColorMatrix;-><init>()V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V
    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;
    invoke-direct {v2, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v1, :thumb_filter
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
    :thumb_filter
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v1, :done
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
    goto :done
    :enable
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V
    const/high16 v1, 0x3f800000
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v1, :thumb_clear
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V
    :thumb_clear
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v1, :done
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static onOverlayAccent(Landroid/app/Activity;Landroid/view/View;Z)V
    .registers 7
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_overlay_accent"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->applyOverlayAccentState(Landroid/app/Activity;Landroid/view/View;)V
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->updateOverlayPreview(Landroid/app/Activity;Landroid/view/View;)V
    const-string v0, "Overlay accent colour"
    invoke-static {p0, v0, p2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method
