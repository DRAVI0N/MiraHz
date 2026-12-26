.class public final Lcom/rrs/dravion/ui/DravionUi$SeekLock;
.super Ljava/lang/Object;
.source "DravionUi.java"

# Fix140: slider touch lock. While a SeekBar is being dragged,
# no parent (ScrollView / NestedScrollView / sheet container)
# may intercept the gesture, so a vertical wobble cannot scroll
# the page or dismiss the sheet mid-drag. Returns false so the
# SeekBar itself still receives every event normally.

.implements Landroid/view/View$OnTouchListener;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3
    const/4 v0, 0x0
    if-eqz p1, :done
    if-eqz p2, :done
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    # ACTION_DOWN=0 / ACTION_MOVE=2 lock, UP=1 / CANCEL=3 unlock
    if-eqz v1, :lock
    const/4 v2, 0x2
    if-eq v1, v2, :lock
    const/4 v2, 0x1
    if-eq v1, v2, :unlock
    const/4 v2, 0x3
    if-ne v1, v2, :done
    :unlock
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionUi;->lockSeekParents(Landroid/view/View;Z)V
    goto :done
    :lock
    const/4 v1, 0x1
    invoke-static {p1, v1}, Lcom/rrs/dravion/ui/DravionUi;->lockSeekParents(Landroid/view/View;Z)V
    :done
    return v0
.end method
