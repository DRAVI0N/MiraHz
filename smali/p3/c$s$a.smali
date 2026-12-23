.class public Lp3/c$s$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lp3/c$s;->i()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lp3/c$s;


# direct methods
.method public constructor <init>(Lp3/c$s;)V
    .locals 0

    iput-object p1, p0, Lp3/c$s$a;->d:Lp3/c$s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lp3/c$s$a;->d:Lp3/c$s;

    iget-object v0, v0, Lp3/c$d;->C:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lp3/c$s$a;->d:Lp3/c$s;

    iget v1, v1, Lp3/c$d;->x:I

    if-lez v1, :cond_0

    iget-object v1, p0, Lp3/c$s$a;->d:Lp3/c$s;

    iget-object v1, v1, Lp3/c$d;->d:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lp3/c$s$a;->d:Lp3/c$s;

    .line 1
    invoke-virtual {v1}, Lp3/c$s;->q()V

    .line 2
    iget-object p0, p0, Lp3/c$s$a;->d:Lp3/c$s;

    .line 3
    iget-object p0, p0, Lp3/c$s;->L:Landroid/os/HandlerThread;

    .line 4
    invoke-virtual {p0}, Landroid/os/HandlerThread;->quitSafely()Z

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
