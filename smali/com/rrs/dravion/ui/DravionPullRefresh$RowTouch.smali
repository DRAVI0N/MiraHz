.class public final Lcom/rrs/dravion/ui/DravionPullRefresh$RowTouch;
.super Ljava/lang/Object;
.source "DravionPullRefresh.java"
.implements Landroid/view/View$OnTouchListener;

# Fix173: category rows (b3/a.getView) are clickable with an
# OnClickListener, so they consume every touch and the
# ListView pull listener never sees the gesture. This row
# listener chains the Motion press listener (keyed tag,
# ripple/scale/haptic unchanged) and forwards the same event
# to the category pull-to-refresh. Returns false so the row
# click and ListView scrolling behave exactly as before.

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6
    const/4 v0, 0x0
    if-eqz p1, :done
    if-eqz p2, :done
    :try_start
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    if-eqz v1, :forward
    const-string v2, "dr_motion_touch_tag"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :forward
    invoke-virtual {p1, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :forward
    instance-of v2, v1, Landroid/view/View$OnTouchListener;
    if-eqz v2, :forward
    check-cast v1, Landroid/view/View$OnTouchListener;
    invoke-interface {v1, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    :forward
    invoke-static {p1, p2}, Lcom/rrs/dravion/ui/DravionPullRefresh;->onCatRowTouch(Landroid/view/View;Landroid/view/MotionEvent;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    :done
    return v0
.end method
