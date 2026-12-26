.class public final Lcom/rrs/dravion/ui/DravionEventLog;
.super Ljava/lang/Object;
.source "DravionEventLog.java"

# Fix72 Stage3: local diagnostics state + capped event log.
# Stored only in private SharedPreferences file "dravion_diag"
# (no network use, no file export). Log text is truncated to the
# newest ~24000 chars on every append, so it cannot grow forever.
# Fix215: log spam dedupe - Theme applied same signature
# (persistent, survives process restart), Auto->Auto switch
# lines suppressed in record() (state still updates), Pull
# refresh success throttled 60s. Function unchanged.
# Fix180: cap BEFORE concat too (one huge message or a legacy
# oversized stored log must not OOM/slow the append, render,
# copy or export paths); get("log") returns the capped newest
# text so old logs trim on first read/append.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2
    const-string v0, "dravion_diag"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
    return-object p0
.end method

.method public static stamp()Ljava/lang/String;
    .locals 5
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const/16 v2, 0xb
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I
    move-result v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->pad2(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ":"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const/16 v2, 0xc
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I
    move-result v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->pad2(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ":"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const/16 v2, 0xd
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I
    move-result v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->pad2(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static pad2(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;
    .locals 1
    const/16 v0, 0xa
    if-ge p1, v0, :two
    const-string v0, "0"
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    :two
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    return-object p0
.end method

.method public static capLog(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    if-nez p0, :have
    const-string p0, ""
    return-object p0
    :have
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v0
    const v1, 0x5dc0
    if-le v0, v1, :done
    sub-int v0, v0, v1
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "\n"
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v0
    if-ltz v0, :done
    const/16 v1, 0xc8
    if-ge v0, v1, :done
    add-int/lit8 v0, v0, 0x1
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    :done
    return-object p0
.end method

.method public static capLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    if-nez p0, :have
    const-string p0, ""
    return-object p0
    :have
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 0x3e8
    if-le v0, v1, :done
    const/4 v0, 0x0
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    const-string v0, "...[trimmed]"
    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    :done
    return-object p0
.end method

.method public static declared-synchronized log(Landroid/content/Context;Ljava/lang/String;)V
    .locals 10
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    # Fix215: Theme applied - same signature persistent dedupe
    # (in-memory shouldLogTheme resets on process restart).
    const-string v6, "Theme applied "
    invoke-virtual {p1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :check_pull215
    const-string v6, "last_theme_sig"
    const-string v7, ""
    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :done
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v6
    const-string v7, "last_theme_sig"
    invoke-interface {v6, v7, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v6
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V
    goto :append215
    :check_pull215
    # Fix215: Pull refresh success throttled 60s.
    const-string v6, "Pull refresh: apps reloaded"
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :append215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v8
    move-object v3, v0
    const-string v4, "last_pull_ms"
    const-wide/16 v5, 0x0
    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v6
    sub-long/2addr v8, v6
    const-wide/16 v6, 0x0
    cmp-long v6, v8, v6
    if-ltz v6, :pull_log215
    const-wide/32 v6, 0xea60
    cmp-long v6, v8, v6
    if-ltz v6, :done
    :pull_log215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v8
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v6
    const-string v7, "last_pull_ms"
    invoke-interface {v6, v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object v6
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V
    :append215
    const-string v1, "log"
    const-string v2, ""
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :have_old
    const-string v1, ""
    :have_old
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionEventLog;->capLog(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEventLog;->capLine(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEventLog;->stamp()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "  "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\n"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionEventLog;->capLog(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    :save
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v2, "log"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
    :done
    return-void
.end method

.method public static declared-synchronized record(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V
    .locals 9
    if-eqz p0, :done
    if-nez p1, :have_pkg
    const-string p1, "-"
    :have_pkg
    if-nez p3, :have_reason
    const-string p3, "-"
    :have_reason
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    # Fix215: remember previous fg/req for Auto->Auto suppression.
    const-string v7, "fg"
    const-string v8, "-"
    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    const-string v8, "req"
    const/16 v6, -0x3e7
    invoke-interface {v0, v8, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v6
    # Fix85: identical fg/req/reason repeats update the time only;
    # do not append a duplicate diagnostics log line.
    const-string v3, ""
    const/4 v4, 0x0
    const-string v5, ""
    const-string v1, "fg"
    const-string v2, "-"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :full_record
    const-string v3, ""
    const-string v1, "req"
    const/16 v2, -0x3e7
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v4
    if-ne v4, p2, :full_record
    const-string v1, "reason"
    const-string v2, "-"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :full_record
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "time"
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEventLog;->stamp()Ljava/lang/String;
    move-result-object v2
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    goto :done_record
    :full_record
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "fg"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "req"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "reason"
    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "time"
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEventLog;->stamp()Ljava/lang/String;
    move-result-object v2
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    # Fix215: Auto->Auto (different app, same Auto/restore state)
    # updates fg/req/time above but appends no log line. Hz->Auto,
    # Auto->Hz and Category off still log (real change). First
    # record (prev fg "-") still logs.
    const-string v0, "-"
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :log215
    const v0, 0x7fffffff
    if-eq p2, v0, :log215
    if-gtz p2, :check_prev215
    goto :prev_auto215
    :check_prev215
    const/16 v0, 0x3e8
    if-le p2, v0, :log215
    :prev_auto215
    const v0, 0x7fffffff
    if-eq v6, v0, :log215
    if-gtz v6, :check_prev2_215
    goto :done_record
    :check_prev2_215
    const/16 v0, 0x3e8
    if-gt v6, v0, :done_record
    :log215
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " -> "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const v1, 0x7fffffff
    if-ne p2, v1, :not_category_off
    const-string v1, "Category off/Auto"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    goto :reason
    :not_category_off
    const/16 v1, 0x3e8
    if-gt p2, v1, :auto
    if-gtz p2, :hz
    :auto
    const-string v1, "Auto/restore"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    goto :reason
    :hz
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "Hz"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    :reason
    const-string v1, " ("
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :done_record
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
    :done
    return-void
.end method

.method public static declared-synchronized error(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5
    if-eqz p0, :done
    if-nez p1, :have_msg
    const-string p1, "unknown error"
    :have_msg
    :try_start
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 0x12c
    if-le v0, v1, :short
    const/4 v0, 0x0
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    :short
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEventLog;->stamp()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "  "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "err"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "ERROR "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
    :done
    return-void
.end method

.method public static declared-synchronized clear(Landroid/content/Context;)V
    .locals 3
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "log"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "err"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    # Fix215: clear resets dedupe so next theme/pull logs once.
    const-string v1, "last_theme_sig"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "last_pull_ms"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
    :done
    return-void
.end method

.method public static get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :have
    move-object v0, p2
    :have
    const-string v1, "log"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :done_get
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionEventLog;->capLog(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :done_get
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-object v0
    :catch
    move-exception v0
    return-object p2
.end method

.method public static getInt(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 2
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :catch
    move-exception v0
    return p2
.end method

.method public static declared-synchronized recordKeepFg(Landroid/content/Context;ILjava/lang/String;)V
    .locals 2
    const-string v0, "fg"
    const-string v1, "-"
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0, p1, p2}, Lcom/rrs/dravion/ui/DravionEventLog;->record(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V
    return-void
.end method

# Fix75: update reason/time + log without touching fg/req, so
# "battery recovered" does not falsely show req=Auto before the
# poller re-applies the per-app/category rate.
.method public static declared-synchronized noteReason(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4
    if-eqz p0, :done
    if-nez p1, :have_reason
    const-string p1, "-"
    :have_reason
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "reason"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "time"
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEventLog;->stamp()Ljava/lang/String;
    move-result-object v2
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method
