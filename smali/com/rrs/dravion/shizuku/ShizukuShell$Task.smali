.class final Lcom/rrs/dravion/shizuku/ShizukuShell$Task;
.super Ljava/lang/Object;
.source "ShizukuShell.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final cmds:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/shizuku/ShizukuShell$Task;->cmds:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/ShizukuShell$Task;->cmds:[Ljava/lang/String;

    invoke-static {v0}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runNow([Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "ShizukuShell"

    const-string v2, "queued command failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
