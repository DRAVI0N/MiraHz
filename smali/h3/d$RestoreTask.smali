.class public final Lh3/d$RestoreTask;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final owner:Lh3/d;

.field public final cmds:[Ljava/lang/String;

.field public final seq:I


# direct methods
.method public constructor <init>(Lh3/d;[Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/d$RestoreTask;->owner:Lh3/d;

    iput-object p2, p0, Lh3/d$RestoreTask;->cmds:[Ljava/lang/String;

    iput p3, p0, Lh3/d$RestoreTask;->seq:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lh3/d$RestoreTask;->owner:Lh3/d;

    iget v1, v0, Lh3/d;->restoreSeq:I

    iget v2, p0, Lh3/d$RestoreTask;->seq:I

    # Superseded by a newer apply/restore while queued: skip, the
    # newer state owns the flag and the settings.
    if-ne v1, v2, :done

    iget-object v1, p0, Lh3/d$RestoreTask;->cmds:[Ljava/lang/String;

    invoke-static {v1}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runNow([Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :done

    # Any nonzero result (positive exit code or negative error)
    # clears restored, but only if this generation is still current.
    iget-object v0, p0, Lh3/d$RestoreTask;->owner:Lh3/d;

    iget v2, v0, Lh3/d;->restoreSeq:I

    iget v3, p0, Lh3/d$RestoreTask;->seq:I

    if-ne v2, v3, :done

    const/4 v1, 0x0

    iput-boolean v1, v0, Lh3/d;->restored:Z

    const-string v1, "REFRESH_SWITCHER"

    const-string v2, "Original refresh restoration failed; will retry on next dispatch"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :done

    :catch_0
    move-exception v0

    iget-object v1, p0, Lh3/d$RestoreTask;->owner:Lh3/d;

    iget v2, v1, Lh3/d;->restoreSeq:I

    iget v3, p0, Lh3/d$RestoreTask;->seq:I

    if-ne v2, v3, :catch_log

    const/4 v2, 0x0

    iput-boolean v2, v1, Lh3/d;->restored:Z

    :catch_log
    const-string v1, "REFRESH_SWITCHER"

    const-string v2, "Could not restore original refresh settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method
