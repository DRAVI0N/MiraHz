.class public final Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;
.super Ljava/lang/Object;
.source "DravionMotion.java"
.implements Landroid/view/View$OnScrollChangeListener;

# Fix141: on scroll, cancel entrance/stagger/press animations in
# the scrolled content and restore identity transform + pressed
# state. Entrance runs once on page change (MainUi.applyPage);
# scrolling must never replay or freeze it mid-flight, which read
# as duplicated ghost text/cards in the user video. resetTree
# only touches views actually transformed/pressed.

.field private lastReset:J

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onScrollChange(Landroid/view/View;IIII)V
    .locals 6
    if-eqz p1, :done
    :try_start
    # Throttle: at most one tree walk per 120ms per scroller.
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;->lastReset:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 0x78
    cmp-long v4, v0, v2
    if-ltz v4, :done_try
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;->lastReset:J
    const/4 v5, 0x0
    invoke-static {p1, v5}, Lcom/rrs/dravion/ui/DravionMotion;->resetTree(Landroid/view/View;I)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v5
    :done
    return-void
.end method
