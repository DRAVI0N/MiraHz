.class public final Lcom/rrs/dravion/ui/DravionInsets;
.super Ljava/lang/Object;
.source "DravionInsets.java"

# Fix24: edge-to-edge system-bar insets (enforced for targetSdk 35+).
# Pads the activity content root by the system-bar insets on top of its
# original layout padding. Activities that already pad manually
# (Permissions, Tutorial) or use a fitsSystemWindows AppBar
# (CategoryDetail) are skipped.
#
# Fix36: Fix35 (v0.6.7) regressed badly on device - header still under
# the status bar AND the UI became unresponsive. Fix35 disabled
# fitsSystemWindows on the root and every ancestor up to the decor
# view, returned Builder-modified insets from the listener, setPadding
# unconditionally on every dispatch, re-requested insets from
# ensureFresh on every resume, and posted an extra requestApplyInsets.
# That combination is reverted here to the proven Fix34 behaviour
# (listener only, insets returned unchanged, apply once from
# onContent, no ancestor/decor manipulation, no resume hook).
#
# The intermittent overlap itself is fixed deterministically instead:
# a ONE-SHOT global-layout check after first layout measures the
# content root's on-screen top. If AppCompat's sub-decor already
# padded it below the status bar (the usual case), nothing changes.
# If the root top is still above the status-bar height, exactly the
# deficit is added to the root's top padding, once. The listener
# removes itself before padding, nothing re-posts or re-requests
# insets, and setPadding in the insets listener is change-guarded,
# so no layout/insets loop is possible.
#
# Fix38: the one-shot check now NORMALISES total clearance instead
# of only adding a deficit. On device the sub-decor pads the root
# by the status-bar height AND the insets listener still receives
# the full top inset, so it padded a second status-bar height
# inside the root (header floating ~one status bar too low, plus
# the header's own 14dp design padding). The check measures the
# root's on-screen top and fixes root top padding to
# max(origTop, statusBarHeight - rootTopOnScreen), so root content
# starts exactly at the status-bar bottom and the header design
# padding (14dp) is the only gap. If the sub-decor did not pad
# (root at 0, zero inset), this adds the full status-bar height,
# preserving the Fix36 no-overlap guarantee. The fixed value is
# then used by the insets listener for the top edge, so a later
# dispatch cannot re-add the inset. Still one-shot, change-guarded,
# no re-posting/re-requesting: no loop possible.


# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field private checked:Z

.field private extraTop:I

.field private fixedTop:I

.field private hasFixedTop:Z

.field private final origBottom:I

.field private final origLeft:I

.field private final origRight:I

.field private final origTop:I

.field private final view:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/view/View;IIII)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionInsets;->view:Landroid/view/View;

    iput p2, p0, Lcom/rrs/dravion/ui/DravionInsets;->origLeft:I

    iput p3, p0, Lcom/rrs/dravion/ui/DravionInsets;->origTop:I

    iput p4, p0, Lcom/rrs/dravion/ui/DravionInsets;->origRight:I

    iput p5, p0, Lcom/rrs/dravion/ui/DravionInsets;->origBottom:I

    return-void
.end method

.method public static apply(Landroid/app/Activity;)V
    .registers 10

    if-eqz p0, :done

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CategoryDetailActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :done

    const-string v1, "PermissionsActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :done

    const-string v1, "TutorialActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :done

    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :done

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :done

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :done

    # keyed tag (dr_insets_applied id) so we never clobber other tags;
    # repeat apply() calls are a no-op (Fix34 behaviour).
    const v3, 0x7f090217

    invoke-virtual {v1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :done

    const-string v2, "dr-insets"

    invoke-virtual {v1, v3, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v2, Lcom/rrs/dravion/ui/DravionInsets;

    move-object v3, v1

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    invoke-direct/range {v2 .. v7}, Lcom/rrs/dravion/ui/DravionInsets;-><init>(Landroid/view/View;IIII)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    invoke-virtual {v1}, Landroid/view/View;->requestApplyInsets()V

    # Fix36: one-shot clearance check on first global layout.
    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :done

    :catch_0
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "applyWindowInsets failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method

.method private statusBarHeight(Landroid/view/View;)I
    .registers 6

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :done

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :done

    :catch_0
    move-exception v1

    const/4 v0, 0x0

    :done
    return v0
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 10

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, p0, Lcom/rrs/dravion/ui/DravionInsets;->origLeft:I

    add-int/2addr v1, v2

    iget v2, v0, Landroid/graphics/Insets;->top:I

    # Fix38: once the one-shot check has normalised clearance, the
    # top edge is fixed; a later dispatch must not re-add the inset
    # on top of the sub-decor's padding (double status-bar gap).
    iget-boolean v3, p0, Lcom/rrs/dravion/ui/DravionInsets;->hasFixedTop:Z

    if-eqz v3, :compute_top

    iget v2, p0, Lcom/rrs/dravion/ui/DravionInsets;->fixedTop:I

    goto :top_done

    :compute_top
    iget v3, p0, Lcom/rrs/dravion/ui/DravionInsets;->origTop:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/rrs/dravion/ui/DravionInsets;->extraTop:I

    add-int/2addr v2, v3

    :top_done

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v4, p0, Lcom/rrs/dravion/ui/DravionInsets;->origRight:I

    add-int/2addr v3, v4

    iget v4, v0, Landroid/graphics/Insets;->bottom:I

    iget v0, p0, Lcom/rrs/dravion/ui/DravionInsets;->origBottom:I

    add-int/2addr v4, v0

    # Fix36: only touch padding when it actually changes, so a repeat
    # dispatch can never churn layout. Insets returned unchanged
    # (Fix34), children/AppBar handling untouched.
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    if-ne v5, v1, :pad

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    if-ne v5, v2, :pad

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    if-ne v5, v3, :pad

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    if-ne v5, v4, :pad

    goto :done

    :pad
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    :done
    return-object p2
.end method

.method public onGlobalLayout()V
    .registers 9

    # One-shot: detach first, guard with checked, never re-post.
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionInsets;->checked:Z

    if-nez v0, :done

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rrs/dravion/ui/DravionInsets;->checked:Z

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionInsets;->view:Landroid/view/View;

    if-eqz v1, :done

    :try_start_0
    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v3

    if-eqz v3, :check

    invoke-virtual {v2, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :check
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionInsets;->statusBarHeight(Landroid/view/View;)I

    move-result v2

    if-lez v2, :done

    const/4 v3, 0x2

    new-array v3, v3, [I

    invoke-virtual {v1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v4, 0x1

    aget v4, v3, v4

    # Fix38: desired root top padding so root content starts at
    # the status-bar bottom: statusBarHeight - rootTopOnScreen,
    # clamped at 0 (sub-decor already padded) and at origTop
    # (root design padding). Header design padding (14dp) then
    # forms the visible gap. Covers both double-padding (root
    # already offset + listener inset) and no-padding (root at 0).
    sub-int/2addr v2, v4

    if-gez v2, :have_desired

    const/4 v2, 0x0

    :have_desired
    iget v3, p0, Lcom/rrs/dravion/ui/DravionInsets;->origTop:I

    if-le v3, v2, :store_fixed

    move v2, v3

    :store_fixed
    iput v2, p0, Lcom/rrs/dravion/ui/DravionInsets;->fixedTop:I

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/rrs/dravion/ui/DravionInsets;->hasFixedTop:Z

    const/4 v3, 0x0

    iput v3, p0, Lcom/rrs/dravion/ui/DravionInsets;->extraTop:I

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    if-eq v7, v2, :done

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    move v4, v2

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/view/View;->setPadding(IIII)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :done

    :catch_0
    move-exception v0

    const-string v1, "Dravion"

    const-string v2, "insets clearance check failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method
