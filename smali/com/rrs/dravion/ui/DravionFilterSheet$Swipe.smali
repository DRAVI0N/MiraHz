.class final Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;
.super Ljava/lang/Object;
.source "DravionFilterSheet.java"
.implements Landroid/view/View$OnTouchListener;

# Fix163: swipe-down-to-discard on the filter sheet handle /
# title / message / root non-chip area only. Never attached to
# a chip or the NestedScrollView, so it cannot eat chip taps.
# Returns true so the gesture is tracked to MOVE; a plain tap
# on the title/handle area does nothing (as before).

.field private final sheet:Lcom/rrs/dravion/ui/DravionFilterSheet;
.field private downY:F
.field private fired:Z

.method constructor <init>(Lcom/rrs/dravion/ui/DravionFilterSheet;)V
    .registers 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;->sheet:Lcom/rrs/dravion/ui/DravionFilterSheet;
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7
    const/4 v0, 0x1
    if-eqz p2, :done
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    if-nez v1, :check_move
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iput v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;->downY:F
    const/4 v1, 0x0
    iput-boolean v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;->fired:Z
    goto :done
    :check_move
    const/4 v2, 0x2
    if-ne v1, v2, :done
    iget-boolean v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;->fired:Z
    if-nez v1, :done
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iget v2, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;->downY:F
    sub-float/2addr v1, v2
    const/high16 v2, 0x430c0000
    cmpg-float v1, v1, v2
    if-lez v1, :done
    const/4 v1, 0x1
    iput-boolean v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;->fired:Z
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;->sheet:Lcom/rrs/dravion/ui/DravionFilterSheet;
    if-eqz v1, :done
    invoke-virtual {v1}, Lcom/rrs/dravion/ui/DravionFilterSheet;->discard()V
    :done
    return v0
.end method
