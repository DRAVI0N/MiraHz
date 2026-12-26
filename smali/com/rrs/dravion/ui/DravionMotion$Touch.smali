.class public final Lcom/rrs/dravion/ui/DravionMotion$Touch;
.super Ljava/lang/Object;
.source "DravionMotion.java"
.implements Landroid/view/View$OnTouchListener;

.field private downX:F

.field private downY:F

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5
    const/4 v0, 0x0
    if-eqz p1, :done
    if-eqz p2, :done
    :try_start
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    if-nez v1, :check_up
    # ACTION_DOWN: pressed state (ripple), haptic, press scale
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F
    move-result v4
    iput v4, p0, Lcom/rrs/dravion/ui/DravionMotion$Touch;->downX:F
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F
    move-result v1
    iput v1, p0, Lcom/rrs/dravion/ui/DravionMotion$Touch;->downY:F
    invoke-virtual {p1, v4, v1}, Landroid/view/View;->drawableHotspotChanged(FF)V
    const/4 v1, 0x1
    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :scale_down
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMotion;->hapticsEnabled(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :scale_down
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMotion;->hapticLevel(Landroid/content/Context;)I
    move-result v2
    const/4 v3, 0x3
    if-nez v2, :check_med
    goto :haptic
    :check_med
    const/4 v3, 0x1
    const/4 v4, 0x1
    if-eq v2, v4, :haptic
    const/16 v3, 0x10
    :haptic
    invoke-virtual {p1, v3}, Landroid/view/View;->performHapticFeedback(I)Z
    :scale_down
    # Fix133: press cancels a running entrance/stagger animator;
    # clear its alpha/translation so the row cannot freeze offset
    # and translucent (ghost text) under the press scale.
    const/high16 v1, 0x3f800000
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V
    const/4 v1, 0x0
    int-to-float v1, v1
    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationX(F)V
    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationY(F)V
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const v2, 0x3f7851ec    # 0.97f
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const-wide/16 v2, 0x64
    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V
    # Fix141: non-clickable rows/tiles (Touch Adaptive LTPO row,
    # adapter tiles) never receive UP/CANCEL because the touch
    # target is dropped after DOWN -- pressed ripple + scale froze
    # on screen (user: hang, ripple never disappears). Auto-release
    # after 600ms; a real UP release runs first and this reset is
    # then a harmless identity restore.
    new-instance v1, Lcom/rrs/dravion/ui/DravionMotion$Reset;
    invoke-direct {v1, p1}, Lcom/rrs/dravion/ui/DravionMotion$Reset;-><init>(Landroid/view/View;)V
    const-wide/16 v2, 0x258
    invoke-virtual {p1, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :done_try
    :check_up
    const/4 v2, 0x1
    if-eq v1, v2, :release
    const/4 v2, 0x3
    if-eq v1, v2, :cancel_release
    const/4 v2, 0x2
    if-ne v1, v2, :done_try
    # Fix56: ACTION_MOVE releases only after real movement
    # (>48px), so a tap's ripple/scale is not cancelled by tiny
    # finger drift; scrolling still releases.
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F
    move-result v2
    iget v3, p0, Lcom/rrs/dravion/ui/DravionMotion$Touch;->downX:F
    sub-float/2addr v2, v3
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 0x42400000    # 48.0f
    cmpg-float v2, v2, v3
    if-gtz v2, :cancel_release
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iget v3, p0, Lcom/rrs/dravion/ui/DravionMotion$Touch;->downY:F
    sub-float/2addr v2, v3
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 0x42400000    # 48.0f
    cmpg-float v2, v2, v3
    if-lez v2, :done_try
    :cancel_release
    # Fix141: scroll intercept / cancel = instant reset, NO
    # overshoot animator. The animated release ran while the page
    # scrolled, drawing the row twice (ghost duplicate text).
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMotion;->resetView(Landroid/view/View;)V
    goto :done_try
    :release
    const/4 v1, 0x0
    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const/high16 v2, 0x3f800000
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const/4 v2, 0x0
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const-wide/16 v2, 0x64
    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    new-instance v2, Landroid/view/animation/OvershootInterpolator;
    const v3, 0x40000000
    invoke-direct {v2, v3}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    :done
    return v0
.end method
