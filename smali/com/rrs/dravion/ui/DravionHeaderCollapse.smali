.class public final Lcom/rrs/dravion/ui/DravionHeaderCollapse;
.super Ljava/lang/Object;
.source "DravionHeaderCollapse.java"

# Fix170: ONE shared collapsing-header implementation for every
# page (App List, Categories, Settings, Permissions and the
# category detail pages). One collapse fraction (0 expanded ..
# 1 collapsed, tied to the finger through the scroll offset)
# sets BOTH the floating card height and the subtitle
# height/margin/alpha/visibility, so the card always matches
# its contents (Fix168 empty-box rule) on every page. Title
# and page icon never move. Page-specific collapsible rows
# (App List chips + Service) stay in DravionMainUi, which
# calls this first with its own expanded height.

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# apply(context, header, subtitle, fraction, expandedHeightPx,
#       collapsibleDp)
.method public static apply(Landroid/content/Context;Landroid/view/View;Landroid/widget/TextView;FII)V
    .registers 12
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    # v0 = 1 - fraction
    const/high16 v0, 0x3f800000
    sub-float/2addr v0, p3
    # card height from the same fraction
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    if-eqz v1, :subtitle
    const/4 v2, 0x0
    int-to-float v2, v2
    cmpl-float v3, p3, v2
    if-lez v3, :card_wrap
    if-lez p4, :card_wrap
    invoke-static {p0, p5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v3, v2
    mul-float/2addr v3, p3
    invoke-static {v3}, Ljava/lang/Math;->round(F)I
    move-result v3
    sub-int v4, p4, v3
    sub-int v5, p4, v2
    if-ge v4, v5, :card_height_ready
    move v4, v5
    :card_height_ready
    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
    goto :card_apply
    :card_wrap
    const/4 v4, -0x2
    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
    :card_apply
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :subtitle
    if-eqz p2, :done_try
    # Fix171: subtitle text fades out by half collapse (alpha
    # = clamp(2*(1-fraction)-1)); height/margin still shrink
    # over the full fraction. Text lingering at low alpha in
    # a half-height box read as "subtitle stays" when collapsed.
    const/high16 v3, 0x40000000
    mul-float v3, v0, v3
    const/high16 v4, 0x3f800000
    sub-float/2addr v3, v4
    const/4 v4, 0x0
    int-to-float v4, v4
    cmpl-float v5, v3, v4
    if-gez v5, :alpha_high
    move v3, v4
    :alpha_high
    const/high16 v4, 0x3f800000
    cmpl-float v5, v3, v4
    if-lez v5, :alpha_ready
    move v3, v4
    :alpha_ready
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setAlpha(F)V
    invoke-virtual {p2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    if-eqz v1, :sub_vis
    const/16 v2, 0x12
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v3, v2
    mul-float/2addr v3, v0
    invoke-static {v3}, Ljava/lang/Math;->round(F)I
    move-result v3
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v2, :sub_apply
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    const/4 v2, 0x2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v3, v2
    mul-float/2addr v3, v0
    invoke-static {v3}, Ljava/lang/Math;->round(F)I
    move-result v3
    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    :sub_apply
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :sub_vis
    # Fix172: subtitle hidden from half collapse (alpha is
    # already 0 there; INVISIBLE keeps the shrinking space
    # so the card does not jump), GONE at full collapse.
    const v2, 0x3f7d70a4
    cmpl-float v3, p3, v2
    if-ltz v3, :sub_half
    const/16 v2, 0x8
    goto :sub_vis_apply
    :sub_half
    const/high16 v2, 0x3f000000
    cmpl-float v3, p3, v2
    if-ltz v3, :sub_visible
    const/4 v2, 0x4
    goto :sub_vis_apply
    :sub_visible
    const/4 v2, 0x0
    :sub_vis_apply
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method
