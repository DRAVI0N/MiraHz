.class public final Lh3/d;
.super Ljava/lang/Object;
.source ""


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public i:Lz3/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/l<",
            "-",
            "Ljava/lang/Integer;",
            "Lq3/e;",
            ">;"
        }
    .end annotation
.end field

.field public j:Z

# Fix85: true once original settings have been restored (or verified
# already in place); cleared by every rate apply. Prevents repeated
# restoration shell commands for unconfigured foreground apps.
.field public restored:Z

# Fix85 round2: generation for async restoration; incremented by
# every rate apply and restore submission so a stale queued task
# cannot run after, or clear the flag of, a newer state.
.field public restoreSeq:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/d;->a:Landroid/content/Context;

    const-string v0, "min_refresh_rate"

    iput-object v0, p0, Lh3/d;->b:Ljava/lang/String;

    const-string v0, "peak_refresh_rate"

    iput-object v0, p0, Lh3/d;->c:Ljava/lang/String;

    const-string v0, "user_refresh_rate"

    iput-object v0, p0, Lh3/d;->d:Ljava/lang/String;

    const-string v0, "oneplus_screen_refresh_rate"

    iput-object v0, p0, Lh3/d;->e:Ljava/lang/String;

    const-string v0, "refresh_rate_mode"

    iput-object v0, p0, Lh3/d;->f:Ljava/lang/String;

    const-string v0, "REFRESH_SWITCHER"

    iput-object v0, p0, Lh3/d;->g:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lh3/d;->j:Z

    invoke-virtual {p0}, Lh3/d;->m()V

    invoke-static {p1}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const v3, 0x7f1000ce

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lh3/d;->j:Z

    new-instance v1, Lf3/a;

    invoke-direct {v1, p0}, Lf3/a;-><init>(Lh3/d;)V

    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const-string v1, "INITIALIZING DISPLAY HELPER"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1
    sget-object v1, Lh3/c;->b:Lh3/c;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    new-instance v1, Lh3/c;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lh3/c;-><init>(Landroid/content/Context;Le2/f;)V

    .line 3
    sput-object v1, Lh3/c;->b:Lh3/c;

    .line 4
    :goto_0
    invoke-virtual {v1}, Lh3/c;->b()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lh3/d;->h:Ljava/util/List;

    const-string p0, "DONE DISPLAY HELPER"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static final a(Lh3/d;I)V
    .locals 7

    # Fix127: Service OFF hard gate at the writer itself. Every
    # rate-apply path (Accessibility, Usage poller, QS tile, Smart
    # idle/session, schedules) funnels through here; OFF = no write.
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :svc_on_a
    return-void
    :svc_on_a
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lh3/d;->captureOriginals()Z

    move-result v1

    if-eqz v1, :capture_failed

    const/4 v0, 0x0

    iput-boolean v0, p0, Lh3/d;->restored:Z
    iget v0, p0, Lh3/d;->restoreSeq:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lh3/d;->restoreSeq:I

    const-string v0, "settings put system "

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lh3/d;->k(I)I

    move-result v1

    invoke-virtual {p0, p1}, Lh3/d;->l(I)I

    move-result p1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lh3/d;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x20

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lh3/d;->d:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v3

    const/4 v1, 0x2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lh3/d;->b:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v1

    # Dravion: Shizuku-first shell execution (falls back to the original su path)
    invoke-static {v2}, Lcom/rrs/dravion/shizuku/ShizukuShell;->run([Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p0, p0, Lh3/d;->g:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object p1

    const-string v0, "Refresh rate failed, cause"

    invoke-static {v0, p1}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :capture_failed
    return-void
.end method

.method public static final b(Lh3/d;I)V
    .locals 0

    invoke-static {p0, p1}, Lh3/d;->a(Lh3/d;I)V

    return-void
.end method

.method public static final c(Lh3/d;I)V
    .locals 0

    invoke-static {p0, p1}, Lh3/d;->f(Lh3/d;I)V

    return-void
.end method

.method public static final d(Lh3/d;I)V
    .locals 0

    invoke-static {p0, p1}, Lh3/d;->g(Lh3/d;I)V

    return-void
.end method

.method public static final e(Lh3/d;I)V
    .locals 9

    # Fix127: Service OFF hard gate at the writer itself. Every
    # rate-apply path (Accessibility, Usage poller, QS tile, Smart
    # idle/session, schedules) funnels through here; OFF = no write.
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :svc_on_e
    return-void
    :svc_on_e

    # Fix116: OnePlus global enum alone cannot tell 90 from 120
    # (both >=65 -> 0). Keep the enum exactly as before (0/auto->2,
    # <65->1, >=65->0) and also write actual peak/user/min Hz, so
    # 60/90/120 are distinct on this path too.
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lh3/d;->captureOriginals()Z

    move-result v0

    if-eqz v0, :capture_failed

    const/4 v0, 0x0

    iput-boolean v0, p0, Lh3/d;->restored:Z

    iget v0, p0, Lh3/d;->restoreSeq:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lh3/d;->restoreSeq:I

    invoke-virtual {p0, p1}, Lh3/d;->k(I)I

    move-result v1

    invoke-virtual {p0, p1}, Lh3/d;->l(I)I

    move-result v2

    if-nez p1, :cond_0

    const/4 v3, 0x2

    goto :goto_0

    :cond_0
    const/16 v3, 0x41

    if-ge p1, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    :try_start_0
    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "settings put global "

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lh3/d;->e:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x20

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x0

    aput-object v6, v4, v3

    const-string v5, "settings put system "

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lh3/d;->c:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x1

    aput-object v6, v4, v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lh3/d;->d:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x2

    aput-object v6, v4, v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lh3/d;->b:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x3

    aput-object v6, v4, v3

    invoke-static {v4}, Lcom/rrs/dravion/shizuku/ShizukuShell;->run([Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    iget-object v1, p0, Lh3/d;->g:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object v0

    const-string v2, "Refresh rate failed, causes"

    invoke-static {v2, v0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void

    :capture_failed
    return-void
.end method

.method public static final f(Lh3/d;I)V
    .locals 8

    # Fix127: Service OFF hard gate at the writer itself. Every
    # rate-apply path (Accessibility, Usage poller, QS tile, Smart
    # idle/session, schedules) funnels through here; OFF = no write.
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :svc_on_f
    return-void
    :svc_on_f
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lh3/d;->captureOriginals()Z

    move-result v1

    if-eqz v1, :capture_failed

    const/4 v0, 0x0

    iput-boolean v0, p0, Lh3/d;->restored:Z
    iget v0, p0, Lh3/d;->restoreSeq:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lh3/d;->restoreSeq:I

    const-string v0, "settings put system "

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lh3/d;->k(I)I

    move-result v1

    invoke-virtual {p0, p1}, Lh3/d;->l(I)I

    move-result p1

    # Fix116: FORCED path. <=65 writes actual Hz (60 -> peak/min 60,
    # unchanged). >=120 writes 1/1 (unchanged, device max). Between
    # (e.g. 90) writes actual peak/min 90/90 so 90Hz is distinct from
    # 120Hz instead of collapsing to the same 1/1.
    const/16 v2, 0x41

    const/4 v3, 0x1

    if-le v1, v2, :cond_0

    const/16 v2, 0x78

    if-lt v1, v2, :cond_0

    const/4 p1, 0x1

    move v1, p1

    :cond_0
    # Fix186: also write user_refresh_rate. A stale user=60 left by
    # restoreOriginal capped the panel at 60 even with peak/min=1/1
    # (direct-write test: Free Fire stayed 60, no error shown).
    move v7, v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lh3/d;->c:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lh3/d;->b:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "settings put system "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lh3/d;->d:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v2, v3

    # Dravion: Shizuku-first shell execution (falls back to the original su path)
    invoke-static {v2}, Lcom/rrs/dravion/shizuku/ShizukuShell;->run([Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p0, p0, Lh3/d;->g:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object p1

    const-string v0, "Refresh rate failed, causes"

    invoke-static {v0, p1}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :capture_failed
    return-void
.end method

.method public static final g(Lh3/d;I)V
    .locals 10

    # Fix127: Service OFF hard gate at the writer itself. Every
    # rate-apply path (Accessibility, Usage poller, QS tile, Smart
    # idle/session, schedules) funnels through here; OFF = no write.
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :svc_on_g
    return-void
    :svc_on_g
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lh3/d;->captureOriginals()Z

    move-result v1

    if-eqz v1, :capture_failed

    const/4 v0, 0x0

    iput-boolean v0, p0, Lh3/d;->restored:Z
    iget v0, p0, Lh3/d;->restoreSeq:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lh3/d;->restoreSeq:I

    const-string v0, "settings put system "

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lh3/d;->k(I)I

    move-result v1

    iget-boolean v2, p0, Lh3/d;->j:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, p0, Lh3/d;->h:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lh3/d;->l(I)I

    move-result v2

    :goto_0
    iget-boolean v4, p0, Lh3/d;->j:Z

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-nez v4, :cond_2

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move p1, v5

    goto :goto_2

    :cond_2
    :goto_1
    move p1, v6

    :goto_2
    # Fix186: user_refresh_rate too (stale user=60 cap, see f()).
    move v9, v1

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lh3/d;->c:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v8, 0x20

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lh3/d;->b:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings put secure "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lh3/d;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings put system "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lh3/d;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x3

    aput-object v0, v4, v5

    # Dravion: Shizuku-first shell execution (falls back to the original su path)
    invoke-static {v4}, Lcom/rrs/dravion/shizuku/ShizukuShell;->run([Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    iget-object p0, p0, Lh3/d;->g:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object p1

    const-string v0, "Refresh rate failed, cause"

    invoke-static {v0, p1}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return-void

    :capture_failed
    return-void
.end method

.method private captureOriginals()Z
    .locals 8

    :try_start_0
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-static {v0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "dravion_refresh_originals_saved"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :capture

    const/4 v0, 0x1

    return v0

    :capture
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dravion_refresh_original_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "peak"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lh3/d;->c:Ljava/lang/String;

    invoke-static {v2, v4}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lh3/d;->saveOriginal(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dravion_refresh_original_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "user"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lh3/d;->d:Ljava/lang/String;

    invoke-static {v2, v4}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lh3/d;->saveOriginal(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dravion_refresh_original_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "min"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lh3/d;->b:Ljava/lang/String;

    invoke-static {v2, v4}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lh3/d;->saveOriginal(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dravion_refresh_original_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "global"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lh3/d;->e:Ljava/lang/String;

    invoke-static {v2, v4}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lh3/d;->saveOriginal(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dravion_refresh_original_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "secure"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lh3/d;->f:Ljava/lang/String;

    invoke-static {v2, v4}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lh3/d;->saveOriginal(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "dravion_refresh_originals_saved"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception v0

    const-string v1, "REFRESH_SWITCHER"

    const-string v2, "Could not capture original refresh settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method

.method private static saveOriginal(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_exists"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :absent

    const/4 v2, 0x1

    goto :save_presence

    :absent
    const/4 v2, 0x0

    :save_presence
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_value"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :empty

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :done

    :empty
    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :done
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private static restoreCommand(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    # Fix85: returns "true" (no-op, filtered by caller) when the current
    # settings value already matches the captured original, including
    # absent-original + absent-current (previously a delete of 0 rows).
    # p1 prefs, p2 namespace, p3 key, p4 pref prefix
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "global"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :not_global

    invoke-static {v0, p3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :have_current

    :not_global
    const-string v1, "secure"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :system

    invoke-static {v0, p3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :have_current

    :system
    invoke-static {v0, p3}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :have_current
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_exists"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :exists

    if-eqz v0, :noop

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "settings delete "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :exists
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_value"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[0-9]+(\\.[0-9]+)?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :noop

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :noop

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "settings put "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :noop
    const-string v1, "true"

    return-object v1
.end method


# virtual methods
.method public final h()V
    .locals 1

    invoke-virtual {p0}, Lh3/d;->restoreOriginal()V

    return-void
.end method

.method public final i()V
    .locals 1

    invoke-virtual {p0}, Lh3/d;->restoreOriginal()V

    return-void
.end method

.method public final restoreOriginal()V
    .locals 8

    # Fix85: submit restoration once until a rate apply clears the flag.
    # Repeated calls for unconfigured foreground apps are no-ops: no
    # shell commands, no log spam, no battery cost.
    iget-boolean v0, p0, Lh3/d;->restored:Z

    if-eqz v0, :do_restore

    return-void

    :do_restore
    iget v7, p0, Lh3/d;->restoreSeq:I

    :try_start_0
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-static {v0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "dravion_refresh_originals_saved"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :done

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "system"

    iget-object v3, p0, Lh3/d;->c:Ljava/lang/String;

    const-string v4, "dravion_refresh_original_peak"

    iget-object v5, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-static {v5, v0, v2, v3, v4}, Lh3/d;->restoreCommand(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "true"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :skip_riginal_peak

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :skip_riginal_peak

    const-string v2, "system"

    iget-object v3, p0, Lh3/d;->d:Ljava/lang/String;

    const-string v4, "dravion_refresh_original_user"

    iget-object v5, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-static {v5, v0, v2, v3, v4}, Lh3/d;->restoreCommand(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "true"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :skip_riginal_user

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :skip_riginal_user

    const-string v2, "system"

    iget-object v3, p0, Lh3/d;->b:Ljava/lang/String;

    const-string v4, "dravion_refresh_original_min"

    iget-object v5, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-static {v5, v0, v2, v3, v4}, Lh3/d;->restoreCommand(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "true"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :skip_original_min

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :skip_original_min

    const-string v2, "global"

    iget-object v3, p0, Lh3/d;->e:Ljava/lang/String;

    const-string v4, "dravion_refresh_original_global"

    iget-object v5, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-static {v5, v0, v2, v3, v4}, Lh3/d;->restoreCommand(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "true"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :skip_ginal_global

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :skip_ginal_global

    const-string v2, "secure"

    iget-object v3, p0, Lh3/d;->f:Ljava/lang/String;

    const-string v4, "dravion_refresh_original_secure"

    iget-object v5, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-static {v5, v0, v2, v3, v4}, Lh3/d;->restoreCommand(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "true"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :skip_ginal_secure

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :skip_ginal_secure

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :submit

    iget v7, p0, Lh3/d;->restoreSeq:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lh3/d;->restoreSeq:I

    const/4 v2, 0x1

    iput-boolean v2, p0, Lh3/d;->restored:Z

    const-string v2, "REFRESH_SWITCHER"

    const-string v3, "Original refresh settings already in place, skipping restoration"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :done

    :submit
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    # Mark restored before submitting so concurrent callers (poller,
    # battery, destroy) cannot submit a duplicate batch. Round2: any
    # nonzero shell result (positive exit code or negative error)
    # clears the flag so a later call retries. On the main thread the
    # batch runs async on the ShizukuShell executor (run() would
    # return 0 immediately without a result); the task clears the
    # flag on failure. Off-main it runs synchronously here.
    iget v7, p0, Lh3/d;->restoreSeq:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lh3/d;->restoreSeq:I

    const/4 v2, 0x1

    iput-boolean v2, p0, Lh3/d;->restored:Z

    const-string v5, "REFRESH_SWITCHER"

    const-string v6, "Submitting original refresh settings restoration"

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    if-ne v4, v5, :sync_restore

    new-instance v4, Lh3/d$RestoreTask;

    invoke-direct {v4, p0, v1, v7}, Lh3/d$RestoreTask;-><init>(Lh3/d;[Ljava/lang/String;I)V

    invoke-static {v4}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runTask(Ljava/lang/Runnable;)V

    goto :done

    :sync_restore
    invoke-static {v1}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runNow([Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :done

    iget v4, p0, Lh3/d;->restoreSeq:I

    if-ne v4, v7, :done

    const/4 v1, 0x0

    iput-boolean v1, p0, Lh3/d;->restored:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :done

    :catch_0
    move-exception v0

    iget v4, p0, Lh3/d;->restoreSeq:I

    if-ne v4, v7, :catch_log

    const/4 v1, 0x0

    iput-boolean v1, p0, Lh3/d;->restored:Z

    :catch_log
    const-string v1, "REFRESH_SWITCHER"

    const-string v2, "Could not restore original refresh settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method


.method public final restoreToAuto()V
    .locals 8

    # Fix127: Service OFF restore. Delete every settings key MiraHz
    # ever writes (system peak/user/min, global OnePlus enum, secure
    # refresh_rate_mode) so the display returns to system AUTO.
    # Captured-original restore could put back a forced value if the
    # capture happened while a rate was already forced; the user
    # asked for AUTO. Logs each key's value before deletion; a
    # delayed verify in DravionSmart logs the readback.
    :try_start_0
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    iget-object v2, p0, Lh3/d;->c:Ljava/lang/String;
    invoke-static {v1, v2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Service OFF restore to AUTO: peak="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " user="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v2, p0, Lh3/d;->d:Ljava/lang/String;
    invoke-static {v1, v2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " min="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v2, p0, Lh3/d;->b:Ljava/lang/String;
    invoke-static {v1, v2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " global="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v2, p0, Lh3/d;->e:Ljava/lang/String;
    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " secure="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v2, p0, Lh3/d;->f:Ljava/lang/String;
    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " -> deleting all (AUTO)"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {v0, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    # Clear captured-originals flag: next apply recaptures the
    # AUTO state instead of restoring a stale forced value.
    invoke-static {v0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dravion_refresh_originals_saved"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    const/4 v1, 0x5
    new-array v1, v1, [Ljava/lang/String;
    const/4 v2, 0x0
    const-string v3, "settings delete system peak_refresh_rate"
    aput-object v3, v1, v2
    const/4 v2, 0x1
    const-string v3, "settings delete system user_refresh_rate"
    aput-object v3, v1, v2
    const/4 v2, 0x2
    const-string v3, "settings delete system min_refresh_rate"
    aput-object v3, v1, v2
    const/4 v2, 0x3
    const-string v3, "settings delete global oneplus_screen_refresh_rate"
    aput-object v3, v1, v2
    const/4 v2, 0x4
    const-string v3, "settings delete secure refresh_rate_mode"
    aput-object v3, v1, v2
    iget v7, p0, Lh3/d;->restoreSeq:I
    add-int/lit8 v7, v7, 0x1
    iput v7, p0, Lh3/d;->restoreSeq:I
    const/4 v2, 0x1
    iput-boolean v2, p0, Lh3/d;->restored:Z
    new-instance v2, Lh3/d$RestoreTask;
    invoke-direct {v2, p0, v1, v7}, Lh3/d$RestoreTask;-><init>(Lh3/d;[Ljava/lang/String;I)V
    invoke-static {v2}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runTask(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    const-string v1, "REFRESH_SWITCHER"
    const-string v2, "Could not restore AUTO refresh settings"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method public final j()Lz3/l;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lz3/l<",
            "Ljava/lang/Integer;",
            "Lq3/e;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lh3/d;->i:Lz3/l;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "changeRefreshRate"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final k(I)I
    .locals 0

    if-lez p1, :cond_0

    return p1

    :cond_0
    iget-object p0, p0, Lh3/d;->h:Ljava/util/List;

    if-eqz p0, :empty_fallback
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :has_rates
    :empty_fallback
    const/16 p0, 0x3c
    return p0
    :has_rates
    invoke-static {p0}, Lr3/g;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final l(I)I
    .locals 0

    if-lez p1, :cond_0

    return p1

    :cond_0
    iget-object p0, p0, Lh3/d;->h:Ljava/util/List;

    if-eqz p0, :empty_fallback
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :has_rates
    :empty_fallback
    const/16 p0, 0x3c
    return p0
    :has_rates
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m()V
    .locals 6

    invoke-static {}, Lg3/d;->c()Z

    move-result v0

    invoke-static {}, Lg3/d;->a()Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-static {v2}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    iget-object v3, p0, Lh3/d;->a:Landroid/content/Context;

    const v4, 0x7f1000b4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "AUTO"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lx/d;->b(Ljava/lang/Object;)V

    invoke-static {v2}, Ls/i;->com$rrs$dravion$models$RefreshOverrides$s$valueOf(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ls/i;->a(I)I

    move-result v2

    # Fix101: AUTO (0) -> FORCED (2) on ColorOS family only.
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionRefreshMethod;->effectiveOrdinal(I)I

    move-result v2

    const/16 v3, 0x16

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_c

    if-eq v2, v4, :cond_8

    const/4 v0, 0x2

    if-eq v2, v0, :cond_4

    const/4 v0, 0x3

    if-eq v2, v0, :cond_0

    goto/16 :goto_f

    :cond_0
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-ne v0, v3, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    move v4, v5

    :goto_1
    if-eqz v4, :cond_3

    new-instance v0, Lh3/d$h;

    invoke-direct {v0, p0}, Lh3/d$h;-><init>(Lh3/d;)V

    goto/16 :goto_e

    :cond_3
    new-instance v0, Lh3/d$i;

    invoke-direct {v0, p0}, Lh3/d$i;-><init>(Lh3/d;)V

    goto/16 :goto_e

    .line 1
    :cond_4
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-ne v0, v3, :cond_6

    goto :goto_3

    :cond_6
    :goto_2
    move v4, v5

    :goto_3
    if-eqz v4, :cond_7

    new-instance v0, Lh3/d$j;

    invoke-direct {v0, p0}, Lh3/d$j;-><init>(Lh3/d;)V

    goto/16 :goto_e

    :cond_7
    new-instance v0, Lh3/d$k;

    invoke-direct {v0, p0}, Lh3/d$k;-><init>(Lh3/d;)V

    goto/16 :goto_e

    :cond_8
    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_4

    :cond_9
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-ne v0, v3, :cond_a

    goto :goto_5

    :cond_a
    :goto_4
    move v4, v5

    :goto_5
    if-eqz v4, :cond_b

    new-instance v0, Lh3/d$f;

    invoke-direct {v0, p0}, Lh3/d$f;-><init>(Lh3/d;)V

    goto/16 :goto_e

    :cond_b
    new-instance v0, Lh3/d$g;

    invoke-direct {v0, p0}, Lh3/d$g;-><init>(Lh3/d;)V

    goto/16 :goto_e

    :cond_c
    iget-object v2, p0, Lh3/d;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    if-nez v2, :cond_d

    goto :goto_6

    :cond_d
    iget v2, v2, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-ne v2, v3, :cond_e

    goto :goto_7

    :cond_e
    :goto_6
    move v4, v5

    :goto_7
    const/16 v2, 0xb

    const/16 v3, 0xc

    if-eqz v4, :cond_15

    if-nez v0, :cond_14

    if-nez v1, :cond_f

    goto :goto_8

    :cond_f
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_10

    goto :goto_a

    :cond_10
    :goto_8
    invoke-static {}, Lg3/d;->d()Z

    move-result v0

    if-eqz v0, :cond_11

    new-instance v0, Lh3/d$m;

    invoke-direct {v0, p0}, Lh3/d$m;-><init>(Lh3/d;)V

    goto :goto_e

    :cond_11
    if-nez v1, :cond_12

    goto :goto_9

    :cond_12
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_13

    new-instance v0, Lh3/d$n;

    invoke-direct {v0, p0}, Lh3/d$n;-><init>(Lh3/d;)V

    goto :goto_e

    :cond_13
    :goto_9
    new-instance v0, Lh3/d$a;

    invoke-direct {v0, p0}, Lh3/d$a;-><init>(Lh3/d;)V

    goto :goto_e

    :cond_14
    :goto_a
    new-instance v0, Lh3/d$l;

    invoke-direct {v0, p0}, Lh3/d$l;-><init>(Lh3/d;)V

    goto :goto_e

    :cond_15
    if-nez v0, :cond_1b

    if-nez v1, :cond_16

    goto :goto_b

    :cond_16
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_17

    goto :goto_d

    :cond_17
    :goto_b
    invoke-static {}, Lg3/d;->d()Z

    move-result v0

    if-eqz v0, :cond_18

    new-instance v0, Lh3/d$c;

    invoke-direct {v0, p0}, Lh3/d$c;-><init>(Lh3/d;)V

    goto :goto_e

    :cond_18
    if-nez v1, :cond_19

    goto :goto_c

    :cond_19
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_1a

    new-instance v0, Lh3/d$d;

    invoke-direct {v0, p0}, Lh3/d$d;-><init>(Lh3/d;)V

    goto :goto_e

    :cond_1a
    :goto_c
    new-instance v0, Lh3/d$e;

    invoke-direct {v0, p0}, Lh3/d$e;-><init>(Lh3/d;)V

    goto :goto_e

    :cond_1b
    :goto_d
    new-instance v0, Lh3/d$b;

    invoke-direct {v0, p0}, Lh3/d$b;-><init>(Lh3/d;)V

    .line 2
    :goto_e
    iput-object v0, p0, Lh3/d;->i:Lz3/l;

    :goto_f
    return-void
.end method
