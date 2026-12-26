.class public final Lcom/rrs/dravion/shizuku/ShizukuShell;
.super Ljava/lang/Object;
.source "ShizukuShell.java"

# Dravion: reusable Shizuku-backed shell execution.
#   run(String[])     entry point used by the refresh strategies.  On the main thread the
#                     commands are queued on a single worker (UI is never blocked).
#   runNow(String[])  Shizuku first (sh -c <cmd> as ADB shell), original su path as fallback.
# exec() return values: >= 0 process exit code, -1 Shizuku error, -2 timeout (8 s).


# static fields
.field private static final executor:Ljava/util/concurrent/ExecutorService;

# Fix204: overlay panel/dump probes run on their own worker so a
# slow shell write (or wireless connect) can never queue-delay
# the overlay, and overlay dumpsys never delays rate writes.
.field private static final overlayExecutor:Ljava/util/concurrent/ExecutorService;

# Fix184: failure toast at most once a minute.
.field private static lastFailureToast:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/shizuku/ShizukuShell;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/shizuku/ShizukuShell;->overlayExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private static drain(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 8

    # Always read the stream to EOF so the pipe cannot block the remote process.
    # Keep up to 8192 bytes of output for logging.
    const-string v0, ""

    if-nez p0, :cond_ok

    return-object v0

    :cond_ok
    :try_start_0
    const/16 v0, 0x400

    new-array v1, v0, [B

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    :cond_loop
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-ltz v4, :cond_end

    const/16 v5, 0x2000

    if-ge v3, v5, :cond_loop

    sub-int/2addr v5, v3

    if-le v4, v5, :cond_append
    move v4, v5

    :cond_append
    new-instance v6, Ljava/lang/String;

    const/4 v7, 0x0

    invoke-direct {v6, v1, v7, v4}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v3, v4

    goto :cond_loop

    :cond_end
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const-string v0, "<io error>"

    return-object v0
.end method

.method private static logResult(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shell rc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " cmd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " out="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " err="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShizukuShell"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static exec(Ljava/lang/String;)I
    .locals 2

    invoke-static {p0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->execOnce(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :done

    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->hasPermission()Z

    move-result v1

    if-eqz v1, :done

    const-string v1, "ShizukuShell"

    const-string v0, "Shell process failed; retrying with a fresh process"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->execOnce(Ljava/lang/String;)I

    move-result v0

    :done
    return v0
.end method

.method private static execOnce(Ljava/lang/String;)I
    .locals 7

    const/4 v0, -0x1

    :try_start_0
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "sh"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "-c"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    aput-object p0, v1, v2

    const/4 v2, 0x0

    invoke-static {v1, v2, v2}, Lrikka/shizuku/Shizuku;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lrikka/shizuku/ShizukuRemoteProcess;

    move-result-object v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x8

    invoke-virtual {v1, v4, v5, v3}, Lrikka/shizuku/ShizukuRemoteProcess;->waitForTimeout(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-nez v3, :cond_done

    invoke-virtual {v1}, Lrikka/shizuku/ShizukuRemoteProcess;->destroy()V

    const-string v3, ""

    const/4 v4, -0x2

    invoke-static {p0, v4, v3, v3}, Lcom/rrs/dravion/shizuku/ShizukuShell;->logResult(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_done
    invoke-virtual {v1}, Lrikka/shizuku/ShizukuRemoteProcess;->exitValue()I

    move-result v0

    invoke-virtual {v1}, Lrikka/shizuku/ShizukuRemoteProcess;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lcom/rrs/dravion/shizuku/ShizukuShell;->drain(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lrikka/shizuku/ShizukuRemoteProcess;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-static {v4}, Lcom/rrs/dravion/shizuku/ShizukuShell;->drain(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lrikka/shizuku/ShizukuRemoteProcess;->destroy()V

    invoke-static {p0, v0, v3, v4}, Lcom/rrs/dravion/shizuku/ShizukuShell;->logResult(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    const-string v2, "ShizukuShell"

    const-string v3, "Shizuku exec failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, -0x1

    return v0
.end method

.method public static run([Ljava/lang/String;)I
    .locals 3

    if-nez p0, :cond_nn

    const/4 v0, 0x0

    return v0

    :cond_nn
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_direct

    sget-object v0, Lcom/rrs/dravion/shizuku/ShizukuShell;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/rrs/dravion/shizuku/ShizukuShell$Task;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/shizuku/ShizukuShell$Task;-><init>([Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    return v0

    :cond_direct
    invoke-static {p0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runNow([Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static runTask(Ljava/lang/Runnable;)V
    .locals 1

    # Queue a caller-owned task on the same single worker as run(),
    # preserving shell command ordering. Used when the caller needs
    # the async result (restore flag clearing on failure).
    sget-object v0, Lcom/rrs/dravion/shizuku/ShizukuShell;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static runOverlayTask(Ljava/lang/Runnable;)V
    .locals 1

    # Fix204: dedicated overlay worker (see overlayExecutor).
    sget-object v0, Lcom/rrs/dravion/shizuku/ShizukuShell;->overlayExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static runNow([Ljava/lang/String;)I
    .locals 6

    # Fix202 ANR guard: shell/connect/mDNS/grant waits must never
    # run on the main thread. Queue on the worker like run().
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    if-ne v0, v1, :anr202_runnow_bg
    const-string v0, "ShizukuShell"
    const-string v1, "runNow on main thread queued in background (ANR guard)"
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    invoke-static {p0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->run([Ljava/lang/String;)I
    move-result v0
    return v0
    :anr202_runnow_bg

    # Fix197: chosen Wireless writer first; fallback below truthful.
    invoke-static {}, Lcom/rrs/dravion/ui/DravionWriterChoice;->isWirelessChoice()Z
    move-result v0
    if-eqz v0, :writer_normal
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->runCommands([Ljava/lang/String;)I
    move-result v0
    if-nez v0, :writer_wireless_fallback
    return v0
    :writer_wireless_fallback
    const-string v1, "Rate writer: chosen Wireless failed, falling back to other ready writer"
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->logFallback(Ljava/lang/String;)V
    :writer_normal
    # Fix184: whitelisted refresh-rate batches write directly
    # when Modify system settings is on (no Shizuku needed).
    # Anything else returns NOT_HANDLED and keeps this path.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->tryDirect([Ljava/lang/String;)I
    move-result v0
    const/16 v1, -0x3e7
    if-eq v0, v1, :direct_not_handled
    return v0
    :direct_not_handled

    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->hasPermission()Z

    move-result v0

    if-eqz v0, :fallback

    const/4 v4, 0x0

    const/4 v1, 0x0

    array-length v2, p0

    :command_loop
    if-ge v1, v2, :commands_done

    aget-object v3, p0, v1

    invoke-static {v3}, Lcom/rrs/dravion/shizuku/ShizukuShell;->exec(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :fallback

    if-eqz v5, :command_next

    move v4, v5

    :command_next
    add-int/lit8 v1, v1, 0x1

    goto :command_loop

    :commands_done
    if-nez v4, :command_failed

    return v4

    :command_failed
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuShell;->notifyFailure()V

    return v4

    :fallback
    # Fix191: Shizuku unavailable -> Wireless debugging writer.
    # NOT_HANDLED (-999) when not paired, then original su path.
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->runCommands([Ljava/lang/String;)I
    move-result v0
    const/16 v1, -0x3e7
    if-eq v0, v1, :wireless_not_handled
    if-nez v0, :wireless_failed
    return v0
    :wireless_failed
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuShell;->notifyFailure()V
    return v0
    :wireless_not_handled
    sget-object v0, Lp3/c$o;->d:Lp3/c$p;

    invoke-virtual {v0, p0}, Lp3/c$p;->a(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :fallback_failed

    return v0

    :fallback_failed
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuShell;->notifyFailure()V

    return v0
.end method

.method public static captureShizukuOnly(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    const/4 v0, 0x1
    const/16 v1, 0x8
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/shizuku/ShizukuShell;->captureInternal(Ljava/lang/String;ZI)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static captureOverlayFast(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    # Fix204: overlay probe capture. Shizuku-authorized only, 2s
    # cap, and NEVER triggers a Wireless connect: chosen-Wireless
    # capture ran full connect/auto-enable rounds (tens of
    # seconds, phone log overlay panel error raw=-1) while the
    # overlay label stayed stale. No Shizuku = null immediately,
    # Auto overlay falls back to Live at once.
    const/4 v0, 0x0
    const/4 v1, 0x2
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/shizuku/ShizukuShell;->captureInternal(Ljava/lang/String;ZI)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static captureInternal(Ljava/lang/String;ZI)Ljava/lang/String;
    .locals 8

    # Fix202 ANR guard: capture waits up to 8s per shell process
    # (and wireless connect far longer). Refuse on main thread;
    # callers fall back instead of freezing input.
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    if-ne v0, v1, :anr202_capture_bg
    const-string v0, "ShizukuShell"
    const-string v1, "capture on main thread refused (ANR guard)"
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0x0
    return-object v0
    :anr202_capture_bg

    # Fix197: chosen Wireless writer serves capture first.
    # Fix204: overlay fast capture (p1=0) skips Wireless entirely.
    if-eqz p1, :capture_normal
    invoke-static {}, Lcom/rrs/dravion/ui/DravionWriterChoice;->isWirelessChoice()Z
    move-result v0
    if-eqz v0, :capture_normal
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->capture(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :capture_normal
    return-object v0
    :capture_normal
    # Fix89: Shizuku-authorized-only capture for the refresh-rate
    # overlay toggle. Never falls back to su. Returns
    # "rc\nstdout\nstderr", or null when Shizuku is not authorized.
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->hasPermission()Z
    move-result v0
    if-nez v0, :authorized
    if-nez p1, :capture_wireless_fallback
    const/4 v0, 0x0
    return-object v0
    :capture_wireless_fallback
    # Fix191: paired Wireless debugging serves capture too (same
    # shell identity, never su). Null when not paired.
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->capture(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :authorized
    const/4 v0, -0x1
    const-string v1, ""
    const-string v2, ""
    :try_capture_start
    const/4 v3, 0x3
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0x0
    const-string v5, "sh"
    aput-object v5, v3, v4
    const/4 v4, 0x1
    const-string v5, "-c"
    aput-object v5, v3, v4
    const/4 v4, 0x2
    aput-object p0, v3, v4
    const/4 v4, 0x0
    invoke-static {v3, v4, v4}, Lrikka/shizuku/Shizuku;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lrikka/shizuku/ShizukuRemoteProcess;
    move-result-object v3
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    int-to-long v5, p2
    invoke-virtual {v3, v5, v6, v4}, Lrikka/shizuku/ShizukuRemoteProcess;->waitForTimeout(JLjava/util/concurrent/TimeUnit;)Z
    move-result v4
    if-nez v4, :capture_done
    invoke-virtual {v3}, Lrikka/shizuku/ShizukuRemoteProcess;->destroy()V
    const/4 v0, -0x2
    const-string v2, "timeout after 8s"
    goto :capture_result
    :capture_done
    invoke-virtual {v3}, Lrikka/shizuku/ShizukuRemoteProcess;->exitValue()I
    move-result v0
    invoke-virtual {v3}, Lrikka/shizuku/ShizukuRemoteProcess;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/shizuku/ShizukuShell;->drain(Ljava/io/InputStream;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v3}, Lrikka/shizuku/ShizukuRemoteProcess;->getErrorStream()Ljava/io/InputStream;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/shizuku/ShizukuShell;->drain(Ljava/io/InputStream;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v3}, Lrikka/shizuku/ShizukuRemoteProcess;->destroy()V
    :capture_result
    invoke-static {p0, v0, v1, v2}, Lcom/rrs/dravion/shizuku/ShizukuShell;->logResult(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "\n"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    return-object v3
    :try_capture_end
    .catchall {:try_capture_start .. :try_capture_end} :capture_catch
    :capture_catch
    move-exception v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "-1\n\n"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    return-object v4
.end method

.method private static notifyFailure()V
    .locals 6

    # Fix184: dedupe - one failure toast per minute, not per dispatch.
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    sget-wide v2, Lcom/rrs/dravion/shizuku/ShizukuShell;->lastFailureToast:J
    sub-long v2, v0, v2
    const-wide/32 v4, 0xea60
    cmp-long v2, v2, v4
    if-gez v2, :toast_ok
    return-void
    :toast_ok
    sput-wide v0, Lcom/rrs/dravion/shizuku/ShizukuShell;->lastFailureToast:J

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/rrs/dravion/shizuku/ShizukuShell$ErrorToast;

    invoke-direct {v1}, Lcom/rrs/dravion/shizuku/ShizukuShell$ErrorToast;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
