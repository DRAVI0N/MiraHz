.class public final Lcom/rrs/dravion/ui/DravionRefreshMethod;
.super Ljava/lang/Object;
.source "DravionRefreshMethod.java"

# Fix101: AUTO deterministically maps by manufacturer/brand.
# No live rate-changing probe. Saved preference/backup stay AUTO;
# explicit AOSP/FORCED/SAMSUNG are unchanged. Unknown brands keep
# the existing AUTO device detection in h3/d.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static normalized(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    if-nez p0, :have
    const-string p0, ""
    return-object p0
    :have
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static brandContains(Ljava/lang/String;)Z
    .locals 2
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->normalized(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :yes
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->normalized(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    return v0
    :yes
    const/4 v0, 0x1
    return v0
.end method

.method public static isColorOsFamily()Z
    .locals 1
    const-string v0, "oppo"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "oneplus"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "one plus"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "realme"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "oplus"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :yes
    const-string v0, "coloros"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    return v0
    :yes
    const/4 v0, 0x1
    return v0
.end method

# Deterministic AUTO mapping. Assumptions are documented in the
# Fix101 report; unknown brands return AUTO (existing detection).
.method public static autoMethod()Ljava/lang/String;
    .locals 2
    invoke-static {}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->isColorOsFamily()Z
    move-result v0
    if-eqz v0, :not_coloros
    const-string v0, "FORCED"
    return-object v0
    :not_coloros
    const-string v0, "samsung"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_samsung
    const-string v0, "SAMSUNG"
    return-object v0
    :not_samsung
    const-string v0, "vivo"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :forced
    const-string v0, "iqoo"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_vivo
    :forced
    const-string v0, "FORCED"
    return-object v0
    :not_vivo
    const-string v0, "xiaomi"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :aosp
    const-string v0, "redmi"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :aosp
    const-string v0, "poco"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :aosp
    const-string v0, "motorola"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :aosp
    const-string v0, "nothing"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :aosp
    const-string v0, "google"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :aosp
    const-string v0, "pixel"
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->brandContains(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :unknown
    :aosp
    const-string v0, "AOSP"
    return-object v0
    :unknown
    const-string v0, "AUTO"
    return-object v0
.end method

# Ordinals after Ls/i;->a(I)I: AUTO=0 AOSP=1 FORCED=2 SAMSUNG=3.
.method public static effectiveOrdinal(I)I
    .locals 4
    if-nez p0, :keep
    invoke-static {}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->autoMethod()Ljava/lang/String;
    move-result-object v0
    const-string v1, "AOSP"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :not_aosp
    const/4 p0, 0x1
    goto :log
    :not_aosp
    const-string v1, "FORCED"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :not_forced
    const/4 p0, 0x2
    goto :log
    :not_forced
    const-string v1, "SAMSUNG"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :keep
    const/4 p0, 0x3
    :log
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Refresh method AUTO -> "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " (brand detection)"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "REFRESH_SWITCHER"
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :keep
    return p0
.end method

.method public static effectiveMethod(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    if-nez p0, :have
    const-string p0, "AUTO"
    :have
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->normalized(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "AUTO"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :keep
    invoke-static {}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->autoMethod()Ljava/lang/String;
    move-result-object p0
    :keep
    return-object p0
.end method

.method public static displayLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    if-nez p1, :have_saved
    const-string p1, "AUTO"
    :have_saved
    const-string v0, "AUTO"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :keep
    invoke-static {}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->autoMethod()Ljava/lang/String;
    move-result-object v0
    const-string v1, "AUTO"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :keep
    invoke-static {}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->isColorOsFamily()Z
    move-result v1
    if-eqz v1, :generic
    const-string p0, "Auto (Forced on ColorOS)"
    return-object p0
    :generic
    const-string v1, "SAMSUNG"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :title_ready
    const-string v0, "Samsung"
    :title_ready
    const-string v1, "FORCED"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :build
    const-string v0, "Forced"
    :build
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Auto ("
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ")"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
    :keep
    if-nez p0, :done
    const-string p0, "Auto"
    :done
    return-object p0
.end method

.method public static diagnosticsLabel(Landroid/content/Context;)Ljava/lang/String;
    .locals 4
    const-string v0, "AUTO"
    if-eqz p0, :effective
    :try_start
    invoke-static {p0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "overrideRefreshMode"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :effective
    :catch
    move-exception v1
    const-string v0, "AUTO"
    :effective
    if-nez v0, :have
    const-string v0, "AUTO"
    :have
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->effectiveMethod(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :same
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " -> "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " (brand detection)"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :same
    return-object v1
.end method
