.class public final Lcom/rrs/dravion/ui/DravionPullRefresh;
.super Ljava/lang/Object;
.source "DravionPullRefresh.java"
.implements Landroid/view/View$OnTouchListener;
.implements Ljava/lang/Runnable;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;

# Fix173 debug: category rows are clickable (b3/a.getView
# setClickable + OnClickListener), so they consume the touch
# and the ListView OnTouchListener installed by
# DravionCategoryUi.install never sees the pull gesture --
# pull-to-refresh was dead on every category page. Rows now
# forward touches here via DravionPullRefresh$RowTouch.
# Reload is a single synchronous replace path (no background
# warm thread, no generation slot): the Fix172 background
# warm + generation gate could discard the reload as stale
# after a tab/category switch cancelled the generation,
# leaving a duplicate-looking stale list then an empty one.
#
# Fix171: pull-to-refresh with the waveform pill (Fix170 spinner
# replaced). Same refresh logic: touch listener on the list/grid,
# triggers only at the very top with the header fully expanded
# past a 72dp pull, installed-apps query warmed on a background
# thread, then the existing ViewModel reload on the main thread
# (LiveData setValue requires it). Repeat pulls while refreshing
# are ignored; the listener always returns false so scrolling,
# clicks and header collapse are untouched.
#
# The pill gets its own space: pulling grows the list top padding
# by up to 44dp in step with the finger (wave draws with the
# pull), so the list moves down and the pill sits in the gap
# below the header card, never covering a row. While loading the
# wave loops; on success a tick shows briefly, then the pill
# fades and the space collapses. Scrolling during a refresh
# moves the pill up with the content (translationY = -offset),
# under the header, keeping its gap to the first row.
# Programmatic entry points (showLoadingOnly / forceReload /
# finishIfLoadingOnly) serve the App List first-load / empty-list
# reload: pill while loading, reload if the list stays empty.

# Fix174: duplicate 1DM + huge blank gap. Gap root: basePad
# was captured from live paddingTop-space and reset to -1
# after every reset, so any inflated padding became the new
# base; setTopPaddingPx same-value guard then never rewrote
# it and applyGridNow preserved a positive first-row delta.
# Now base is the known measured base, space is clamped,
# every finish/fail/cancel/page-leave resets padding +
# position, and onScrollOffset heals any leftover gap.
.field private static appPull:Lcom/rrs/dravion/ui/DravionPullRefresh;
.field private static catPull:Lcom/rrs/dravion/ui/DravionPullRefresh;
# Fix172: one load at a time across every page/instance.
# sActiveGen is the only generation allowed to apply its
# result; a cancelled/superseded load's late result is stale
# and ignored instead of appending/replacing out of order.
.field private static sActiveGen:I
.field private static sNextGen:I
.field private gen:I
.field private cancelled:Z
.field private fadeRunnable:Ljava/lang/Runnable;
.field private final activity:Landroid/app/Activity;
.field private final header:Landroid/view/View;
.field private final pill:Lcom/rrs/dravion/ui/DravionWavePill;
.field private final mode:I
.field private final target:Landroid/widget/AbsListView;
.field private fraction:F
.field private eligible:Z
.field private startX:F
.field private startY:F
.field private refreshing:Z
.field private reloadInFlight:Z
.field private visualActive:Z
.field private finishing:Z
.field private basePad:I
.field private space:I
.field private scrollOffset:I
.field private spaceAnimator:Landroid/animation/ValueAnimator;
.field private animFrom:I
.field private animTo:I
.field private animKind:I

.method public constructor <init>(Landroid/app/Activity;Landroid/view/View;Lcom/rrs/dravion/ui/DravionWavePill;ILandroid/widget/AbsListView;)V
    .registers 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->header:Landroid/view/View;
    iput-object p3, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    iput p4, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->mode:I
    iput-object p5, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->target:Landroid/widget/AbsListView;
    const/4 v0, -0x1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    if-eqz p4, :app_mode
    sput-object p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->catPull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    goto :done
    :app_mode
    sput-object p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->appPull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    :done
    return-void
.end method

.method public setFraction(F)V
    .registers 2
    iput p1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->fraction:F
    return-void
.end method

.method public static onAppListScrollOffset(I)V
    .registers 2
    sget-object v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->appPull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    if-eqz v0, :done
    invoke-virtual {v0, p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->onScrollOffset(I)V
    :done
    return-void
.end method

.method public onScrollOffset(I)V
    .registers 8
    iput p1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->scrollOffset:I
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    if-nez v0, :visual
    # Fix174 healGap: idle list at the top must sit exactly
    # at base padding. Any leftover inflated padding or a
    # first row below paddingTop (blank gap) is reset here,
    # so the gap cannot persist or grow between pulls.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->target:Landroid/widget/AbsListView;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I
    move-result v1
    # Fix176: -1 phantom first row is also at top; == 0 gate
    # bypassed this heal and the gap persisted.
    if-gtz v1, :done
    iget v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    if-ltz v1, :child_check
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getPaddingTop()I
    move-result v2
    if-ne v2, v1, :heal_space
    # Fix177: idle list must also have zero pull translation
    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F
    move-result v2
    const/4 v3, 0x0
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-eqz v2, :child_check
    :heal_space
    const/4 v2, 0x0
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionPullRefresh;->applySpace(I)V
    :child_check
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done
    invoke-virtual {v1}, Landroid/view/View;->getTop()I
    move-result v1
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getPaddingTop()I
    move-result v2
    add-int/lit8 v2, v2, 0x2
    if-le v1, v2, :done
    const/4 v1, 0x0
    # Fix176: setSelection, never setSelectionFromTop on the
    # GridView (touch-mode selection -1 -> phantom row -1).
    invoke-virtual {v0, v1}, Landroid/widget/AdapterView;->setSelection(I)V
    goto :done
    :visual
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    const/16 v2, 0x78
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I
    move-result v2
    neg-int v2, v2
    int-to-float v2, v2
    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V
    :done
    return-void
.end method

.method private atTop()Z
    .registers 5
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->target:Landroid/widget/AbsListView;
    if-eqz v0, :no
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I
    move-result v1
    if-gtz v1, :no
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :yes
    invoke-virtual {v1}, Landroid/view/View;->getTop()I
    move-result v1
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getPaddingTop()I
    move-result v2
    add-int/lit8 v2, v2, -0x2
    if-lt v1, v2, :no
    :yes
    const/4 v0, 0x1
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method

.method private headerExpanded()Z
    .registers 4
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->mode:I
    if-nez v0, :category
    invoke-static {}, Lcom/rrs/dravion/ui/DravionMainUi;->headerExpanded()Z
    move-result v0
    return v0
    :category
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->fraction:F
    const/4 v1, 0x0
    int-to-float v1, v1
    cmpl-float v2, v0, v1
    if-nez v2, :no
    const/4 v0, 0x1
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method

.method private spacePx()I
    .registers 4
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    # Fix172: 52dp = 8dp gap below header + 40dp pill + 4dp
    # clear above the first row (own space, never covers it)
    const/16 v1, 0x34
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    return v0
.end method

.method private captureBase()V
    .registers 6
    # Fix174: base is known, never captured from live
    # padding (inflated padding must not become the base).
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->mode:I
    if-nez v0, :cat_base
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAppList;->topPaddingPx(Landroid/content/Context;)I
    move-result v1
    iput v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    goto :position
    :cat_base
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    if-gez v0, :position
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->target:Landroid/widget/AbsListView;
    if-eqz v0, :position
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getPaddingTop()I
    move-result v1
    # Fix177: space is translationY, paddingTop IS the base
    if-gez v1, :cat_base_ready
    const/4 v1, 0x0
    :cat_base_ready
    iput v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    :position
    # pill just below the header card, never behind it/status bar
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->header:Landroid/view/View;
    if-eqz v1, :done
    invoke-virtual {v1}, Landroid/view/View;->getBottom()I
    move-result v1
    if-lez v1, :done
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    instance-of v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v3, :done
    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    const/16 v4, 0x8
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    add-int/2addr v1, v3
    iput v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :done
    return-void
.end method

.method private applySpace(I)V
    .registers 8
    # Fix177 ROOT (duplicate/ghost rows + not smooth, worst
    # on the second Others pull): pull space used to grow
    # AbsListView paddingTop every finger MOVE / animator
    # frame. AbsListView layoutChildren in its default mode
    # anchors on the existing first child top, NOT the new
    # paddingTop, so rows did not move with the finger and
    # the pill overlapped row 1; then the reload
    # notifyDataSetChanged layout filled from the inflated
    # padding and every row jumped down at once, and the
    # fade/reset (padding shrink anchored, then
    # setSelection(0)) jumped them back up. Jump + rebind
    # every frame reads as every app duplicated/ghosted.
    # Fix: paddingTop stays at the known base forever; the
    # reserved pill space is target translationY, a pure
    # draw transform: rows follow the finger and the
    # animator smoothly, no relayout, no rebind, notify
    # layout cannot jump them, first and second pull are
    # identical because no layout state is left behind.
    if-gez p1, :clamp_high
    const/4 p1, 0x0
    :clamp_high
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->spacePx()I
    move-result v0
    if-le p1, v0, :clamp_done
    move p1, v0
    :clamp_done
    iput p1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->space:I
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->target:Landroid/widget/AbsListView;
    if-eqz v1, :done
    int-to-float v2, p1
    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    if-ltz v0, :done
    invoke-virtual {v1}, Landroid/widget/AbsListView;->getPaddingTop()I
    move-result v2
    if-eq v2, v0, :done
    invoke-virtual {v1}, Landroid/widget/AbsListView;->getPaddingLeft()I
    move-result v2
    invoke-virtual {v1}, Landroid/widget/AbsListView;->getPaddingRight()I
    move-result v3
    invoke-virtual {v1}, Landroid/widget/AbsListView;->getPaddingBottom()I
    move-result v4
    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/widget/AbsListView;->setPadding(IIII)V
    :done
    return-void
.end method

# Fix174: sync known base + heal inflated padding. Called
# on every header measure / grid apply, not only when the
# measured value changes.
.method public healPadding(I)V
    .registers 4
    if-lez p1, :done
    iput p1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    if-eqz v0, :heal_idle
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->reapplySpace()V
    goto :done
    :heal_idle
    const/4 v0, 0x0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->applySpace(I)V
    :done
    return-void
.end method

# External padding resets (grid/list toggle) restore the base
# padding; re-add the reserved pill space on top of it.
.method public reapplySpace()V
    .registers 3
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    if-eqz v0, :done
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->space:I
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->applySpace(I)V
    :done
    return-void
.end method

.method public onBasePadChanged(I)V
    .registers 3
    iput p1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->reapplySpace()V
    return-void
.end method

.method private showPill()V
    .registers 4
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->captureBase()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionWavePill;->refreshColors()V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    iget v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->scrollOffset:I
    invoke-virtual {p0, v1}, Lcom/rrs/dravion/ui/DravionPullRefresh;->onScrollOffset(I)V
    :done
    return-void
.end method

.method private setPullVisual(F)V
    .registers 6
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->showPill()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v0, :space
    invoke-virtual {v0, p1}, Lcom/rrs/dravion/ui/DravionWavePill;->setPullProgress(F)V
    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V
    :space
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->spacePx()I
    move-result v0
    int-to-float v0, v0
    mul-float/2addr v0, p1
    invoke-static {v0}, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->applySpace(I)V
    return-void
.end method

.method private cancelSpaceAnimator()V
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->spaceAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->spaceAnimator:Landroid/animation/ValueAnimator;
    :done
    return-void
.end method

# kind: 0 = space only, 1 = finish fade, 2 = cancel fade
.method private animateSpaceTo(IIJ)V
    .registers 12
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->cancelSpaceAnimator()V
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->space:I
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->animFrom:I
    iput p1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->animTo:I
    iput p2, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->animKind:I
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionWavePill;->animScale(Landroid/content/Context;)F
    move-result v0
    const/4 v1, 0x0
    int-to-float v1, v1
    cmpl-float v2, v0, v1
    if-gtz v2, :animate
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionPullRefresh;->applySpace(I)V
    invoke-direct {p0, p2}, Lcom/rrs/dravion/ui/DravionPullRefresh;->onAnimEnd(I)V
    return-void
    :animate
    const/4 v0, 0x2
    new-array v0, v0, [F
    const/4 v1, 0x0
    int-to-float v2, v1
    aput v2, v0, v1
    const/high16 v2, 0x3f800000
    const/4 v1, 0x1
    aput v2, v0, v1
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->spaceAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 8
    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F
    move-result v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->animFrom:I
    iget v2, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->animTo:I
    sub-int/2addr v2, v1
    int-to-float v2, v2
    mul-float/2addr v2, v0
    int-to-float v1, v1
    add-float/2addr v2, v1
    invoke-static {v2}, Ljava/lang/Math;->round(F)I
    move-result v2
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionPullRefresh;->applySpace(I)V
    iget v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->animKind:I
    if-eqz v1, :check_end
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v1, :check_end
    const/high16 v2, 0x3f800000
    sub-float/2addr v2, v0
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V
    :check_end
    const/high16 v1, 0x3f800000
    cmpl-float v2, v0, v1
    if-ltz v2, :done
    iget v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->animKind:I
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionPullRefresh;->onAnimEnd(I)V
    :done
    return-void
.end method

.method private onAnimEnd(I)V
    .registers 4
    if-eqz p1, :done
    # Fix172 blank-gap root: this reset space/basePad WITHOUT
    # restoring the list padding when the animator was
    # cancelled or the fade never ran, so the next captureBase
    # treated base+space as the new base and the gap stayed /
    # grew. Always write padding back to base and position 0.
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->resetVisual()V
    :done
    return-void
.end method

# Fix172: single reset for finish / fail / cancel / page
# left. Pull offset and list position back to zero, pill
# hidden, no leftover padding gap.
.method public resetVisual()V
    .registers 5
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->cancelSpaceAnimator()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->fadeRunnable:Ljava/lang/Runnable;
    if-eqz v0, :fade_done
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v1, :fade_clear
    invoke-virtual {v1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z
    :fade_clear
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->fadeRunnable:Ljava/lang/Runnable;
    :fade_done
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    if-gez v0, :apply_zero
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->target:Landroid/widget/AbsListView;
    if-eqz v1, :apply_zero
    invoke-virtual {v1}, Landroid/widget/AbsListView;->getPaddingTop()I
    move-result v0
    # Fix177: space is translationY, paddingTop IS the base
    if-gez v0, :base_ready
    const/4 v0, 0x0
    :base_ready
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->basePad:I
    :apply_zero
    const/4 v0, 0x0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->applySpace(I)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->target:Landroid/widget/AbsListView;
    if-eqz v1, :pill_hide
    const/4 v2, 0x0
    # Fix176: setSelection(0) both targets: GridView touch
    # mode + setSelectionFromTop = phantom row -1 (duplicate
    # stale tile + gap); ListView setSelection(0) is the same
    # top reset as before. Pull-to-refresh itself unchanged.
    invoke-virtual {v1, v2}, Landroid/widget/AdapterView;->setSelection(I)V
    :pill_hide
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v1, :flags
    invoke-virtual {v1}, Lcom/rrs/dravion/ui/DravionWavePill;->hidePill()V
    :flags
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->refreshing:Z
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->finishing:Z
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->eligible:Z
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->space:I
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->scrollOffset:I
    # Fix174: keep the known basePad (was reset to -1, so
    # the next capture trusted whatever padding was live).
    return-void
.end method

.method public static resetAppPull()V
    .registers 1
    sget-object v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->appPull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->cancel()V
    :done
    return-void
.end method

.method public static resetCatPull()V
    .registers 1
    sget-object v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->catPull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->cancel()V
    :done
    return-void
.end method

.method private cancelPull()V
    .registers 7
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    if-eqz v0, :done
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->refreshing:Z
    if-nez v0, :done
    move-object v0, p0
    const/4 v1, 0x0
    const/4 v2, 0x2
    const-wide/16 v3, 0xdc
    invoke-direct/range {v0 .. v4}, Lcom/rrs/dravion/ui/DravionPullRefresh;->animateSpaceTo(IIJ)V
    :done
    return-void
.end method

.method private startLoadingVisual()V
    .registers 8
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->cancelSpaceAnimator()V
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->refreshing:Z
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->finishing:Z
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->showPill()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v0, :space
    const/high16 v1, 0x3f800000
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionWavePill;->startLoading()V
    :space
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->spacePx()I
    move-result v1
    move-object v0, p0
    const/4 v2, 0x0
    const-wide/16 v3, 0xf0
    invoke-direct/range {v0 .. v4}, Lcom/rrs/dravion/ui/DravionPullRefresh;->animateSpaceTo(IIJ)V
    return-void
.end method

# First-load pill only (no reload): App List opened empty.
.method public showLoadingOnly()V
    .registers 3
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    if-nez v0, :done
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->refreshing:Z
    if-nez v0, :done
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->startLoadingVisual()V
    :done
    return-void
.end method

.method public finishIfLoadingOnly()V
    .registers 3
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    if-eqz v0, :done
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->reloadInFlight:Z
    if-nez v0, :done
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->finishing:Z
    if-nez v0, :done
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->finish(Z)V
    :done
    return-void
.end method

# Programmatic reload with pill (empty-list recovery). Also the
# pull trigger path: same background warm + main-thread reload.
.method public forceReload()V
    .registers 3
    # Fix173: one synchronous replace path on the main thread.
    # No background warm thread and no generation slot, so a
    # tab/category switch can never cancel/discard this load
    # as stale. Repeat pulls while refreshing are ignored.
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->refreshing:Z
    if-nez v0, :done
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->reloadInFlight:Z
    if-nez v0, :done
    # Fix174: one load at a time across App List + category
    # instances; a second/reentrant load is ignored, and
    # finish/cancel release only their own generation.
    sget v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->sActiveGen:I
    if-nez v0, :done
    sget v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->sNextGen:I
    add-int/lit8 v0, v0, 0x1
    sput v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->sNextGen:I
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->gen:I
    sput v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->sActiveGen:I
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->reloadInFlight:Z
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->cancelled:Z
    :try_start
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->startLoadingVisual()V
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->reloadNow()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->finish(Z)V
    :done
    return-void
.end method

.method public finish(Z)V
    .registers 8
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->reloadInFlight:Z
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->gen:I
    sget v1, Lcom/rrs/dravion/ui/DravionPullRefresh;->sActiveGen:I
    if-ne v0, v1, :gen_done
    const/4 v0, 0x0
    sput v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->sActiveGen:I
    :gen_done
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    if-nez v0, :visual
    # Fix174: finish always resets padding/position, even
    # if the visual was already cancelled (gap left behind).
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->resetVisual()V
    return-void
    :visual
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->finishing:Z
    if-nez v0, :done
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->finishing:Z
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v0, :fade_delay
    if-eqz p1, :fail
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionWavePill;->showTick()V
    goto :fade_delay
    :fail
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionWavePill;->showStaticFull()V
    :fade_delay
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionWavePill;->animScale(Landroid/content/Context;)F
    move-result v0
    const/16 v1, 0x208
    if-nez p1, :delay_ready
    const/16 v1, 0x78
    :delay_ready
    int-to-float v1, v1
    mul-float/2addr v1, v0
    float-to-int v1, v1
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->pill:Lcom/rrs/dravion/ui/DravionWavePill;
    if-eqz v0, :fade_now
    new-instance v2, Lcom/rrs/dravion/ui/DravionPullRefresh$Fade;
    invoke-direct {v2, p0}, Lcom/rrs/dravion/ui/DravionPullRefresh$Fade;-><init>(Lcom/rrs/dravion/ui/DravionPullRefresh;)V
    iput-object v2, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->fadeRunnable:Ljava/lang/Runnable;
    int-to-long v3, v1
    invoke-virtual {v0, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :done
    :fade_now
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->beginFade()V
    :done
    return-void
.end method

.method public beginFade()V
    .registers 8
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    if-nez v0, :visual
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->resetVisual()V
    goto :done
    :visual
    # scrolled away during refresh: pill is under the header,
    # snap the space away instead of shifting rows under finger
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->scrollOffset:I
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    const/16 v2, 0x50
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    if-le v0, v2, :animate
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->resetVisual()V
    goto :done
    :animate
    move-object v0, p0
    const/4 v1, 0x0
    const/4 v2, 0x1
    const-wide/16 v3, 0x104
    invoke-direct/range {v0 .. v4}, Lcom/rrs/dravion/ui/DravionPullRefresh;->animateSpaceTo(IIJ)V
    :done
    return-void
.end method

# Activity/instance teardown: stop animations, restore padding.
.method public cancel()V
    .registers 4
    # Fix172: page left / teardown. Invalidate this load so
    # its late result is stale, free the one-load slot, and
    # reset offset + list position to zero (no blank gap).
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->cancelled:Z
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->gen:I
    sget v1, Lcom/rrs/dravion/ui/DravionPullRefresh;->sActiveGen:I
    if-ne v0, v1, :gen_done
    const/4 v0, 0x0
    sput v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->sActiveGen:I
    :gen_done
    const/4 v0, 0x0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->gen:I
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->reloadInFlight:Z
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->resetVisual()V
    return-void
.end method

.method public static onCatRowTouch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .registers 3
    sget-object v0, Lcom/rrs/dravion/ui/DravionPullRefresh;->catPull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    if-eqz v0, :done
    invoke-virtual {v0, p0, p1}, Lcom/rrs/dravion/ui/DravionPullRefresh;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    :done
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 12
    const/4 v6, 0x0
    if-eqz p2, :done
    :try_start
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :check_move
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->refreshing:Z
    if-nez v0, :not_eligible
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->atTop()Z
    move-result v0
    if-eqz v0, :not_eligible
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->headerExpanded()Z
    move-result v0
    if-eqz v0, :not_eligible
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->eligible:Z
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->startX:F
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->startY:F
    goto :done_try
    :not_eligible
    iput-boolean v6, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->eligible:Z
    goto :done_try
    :check_move
    const/4 v1, 0x2
    if-ne v0, v1, :check_end
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->eligible:Z
    if-eqz v0, :done_try
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->startY:F
    sub-float/2addr v0, v1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F
    move-result v1
    iget v2, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->startX:F
    sub-float/2addr v1, v2
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F
    move-result v1
    cmpl-float v2, v0, v1
    if-gtz v2, :vertical
    # not a downward pull: shrink any pill space back
    iget-boolean v2, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->visualActive:Z
    if-eqz v2, :done_try
    iget-boolean v2, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->refreshing:Z
    if-nez v2, :done_try
    const/4 v2, 0x0
    int-to-float v2, v2
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionPullRefresh;->setPullVisual(F)V
    goto :done_try
    :vertical
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    const/16 v2, 0x48
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v1
    int-to-float v1, v1
    cmpl-float v2, v0, v1
    if-ltz v2, :pulling
    iput-boolean v6, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->eligible:Z
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->forceReload()V
    goto :done_try
    :pulling
    div-float v0, v0, v1
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->setPullVisual(F)V
    goto :done_try
    :check_end
    const/4 v1, 0x1
    if-eq v0, v1, :end
    const/4 v1, 0x3
    if-ne v0, v1, :done_try
    :end
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->eligible:Z
    iput-boolean v6, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->eligible:Z
    if-eqz v0, :done_try
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionPullRefresh;->cancelPull()V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return v6
.end method

# Background: warm the installed-apps query off the main thread,
# then hand back to the main thread for the actual ViewModel
# reload (LiveData setValue is main-thread only).
.method public run()V
    .registers 4
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lg3/b;->a(Landroid/content/Context;)Ljava/util/List;
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :post
    :catch
    move-exception v0
    :post
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    if-eqz v0, :done
    new-instance v1, Lcom/rrs/dravion/ui/DravionPullRefresh$Done;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionPullRefresh$Done;-><init>(Lcom/rrs/dravion/ui/DravionPullRefresh;)V
    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :done
    return-void
.end method

.method public reloadNow()V
    .registers 6
    const/4 v3, 0x0
    # Fix173: no stale/generation gate (single synchronous
    # replace path); a pull always reloads and replaces.
    :try_start
    iget v0, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->mode:I
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    if-nez v0, :category
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->reloadNow(Landroid/app/Activity;)Z
    move-result v0
    goto :check
    :category
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionCategoryUi;->reloadNow(Landroid/app/Activity;)Z
    move-result v0
    :check
    move v3, v0
    if-nez v0, :ok
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    const-string v2, "Pull refresh: reload unavailable"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    const-string v2, "Could not refresh apps"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    goto :finish
    :ok
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    const-string v2, "Pull refresh: apps reloaded"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :finish
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const/4 v3, 0x0
    :try2_start
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    const-string v2, "Pull refresh failed"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPullRefresh;->activity:Landroid/app/Activity;
    const-string v2, "Could not refresh apps"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try2_end
    .catchall {:try2_start .. :try2_end} :catch2
    goto :done
    :catch2
    move-exception v0
    :done
    invoke-virtual {p0, v3}, Lcom/rrs/dravion/ui/DravionPullRefresh;->finish(Z)V
    return-void
.end method
