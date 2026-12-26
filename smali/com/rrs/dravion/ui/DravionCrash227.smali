.class public final Lcom/rrs/dravion/ui/DravionCrash227;
.super Ljava/lang/Object;
.source "DravionCrash227.java"

# Fix227: crash recovery. User: "Agar kisi karan se app crash
# bhi ho to Diagnostic page kholna chahiye aur uspe backup
# options hona chahiye."
# - Installed first in MainApplication.onCreate, wraps the
#   previous default handler and always delegates to it last
#   (system crash handling / process kill unchanged).
# - On crash: crash_pending227 + time + info are commit()ed
#   synchronously (survives process kill), the crash is logged
#   to Diagnostics (DravionDiag.logError), then the standalone
#   DiagnosticsActivity is launched (NEW_TASK|CLEAR_TASK) from
#   the application context so the TabActivity in-app intercept
#   cannot swallow it. Diagnostics page carries Backup/Restore.
# - If the launch is blocked (background restrictions) the
#   pending flag makes the next TabActivity launch open
#   Diagnostics instead (consumePending227).
# - Loop guard: a second crash within 15s while a crash is
#   still pending (e.g. Diagnostics itself crashing) does NOT
#   relaunch and clears pending, so the app can never brick
#   itself into a crash->Diagnostics->crash loop. The user can
#   still open Settings > Diagnostics / Backup manually.

.implements Ljava/lang/Thread$UncaughtExceptionHandler;

.field private final app:Landroid/content/Context;

.field private final prev:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private static volatile handled227:Z


.method private constructor <init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionCrash227;->app:Landroid/content/Context;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionCrash227;->prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-void
.end method

.method public static install227(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :done227

    :try_start227
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    instance-of v1, v0, Lcom/rrs/dravion/ui/DravionCrash227;

    if-nez v1, :done227

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :have_app227

    move-object v1, p0

    :have_app227
    new-instance v2, Lcom/rrs/dravion/ui/DravionCrash227;

    invoke-direct {v2, v1, v0}, Lcom/rrs/dravion/ui/DravionCrash227;-><init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v2}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end227
    .catchall {:try_start227 .. :try_end227} :catch227

    return-void

    :catch227
    move-exception v0

    :done227
    return-void
.end method

.method public static clearPending227(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :done227

    :try_start227
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "crash_pending227"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end227
    .catchall {:try_start227 .. :try_end227} :catch227

    return-void

    :catch227
    move-exception v0

    :done227
    return-void
.end method

# Next-launch route: returns true when a pending crash was
# consumed and Diagnostics was launched (caller finishes).
.method public static consumePending227(Landroid/app/Activity;)Z
    .locals 6

    const/4 v5, 0x0

    if-eqz p0, :ret227

    :try_start227
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "crash_pending227"

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :ret227

    # Clear first: if Diagnostics crashes, the handler loop
    # guard decides, this redirect must not repeat forever.
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "crash_pending227"

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :have_ctx227

    move-object v0, p0

    :have_ctx227
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/rrs/dravion/views/DiagnosticsActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "dr_page_mode"

    const-string v3, "diagnostics"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "dr_crash227"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    # NEW_TASK | CLEAR_TASK: standalone Diagnostics, the
    # possibly-crashing TabActivity is not built underneath.
    const v2, 0x10008000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 v5, 0x1
    :try_end227
    .catchall {:try_start227 .. :try_end227} :catch227

    :ret227
    return v5

    :catch227
    move-exception v0

    const/4 v5, 0x0

    return v5
.end method

.method private handle227(Ljava/lang/Throwable;)V
    .locals 12

    const/4 v7, 0x0

    iget-object v11, p0, Lcom/rrs/dravion/ui/DravionCrash227;->app:Landroid/content/Context;

    if-eqz v11, :done227

    :try_start227

    invoke-static {v11}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "crash_pending227"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "crash_at227"

    const-wide/16 v3, 0x0

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    # loop227 (v7) = pending already true and last crash <15s ago
    if-eqz v1, :not_loop227

    sub-long v8, v5, v3

    const-wide/16 v3, 0x3a98

    cmp-long v8, v8, v3

    if-gez v8, :not_loop227

    const/4 v7, 0x1

    :not_loop227
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "crash_pending227"

    xor-int/lit8 v2, v7, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "crash_loop227"

    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "crash_at227"

    invoke-interface {v0, v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "crash_info227"

    if-eqz p1, :no_info227

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    goto :have_info227

    :no_info227
    const-string v2, "unknown crash"

    :have_info227
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x12c

    if-le v3, v4, :info_short227

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :info_short227
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    # Synchronous: must survive the process kill that follows.
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end227
    .catchall {:try_start227 .. :try_end227} :catch227

    goto :log227

    :catch227
    move-exception v0

    :log227
    :try_log227
    const-string v1, "crash"

    invoke-static {v11, v1, p1}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_log_end227
    .catchall {:try_log227 .. :try_log_end227} :log_catch227

    goto :maybe_launch227

    :log_catch227
    move-exception v1

    :maybe_launch227
    if-nez v7, :done227

    :try_launch227
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rrs/dravion/views/DiagnosticsActivity;

    invoke-direct {v0, v11, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "dr_page_mode"

    const-string v2, "diagnostics"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "dr_crash227"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const v1, 0x10008000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v11, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_launch_end227
    .catchall {:try_launch227 .. :try_launch_end227} :launch_catch227

    return-void

    :launch_catch227
    move-exception v0

    :done227
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2

    sget-boolean v0, Lcom/rrs/dravion/ui/DravionCrash227;->handled227:Z

    if-nez v0, :delegate227

    const/4 v0, 0x1

    sput-boolean v0, Lcom/rrs/dravion/ui/DravionCrash227;->handled227:Z

    :try_handle227
    invoke-direct {p0, p2}, Lcom/rrs/dravion/ui/DravionCrash227;->handle227(Ljava/lang/Throwable;)V
    :try_handle_end227
    .catchall {:try_handle227 .. :try_handle_end227} :handle_catch227

    goto :delegate227

    :handle_catch227
    move-exception v0

    :delegate227
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionCrash227;->prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :kill227

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void

    :kill227
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    return-void
.end method
