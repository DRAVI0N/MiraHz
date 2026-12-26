.class public final Lcom/rrs/dravion/ui/DravionBackup;
.super Ljava/lang/Object;
.source "DravionBackup.java"

# Fix73 Stage3: versioned JSON backup/restore via SAF (no network use).
# Format v1: {app:"Dravion",version:1,perApp:{pkg:Hz},
# categories:{"-1":Hz},appearance:{dr_*:value},
# settings:{batteryEnabled,batteryLevel,overrideRefreshMode},
# rules:{sched_on,sched_start,sched_end,sched_hz,power_on,
# power_hz,power_thresh}}  (Fix84: rules + dr_active_engine
# added inside v1; old files without them still restore, and a
# missing engine key never clears the current engine.)
# Fix75 verifier fixes:
# - Export ONLY whitelisted appearance keys with valid types, and
#   sanitised rates/settings, so our own backup always restores.
#   Engine (dr_active_engine), perm/notification flags and any other
#   dr_* pref are never exported.
# - Restore ignores unknown appearance/settings keys (incl. legacy
#   dr_active_engine / dr_frosted in old files) instead of rejecting
#   the whole file; unknown keys are never written.
# - Strict types: version/rates/accent must be integral JSON numbers
#   (no 60.5, no "1", no huge values truncating via intValue()).
# - Settings validated (bool / batteryLevel 0-100 / method enum).
#   Legacy dr_refresh_method is accepted as an alias and written to
#   the real overrideRefreshMode pref; export uses the real key.
# - A missing section is preserved (not cleared) for perApp,
#   categories, appearance and settings alike. A present but
#   non-object section is rejected. Present empty perApp/categories
#   still replaces (clears) as before.
# - commit() results are checked; partial failure is reported
#   honestly instead of "Backup restored".
# - Export failure returns null and writeTo refuses to write, so a
#   "{}" file is never reported as a saved backup.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static listed(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, " "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    return v0
.end method

.method private static whitelisted(Ljava/lang/String;)Z
    .locals 1
    const-string v0, " dr_theme dr_accent dr_accent_custom dr_amoled dr_dynamic dr_animation dr_grid_density dr_language dr_shadow_level dr_haptic_level dr_haptic_strength dr_motion_fx dr_ripple_fx dr_haptic_fx dr_active_engine dr_show_refresh_rate dr_overlay_x dr_overlay_y dr_overlay_text_sp dr_overlay_hue dr_overlay_accent dr_overlay_engine dr_overlay_pill dr_overlay_opacity dr_overlay_hz_color dr_overlay_idle_dim dr_service_on dr_boot_autostart dr_touch_adaptive dr_anim_mode dr_anim_w dr_anim_t dr_anim_a dr_anim_applied dr_anim_orig_w dr_anim_orig_t dr_anim_orig_a dr_app_list_view dr_app_extra_filter dr_app_sort_filter dr_recent_colors "
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

# Strict integral JSON number in signed 32-bit range.
# Rejects Double/Float (60.5, 1e20), String ("60") and huge Long.
# Fix86: dedicated registers per type. The old version put the long
# in v0/v1, cmp-long overwrote the high half v1, and :bad merged
# v0 Long(Low) with v0 Integer from the other paths; ART rejected
# the whole DravionBackup class (device VerifyError), so backup
# and restore never loaded. Now v0 is always int (instance-of /
# cmp-long result), v1/v2 hold the long, v3/v4 the const-wide
# bounds; no register ever merges wide with non-wide.
.method private static integral(Ljava/lang/Object;)Z
    .locals 5
    instance-of v0, p0, Ljava/lang/Integer;
    if-eqz v0, :not_int
    const/4 v0, 0x1
    return v0
    :not_int
    instance-of v0, p0, Ljava/lang/Long;
    if-eqz v0, :bad
    check-cast p0, Ljava/lang/Long;
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J
    move-result-wide v1
    const-wide v3, -0x80000000
    cmp-long v0, v1, v3
    if-ltz v0, :bad
    const-wide v3, 0x7fffffff
    cmp-long v0, v1, v3
    if-gtz v0, :bad
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

.method private static validRate(I)Z
    .locals 1
    const v0, 0x7fffffff
    if-ne p0, v0, :range
    const/4 p0, 0x1
    return p0
    :range
    const/4 v0, -0x1
    if-lt p0, v0, :bad
    const/16 v0, 0x3e8
    if-gt p0, v0, :bad
    const/4 p0, 0x1
    return p0
    :bad
    const/4 p0, 0x0
    return p0
.end method

.method private static validAppearanceValue(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 3
    const-string v0, " dr_amoled dr_dynamic dr_motion_fx dr_ripple_fx dr_haptic_fx dr_show_refresh_rate dr_overlay_accent dr_overlay_pill dr_overlay_hz_color dr_overlay_idle_dim dr_service_on dr_boot_autostart dr_touch_adaptive dr_anim_applied dr_app_list_view "
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_bool
    instance-of v0, p1, Ljava/lang/Boolean;
    return v0
    :not_bool
    const-string v0, "dr_active_engine"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_engine
    instance-of v0, p1, Ljava/lang/String;
    if-eqz v0, :bad
    const-string v0, " shizuku usage accessibility "
    check-cast p1, Ljava/lang/String;
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    return v0
    :not_engine
    # Fix92: overlay position permille, integral 0..1000 only.
    const-string v0, " dr_overlay_x dr_overlay_y "
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_overlay_pos
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bad
    check-cast p1, Ljava/lang/Number;
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    move-result v0
    if-ltz v0, :bad
    const/16 v1, 0x3e8
    if-gt v0, v1, :bad
    const/4 v0, 0x1
    return v0
    :not_overlay_pos
    # Fix94: overlay size integral 8..32, hue integral -1..359
    # (-1 = follow theme). Absent in old backups: current kept
    # (not in stale-clear list, like position/engine).
    const-string v0, "dr_overlay_text_sp"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_overlay_size
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bad
    check-cast p1, Ljava/lang/Number;
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    move-result v0
    const/16 v1, 0x8
    if-lt v0, v1, :bad
    const/16 v1, 0x20
    if-gt v0, v1, :bad
    const/4 v0, 0x1
    return v0
    :not_overlay_size
    const-string v0, "dr_overlay_hue"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_overlay_hue
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bad
    check-cast p1, Ljava/lang/Number;
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    move-result v0
    const/4 v1, -0x1
    if-lt v0, v1, :bad
    const/16 v1, 0x167
    if-gt v0, v1, :bad
    const/4 v0, 0x1
    return v0
    :not_overlay_hue
    const-string v0, "dr_overlay_engine"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_overlay_engine
    instance-of v0, p1, Ljava/lang/String;
    if-eqz v0, :bad
    const-string v0, " panel live auto "
    check-cast p1, Ljava/lang/String;
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    return v0
    :not_overlay_engine
    # Fix155: overlay opacity integral 30..100 only.
    const-string v0, "dr_overlay_opacity"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_overlay_opacity
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bad
    check-cast p1, Ljava/lang/Number;
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    move-result v0
    const/16 v1, 0x1e
    if-lt v0, v1, :bad
    const/16 v1, 0x64
    if-gt v0, v1, :bad
    const/4 v0, 0x1
    return v0
    :not_overlay_opacity
    # Fix159/160: app show filter int 0..7 (legacy 6/7 migrate on
    # read), sort filter int 0..2.
    const-string v0, "dr_app_extra_filter"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :check_sort_filter
    const/4 v1, 0x7
    goto :filter_range
    :check_sort_filter
    const-string v0, "dr_app_sort_filter"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_extra_filter
    const/4 v1, 0x2
    :filter_range
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bad
    check-cast p1, Ljava/lang/Number;
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    move-result v0
    if-ltz v0, :bad
    if-gt v0, v1, :bad
    const/4 v0, 0x1
    return v0
    :not_extra_filter
    const-string v0, " dr_anim_mode dr_anim_w dr_anim_t dr_anim_a "
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_anim_int
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bad
    check-cast p1, Ljava/lang/Number;
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    move-result v0
    if-ltz v0, :bad
    const/16 v1, 0xc8
    if-gt v0, v1, :bad
    const/4 v0, 0x1
    return v0
    :not_anim_int
    const-string v0, "dr_accent_custom"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :string_key
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v0
    return v0
    :string_key
    instance-of v0, p1, Ljava/lang/String;
    if-eqz v0, :bad
    check-cast p1, Ljava/lang/String;
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 0x64
    if-gt v0, v1, :bad
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

# batteryLevel pref is a String percent, parsed with parseInt by the
# service, so anything non-numeric or out of 0..100 must not restore.
.method private static validBatteryLevel(Ljava/lang/Object;)Z
    .locals 4
    instance-of v0, p0, Ljava/lang/String;
    if-eqz v0, :bad
    check-cast p0, Ljava/lang/String;
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v0
    if-eqz v0, :bad
    const/4 v1, 0x3
    if-gt v0, v1, :bad
    const/4 v1, 0x0
    :loop
    if-ge v1, v0, :digits_ok
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v3, 0x30
    if-lt v2, v3, :bad
    const/16 v3, 0x39
    if-gt v2, v3, :bad
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :digits_ok
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    const/16 v1, 0x64
    if-gt v0, v1, :bad
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

.method private static validMethod(Ljava/lang/Object;)Z
    .locals 2
    instance-of v0, p0, Ljava/lang/String;
    if-eqz v0, :bad
    const-string v0, " AUTO AOSP FORCED "
    check-cast p0, Ljava/lang/String;
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

.method private static validKey(Ljava/lang/String;Z)Z
    .locals 4
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v0
    if-eqz v0, :bad
    const/16 v1, 0xc8
    if-gt v0, v1, :bad
    const-string v1, " "
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :bad
    const-string v1, "/"
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :bad
    if-eqz p1, :ok
    :try_start
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    const/4 v1, -0x1
    if-lt v0, v1, :bad
    const/16 v1, 0x14
    if-gt v0, v1, :bad
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bad
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :ok
    :catch
    move-exception v0
    goto :bad
    :ok
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

.method private static rates(Landroid/content/Context;Ljava/lang/String;Z)Lorg/json/JSONObject;
    .locals 8
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    const/4 v1, 0x0
    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object p0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
    :loop
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :done
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    instance-of v3, v2, Ljava/lang/String;
    if-eqz v3, :loop
    check-cast v2, Ljava/lang/String;
    invoke-static {v2, p2}, Lcom/rrs/dravion/ui/DravionBackup;->validKey(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :loop
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :loop
    check-cast v1, Ljava/lang/Number;
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I
    move-result v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionBackup;->validRate(I)Z
    move-result v3
    if-eqz v3, :loop
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    goto :loop
    :done
    return-object v0
.end method

.method private static appearance(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 7
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object p0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
    :loop
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :done
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    instance-of v3, v2, Ljava/lang/String;
    if-eqz v3, :loop
    check-cast v2, Ljava/lang/String;
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->whitelisted(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :loop
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    invoke-static {v2, v1}, Lcom/rrs/dravion/ui/DravionBackup;->validAppearanceValue(Ljava/lang/String;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :loop
    # Fix100: export migrated engine, never legacy shizuku.
    const-string v3, "dr_active_engine"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :put_appearance
    const-string v3, "shizuku"
    check-cast v1, Ljava/lang/String;
    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :put_appearance
    const-string v1, "usage"
    :put_appearance
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :loop
    :done
    return-object v0
.end method

.method private static appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v0, "_preferences"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
    return-object p0
.end method

.method private static settings(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 6
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBackup;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object p0
    const-string v1, "batteryEnabled"
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    instance-of v3, v2, Ljava/lang/Boolean;
    if-eqz v3, :level
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :level
    const-string v1, "batteryLevel"
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->validBatteryLevel(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :method
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :method
    const-string v1, "overrideRefreshMode"
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->validMethod(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :put_method
    const-string v1, "dr_refresh_method"
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->validMethod(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :done
    const-string v1, "overrideRefreshMode"
    :put_method
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :done
    return-object v0
.end method


# Fix84: schedule/power rules (dravion_rules prefs). Types:
# sched_on/power_on Boolean; sched_start/sched_end int hour 0-23;
# sched_hz/power_hz int 30-240; power_thresh int 0-100.
.method private static validRuleValue(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 4
    const-string v0, " sched_on power_on "
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_bool
    instance-of v0, p1, Ljava/lang/Boolean;
    return v0
    :not_bool
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bad
    check-cast p1, Ljava/lang/Number;
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I
    move-result v1
    const-string v0, " sched_start sched_end "
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_hour
    if-ltz v1, :bad
    const/16 v0, 0x17
    if-gt v1, v0, :bad
    const/4 v0, 0x1
    return v0
    :not_hour
    const-string v0, " sched_hz power_hz "
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_hz
    const/16 v0, 0x1e
    if-lt v1, v0, :bad
    const/16 v0, 0xf0
    if-gt v1, v0, :bad
    const/4 v0, 0x1
    return v0
    :not_hz
    const-string v0, "power_thresh"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bad
    if-ltz v1, :bad
    const/16 v0, 0x64
    if-gt v1, v0, :bad
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

.method private static ruleKey(Ljava/lang/String;)Z
    .locals 1
    const-string v0, " sched_on sched_start sched_end sched_hz power_on power_hz power_thresh "
    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method private static rules(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 7
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object p0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
    :loop
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :done
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    instance-of v3, v2, Ljava/lang/String;
    if-eqz v3, :loop
    check-cast v2, Ljava/lang/String;
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->ruleKey(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :loop
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    invoke-static {v2, v1}, Lcom/rrs/dravion/ui/DravionBackup;->validRuleValue(Ljava/lang/String;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :loop
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    goto :loop
    :done
    return-object v0
.end method

.method private static validRules(Lorg/json/JSONObject;)Z
    .locals 6
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v0
    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :ok
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionBackup;->ruleKey(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :loop
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionBackup;->validRuleValue(Ljava/lang/String;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :bad
    goto :loop
    :ok
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

# Fix84: present section replaces: a known key absent from the
# file is removed so stale values cannot survive a restore.
.method private static removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :done
    invoke-interface {p0, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :done
    return-void
.end method

.method public static exportJson(Landroid/content/Context;)Ljava/lang/String;
    .locals 5
    const/4 v0, 0x0
    :try_start
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    const-string v2, "app"
    const-string v3, "MiraHz"
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "version"
    const/4 v3, 0x1
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    const-string v2, "perApp"
    const-string v3, "user_preferences"
    const/4 v4, 0x0
    invoke-static {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionBackup;->rates(Landroid/content/Context;Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "categories"
    const-string v3, "categories_preferences"
    const/4 v4, 0x1
    invoke-static {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionBackup;->rates(Landroid/content/Context;Ljava/lang/String;Z)Lorg/json/JSONObject;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "appearance"
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBackup;->appearance(Landroid/content/Context;)Lorg/json/JSONObject;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "settings"
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBackup;->settings(Landroid/content/Context;)Lorg/json/JSONObject;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "rules"
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBackup;->rules(Landroid/content/Context;)Lorg/json/JSONObject;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const/4 v2, 0x2
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;
    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v1
    const/4 v0, 0x0
    return-object v0
.end method

.method private static validRates(Lorg/json/JSONObject;Z)Z
    .locals 6
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I
    move-result v0
    const/16 v1, 0x7d0
    if-le v0, v1, :size_ok
    const/4 v0, 0x0
    return v0
    :size_ok
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v0
    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :ok
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static {v1, p1}, Lcom/rrs/dravion/ui/DravionBackup;->validKey(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :bad
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :bad
    check-cast v2, Ljava/lang/Number;
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I
    move-result v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->validRate(I)Z
    move-result v2
    if-eqz v2, :bad
    goto :loop
    :ok
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

# Unknown keys (incl. dr_active_engine, dr_frosted, future keys) are
# ignored, not fatal; only whitelisted keys are type-checked here
# and written later.
.method private static validAppearance(Lorg/json/JSONObject;)Z
    .locals 6
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v0
    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :ok
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionBackup;->whitelisted(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :loop
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionBackup;->validAppearanceValue(Ljava/lang/String;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :bad
    goto :loop
    :ok
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

.method private static validSettings(Lorg/json/JSONObject;)Z
    .locals 6
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v0
    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :ok
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    const-string v3, "batteryEnabled"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :not_enabled
    instance-of v3, v2, Ljava/lang/Boolean;
    if-eqz v3, :bad
    goto :loop
    :not_enabled
    const-string v3, "batteryLevel"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :not_level
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->validBatteryLevel(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :bad
    goto :loop
    :not_level
    const-string v3, " overrideRefreshMode dr_refresh_method "
    invoke-static {v3, v1}, Lcom/rrs/dravion/ui/DravionBackup;->listed(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :loop
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->validMethod(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :bad
    goto :loop
    :ok
    const/4 v0, 0x1
    return v0
    :bad
    const/4 v0, 0x0
    return v0
.end method

# Present-but-not-an-object section (incl. JSON null) is invalid;
# a missing section is fine and will be preserved on restore.
.method private static badSection(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .locals 2
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :present
    const/4 v0, 0x0
    return v0
    :present
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    instance-of v0, v0, Lorg/json/JSONObject;
    xor-int/lit8 v0, v0, 0x1
    return v0
.end method

.method private static parseValid(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 7
    const/4 v0, 0x0
    if-eqz p0, :bad
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v1
    const v2, 0x100000
    if-gt v1, v2, :bad
    # Fix81: files saved by some editors start with a UTF-8 BOM
    # and/or surrounding whitespace; strip both before parsing.
    # A plain text file still fails JSON parsing and is rejected.
    const-string v1, "\ufeff"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :no_bom
    const/4 v1, 0x1
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    :no_bom
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    :try_start
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v2, "app"
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    instance-of v3, v2, Ljava/lang/String;
    if-eqz v3, :bad
    # Fix103 MiraHz rename: accept new "MiraHz" and legacy "Dravion" backups.
    const-string v3, "MiraHz"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :app_ok
    const-string v3, "Dravion"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :bad
    :app_ok
    const-string v2, "version"
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->integral(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :bad
    check-cast v2, Ljava/lang/Number;
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I
    move-result v2
    const/4 v3, 0x1
    if-ne v2, v3, :bad
    const-string v2, "perApp"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionBackup;->badSection(Lorg/json/JSONObject;Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :bad
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    if-eqz v2, :per_app_ok
    const/4 v3, 0x0
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionBackup;->validRates(Lorg/json/JSONObject;Z)Z
    move-result v2
    if-eqz v2, :bad
    :per_app_ok
    const-string v2, "categories"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionBackup;->badSection(Lorg/json/JSONObject;Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :bad
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    if-eqz v2, :cats_ok
    const/4 v3, 0x1
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionBackup;->validRates(Lorg/json/JSONObject;Z)Z
    move-result v2
    if-eqz v2, :bad
    :cats_ok
    const-string v2, "appearance"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionBackup;->badSection(Lorg/json/JSONObject;Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :bad
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    if-eqz v2, :appearance_ok
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->validAppearance(Lorg/json/JSONObject;)Z
    move-result v2
    if-eqz v2, :bad
    :appearance_ok
    const-string v2, "settings"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionBackup;->badSection(Lorg/json/JSONObject;Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :bad
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    if-eqz v2, :settings_ok
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->validSettings(Lorg/json/JSONObject;)Z
    move-result v2
    if-eqz v2, :bad
    :settings_ok
    const-string v2, "rules"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionBackup;->badSection(Lorg/json/JSONObject;Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :bad
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    if-eqz v2, :rules_ok
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->validRules(Lorg/json/JSONObject;)Z
    move-result v2
    if-eqz v2, :bad
    :rules_ok
    move-object v0, v1
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v1
    :bad
    const/4 v0, 0x0
    return-object v0
.end method

.method private static appearanceCount(Lorg/json/JSONObject;)I
    .locals 5
    const/4 v0, 0x0
    if-eqz p0, :done
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v1
    :loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->whitelisted(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :loop
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    return v0
.end method

.method public static summary(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBackup;->parseValid(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    if-nez v0, :have
    const/4 v0, 0x0
    return-object v0
    :have
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "perApp"
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    if-eqz v2, :per_app_kept
    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I
    move-result v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " per-app, "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    goto :categories
    :per_app_kept
    const-string v2, "per-app kept, "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    :categories
    const-string v2, "categories"
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    if-eqz v2, :cats_kept
    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I
    move-result v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " category, "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    goto :appearance
    :cats_kept
    const-string v2, "categories kept, "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    :appearance
    const-string v2, "appearance"
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionBackup;->appearanceCount(Lorg/json/JSONObject;)I
    move-result v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " appearance settings, "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "rules"
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    if-eqz v2, :rules_kept
    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I
    move-result v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " rule settings.\nSections in the file replace current values; missing sections are kept."
    goto :summary_done
    :rules_kept
    const-string v2, "rules kept.\nSections in the file replace current values; missing sections are kept."
    :summary_done
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static writeRates(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Z
    .locals 6
    const/4 v0, 0x1
    if-nez p2, :have
    return v0
    :have
    const/4 v0, 0x0
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v0
    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :commit
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Number;
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I
    move-result v2
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    goto :loop
    :commit
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v0
    return v0
.end method

.method private static writeAppearance(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .locals 7
    const/4 v0, 0x1
    if-nez p1, :have
    return v0
    :have
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    # Fix84 stale-key clear: absent whitelisted keys are removed
    # (engine excluded: old backups never exported it).
    const-string v0, "dr_theme"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_accent"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_accent_custom"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_amoled"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_dynamic"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_animation"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_grid_density"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_language"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_shadow_level"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_haptic_level"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    # Fix130: old backup has level but no strength -> remove strength
    # so hapticStrength() migrates from restored level.
    const-string v0, "dr_haptic_strength"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_motion_fx"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_ripple_fx"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    # Fix101: dr_haptic_fx absent from backup keeps current choice.
    const-string v0, "dr_show_refresh_rate"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    # Fix122: old backups without these keys restore as Service ON
    # and Touch Adaptive auto (absent = default).
    const-string v0, "dr_service_on"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_touch_adaptive"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    # Fix159: app list view/filter + recent colours (old backup
    # absent = grid / All filter / no recents default).
    const-string v0, "dr_app_list_view"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_app_extra_filter"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_app_sort_filter"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "dr_recent_colors"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v0
    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :commit
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionBackup;->whitelisted(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :loop
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    instance-of v3, v2, Ljava/lang/String;
    if-eqz v3, :not_string
    check-cast v2, Ljava/lang/String;
    # Fix100: old backups with shizuku restore as usage.
    const-string v3, "dr_active_engine"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :put_string
    const-string v3, "shizuku"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :put_string
    const-string v2, "usage"
    :put_string
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    goto :loop
    :not_string
    instance-of v3, v2, Ljava/lang/Boolean;
    if-eqz v3, :number
    check-cast v2, Ljava/lang/Boolean;
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v2
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    goto :loop
    :number
    check-cast v2, Ljava/lang/Number;
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I
    move-result v2
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    goto :loop
    :commit
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v0
    return v0
.end method

.method private static writeSettings(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .locals 6
    const/4 v0, 0x1
    if-nez p1, :have
    return v0
    :have
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBackup;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    const-string v0, "batteryEnabled"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "batteryLevel"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->removeIfAbsent(Landroid/content/SharedPreferences$Editor;Lorg/json/JSONObject;Ljava/lang/String;)V
    const-string v0, "overrideRefreshMode"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :method_present
    const-string v0, "dr_refresh_method"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :method_present
    const-string v0, "overrideRefreshMode"
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v0, "dr_refresh_method"
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :method_present
    const-string v0, "batteryEnabled"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    instance-of v2, v1, Ljava/lang/Boolean;
    if-eqz v2, :level
    check-cast v1, Ljava/lang/Boolean;
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    :level
    const-string v0, "batteryLevel"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    instance-of v2, v1, Ljava/lang/String;
    if-eqz v2, :method
    check-cast v1, Ljava/lang/String;
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    :method
    const-string v0, "overrideRefreshMode"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    instance-of v2, v1, Ljava/lang/String;
    if-nez v2, :put_method
    const-string v0, "dr_refresh_method"
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    instance-of v2, v1, Ljava/lang/String;
    if-eqz v2, :commit
    const-string v0, "overrideRefreshMode"
    :put_method
    check-cast v1, Ljava/lang/String;
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    :commit
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v0
    return v0
.end method


.method private static writeRules(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .locals 7
    const/4 v0, 0x1
    if-nez p1, :have
    return v0
    :have
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRules;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v0
    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :commit
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionBackup;->ruleKey(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :loop
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    instance-of v3, v2, Ljava/lang/Boolean;
    if-eqz v3, :number
    check-cast v2, Ljava/lang/Boolean;
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v2
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    goto :loop
    :number
    check-cast v2, Ljava/lang/Number;
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I
    move-result v2
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    goto :loop
    :commit
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v0
    return v0
.end method

.method public static restore(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionBackup;->parseValid(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    if-nez v0, :have
    const/4 v0, 0x0
    return-object v0
    :have
    :try_start
    const/4 v4, 0x1
    const-string v1, "perApp"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "user_preferences"
    invoke-static {p0, v2, v1}, Lcom/rrs/dravion/ui/DravionBackup;->writeRates(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Z
    move-result v3
    and-int/2addr v4, v3
    const-string v1, "categories"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "categories_preferences"
    invoke-static {p0, v2, v1}, Lcom/rrs/dravion/ui/DravionBackup;->writeRates(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Z
    move-result v3
    and-int/2addr v4, v3
    const-string v1, "appearance"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionBackup;->writeAppearance(Landroid/content/Context;Lorg/json/JSONObject;)Z
    move-result v3
    and-int/2addr v4, v3
    const-string v1, "settings"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionBackup;->writeSettings(Landroid/content/Context;Lorg/json/JSONObject;)Z
    move-result v3
    and-int/2addr v4, v3
    const-string v1, "rules"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionBackup;->writeRules(Landroid/content/Context;Lorg/json/JSONObject;)Z
    move-result v3
    and-int/2addr v4, v3
    if-eqz v4, :partial
    # Fix159: restored Animation Scale apply only if Shizuku
    # permission already granted; else values stay saved, no attempt.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAnimScale;->applyRestored(Landroid/content/Context;)V
    const-string v1, "Backup restored"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const-string v0, "Backup restored"
    goto :done
    :partial
    const-string v1, "restore partly failed (commit)"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    const-string v0, "Restore partly failed - some settings may have changed"
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v1
    const-string v1, "restore partly failed (exception)"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    const-string v0, "Restore partly failed - some settings may have changed"
    return-object v0
.end method

# Fix83: phone screenshot showed dravion-backup.json completely
# empty. The SAF CREATE_DOCUMENT picker creates the (empty) file
# first; the old writeTo then made ONE attempt with mode "wt"
# and any failure there (provider rejecting "wt", export error,
# write/flush error) left that 0-byte file behind with only a
# generic toast. Now: JSON is generated+validated by the caller
# BEFORE the picker launches, write tries "wt" -> "w" -> default
# mode, reads the file back and verifies it matches, and the
# result message carries byte count + section counts or the
# exact error. An empty/invalid export never touches the file.
.method private static tryWrite(Landroid/content/Context;Landroid/net/Uri;[BLjava/lang/String;)Ljava/lang/String;
    .locals 5
    const/4 v0, 0x0
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    if-eqz p3, :default_mode
    invoke-virtual {v1, p1, p3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;
    move-result-object v0
    goto :have_stream
    :default_mode
    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v0
    :have_stream
    if-nez v0, :write_bytes
    const-string v1, "openOutputStream returned null"
    return-object v1
    :write_bytes
    invoke-virtual {v0, p2}, Ljava/io/OutputStream;->write([B)V
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionBackup;->closeQuietly(Ljava/io/OutputStream;)V
    const/4 v1, 0x0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v1
    :catch
    move-exception v1
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionBackup;->closeQuietly(Ljava/io/OutputStream;)V
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v2, ": "
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
.end method

.method public static writeTo(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    if-eqz p2, :empty_export
    invoke-virtual {p2}, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 0x2
    if-gt v0, v1, :have_json
    :empty_export
    const-string v0, "backup export empty"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    const-string v0, "Backup failed: nothing captured, file not touched"
    return-object v0
    :have_json
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionBackup;->summary(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :valid_json
    const-string v0, "backup export invalid"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    const-string v0, "Backup failed: export invalid, file not touched"
    return-object v0
    :valid_json
    move-object v7, v0
    :try_bytes_start
    const-string v1, "UTF-8"
    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v6
    :try_bytes_end
    .catchall {:try_bytes_start .. :try_bytes_end} :bytes_catch
    goto :bytes_ok
    :bytes_catch
    move-exception v0
    const-string v0, "Backup failed: could not encode backup"
    return-object v0
    :bytes_ok
    array-length v8, v6
    if-nez v8, :have_bytes
    const-string v0, "Backup failed: nothing captured, file not touched"
    return-object v0
    :have_bytes
    const-string v5, "no write attempted"
    const/4 v4, 0x0
    :mode_loop
    const/4 v1, 0x3
    if-ge v4, v1, :all_modes_failed
    if-nez v4, :not_wt
    const-string v3, "wt"
    goto :try_mode
    :not_wt
    const/4 v1, 0x1
    if-ne v4, v1, :default_mode
    const-string v3, "w"
    goto :try_mode
    :default_mode
    const/4 v3, 0x0
    :try_mode
    invoke-static {p0, p1, v6, v3}, Lcom/rrs/dravion/ui/DravionBackup;->tryWrite(Landroid/content/Context;Landroid/net/Uri;[BLjava/lang/String;)Ljava/lang/String;
    move-result-object v5
    if-nez v5, :next_mode
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionBackup;->readFrom(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :verify_failed
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :verified
    :verify_failed
    const-string v5, "written file did not read back matching"
    :next_mode
    add-int/lit8 v4, v4, 0x1
    goto :mode_loop
    :verified
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Backup saved: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " bytes, "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    return-object v0
    :all_modes_failed
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Backup failed: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    return-object v0
.end method

.method public static writeTo(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBackup;->exportJson(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionBackup;->writeTo(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :failed
    const-string v1, "Backup saved"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    return v0
    :failed
    const/4 v0, 0x0
    return v0
.end method

.method public static readFrom(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 7
    const/4 v0, 0x0
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v1
    if-eqz v1, :done
    new-instance v2, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v3, 0x2000
    new-array v3, v3, [B
    const/4 v4, 0x0
    :read_loop
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I
    move-result v5
    if-lez v5, :read_done
    add-int/2addr v4, v5
    const v6, 0x100000
    if-gt v4, v6, :too_big
    const/4 v6, 0x0
    invoke-virtual {v2, v3, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :read_loop
    :too_big
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    goto :done
    :read_done
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    const-string v1, "UTF-8"
    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v1
    const-string v1, "backup read failed"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v0, 0x0
    return-object v0
.end method

# Fix81: separate method (nested catch-all inside writeTo's outer
# catch-all is rejected by the smali assembler).
.method private static closeQuietly(Ljava/io/OutputStream;)V
    .locals 1
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method
