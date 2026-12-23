.class public final Lcom/rrs/dravion/ui/DravionAccent$RetintListener;
.super Ljava/lang/Object;
.source "DravionAccent.java"

.implements Ljava/lang/Runnable;

.field private final contextRef:Ljava/lang/ref/WeakReference;
.field private final rootRef:Ljava/lang/ref/WeakReference;
.field private lastRun:J

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAccent$RetintListener;->contextRef:Ljava/lang/ref/WeakReference;
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAccent$RetintListener;->rootRef:Ljava/lang/ref/WeakReference;
    # Fix29: lastRun defaults to 0; const-wide v0 with .locals 1
    # overwrote p0 (v1) as wide-pair second half -> VerifyError.
    return-void
.end method

.method public run()V
    .locals 3
    # Fix27: one-shot retint posted to the root view. The Fix26 version
    # was an OnGlobalLayoutListener that re-walked the whole tree on
    # every layout pass (throttled to 400ms) and was never removed.
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAccent$RetintListener;->contextRef:Ljava/lang/ref/WeakReference;
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/Context;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAccent$RetintListener;->rootRef:Ljava/lang/ref/WeakReference;
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    if-eqz v1, :done
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionAccent;->retintTree(Landroid/content/Context;Landroid/view/View;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method
