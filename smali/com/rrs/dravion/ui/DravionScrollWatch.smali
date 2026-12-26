.class public final Lcom/rrs/dravion/ui/DravionScrollWatch;
.super Ljava/lang/Object;
.source "DravionScrollWatch.java"
.implements Landroid/widget/AbsListView$OnScrollListener;
.implements Landroid/view/View$OnScrollChangeListener;

# Fix170: scroll-offset reporter for the shared collapsing
# header on Categories (grid), Settings and Permissions
# (ScrollViews). App List keeps its Fix162 listener. Offset
# is exact while the first row is visible and accumulated by
# row pitch after that (uniform rows). A page too short to
# collapse fully reports 0, so its header stays expanded.
# ScrollView events also delegate to the Fix141 ScrollGuard
# (this listener replaces it on those views).

.field private final page:I
.field private offset:I
.field private prevRow:I
.field private prevTop:I
.field private prevCols:I
.field private final guard:Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;

.method public constructor <init>(I)V
    .registers 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->page:I
    const/4 v0, -0x1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->prevRow:I
    new-instance v0, Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;-><init>()V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->guard:Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .registers 3
    return-void
.end method

.method public onScrollChange(Landroid/view/View;IIII)V
    .registers 12
    if-eqz p1, :done
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->guard:Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;
    move-object v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    move v5, p5
    invoke-virtual/range {v0 .. v5}, Lcom/rrs/dravion/ui/DravionMotion$ScrollGuard;->onScrollChange(Landroid/view/View;IIII)V
    # short page: content cannot scroll the full collapsible
    # height, keep the header expanded (offset 0).
    move v0, p3
    instance-of v1, p1, Landroid/widget/ScrollView;
    if-eqz v1, :report
    check-cast p1, Landroid/widget/ScrollView;
    const/4 v1, 0x0
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :report
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I
    move-result v1
    invoke-virtual {p1}, Landroid/widget/ScrollView;->getHeight()I
    move-result v2
    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingTop()I
    move-result v3
    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingBottom()I
    move-result v4
    add-int/2addr v1, v3
    add-int/2addr v1, v4
    sub-int/2addr v1, v2
    invoke-virtual {p1}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;
    move-result-object v2
    iget v3, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->page:I
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionMainUi;->collapsibleDp(I)I
    move-result v3
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    if-ge v1, v3, :report
    const/4 v0, 0x0
    :report
    iget v1, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->page:I
    invoke-static {v1, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->onPageScrollOffset(II)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .registers 15
    move-object/from16 v0, p1
    move/from16 v1, p2
    :try_start
    const/4 v7, 0x0
    invoke-virtual {v0, v7}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done_try
    const/4 v3, 0x1
    instance-of v7, v0, Landroid/widget/GridView;
    if-eqz v7, :cols_done
    move-object v8, v0
    check-cast v8, Landroid/widget/GridView;
    invoke-virtual {v8}, Landroid/widget/GridView;->getNumColumns()I
    move-result v3
    if-gtz v3, :cols_done
    const/4 v3, 0x1
    :cols_done
    div-int v4, v1, v3
    invoke-virtual {v2}, Landroid/view/View;->getTop()I
    move-result v5
    if-nez v1, :accumulate
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I
    move-result v6
    sub-int v6, v6, v5
    if-gez v6, :offset_ready
    const/4 v6, 0x0
    :offset_ready
    iput v6, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->offset:I
    goto :remember
    :accumulate
    iget v6, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->prevRow:I
    if-ltz v6, :remember
    iget v7, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->prevCols:I
    if-ne v7, v3, :remember
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I
    move-result v6
    instance-of v7, v0, Landroid/widget/GridView;
    if-eqz v7, :pitch_done
    move-object v8, v0
    check-cast v8, Landroid/widget/GridView;
    invoke-virtual {v8}, Landroid/widget/GridView;->getVerticalSpacing()I
    move-result v7
    add-int/2addr v6, v7
    :pitch_done
    iget v7, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->prevRow:I
    sub-int v7, v4, v7
    mul-int/2addr v6, v7
    iget v7, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->prevTop:I
    sub-int v7, v7, v5
    add-int/2addr v6, v7
    iget v7, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->offset:I
    add-int/2addr v6, v7
    if-gez v6, :acc_ready
    const/4 v6, 0x0
    :acc_ready
    iput v6, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->offset:I
    :remember
    iput v4, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->prevRow:I
    iput v5, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->prevTop:I
    iput v3, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->prevCols:I
    # short page guard: estimated scrollable range must reach
    # the collapsible height or the header stays expanded.
    iget v6, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->offset:I
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object v7
    if-eqz v7, :report
    invoke-interface {v7}, Landroid/widget/ListAdapter;->getCount()I
    move-result v7
    if-lez v7, :report
    add-int v8, v7, v3
    add-int/lit8 v8, v8, -0x1
    div-int/2addr v8, v3
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I
    move-result v9
    instance-of v7, v0, Landroid/widget/GridView;
    if-eqz v7, :pitch2_done
    move-object v7, v0
    check-cast v7, Landroid/widget/GridView;
    invoke-virtual {v7}, Landroid/widget/GridView;->getVerticalSpacing()I
    move-result v7
    add-int/2addr v9, v7
    :pitch2_done
    mul-int/2addr v8, v9
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getPaddingTop()I
    move-result v7
    add-int/2addr v8, v7
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getPaddingBottom()I
    move-result v7
    add-int/2addr v8, v7
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getHeight()I
    move-result v7
    sub-int/2addr v8, v7
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getContext()Landroid/content/Context;
    move-result-object v7
    iget v9, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->page:I
    invoke-static {v9}, Lcom/rrs/dravion/ui/DravionMainUi;->collapsibleDp(I)I
    move-result v9
    invoke-static {v7, v9}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v9
    if-ge v8, v9, :report
    const/4 v6, 0x0
    :report
    iget v7, p0, Lcom/rrs/dravion/ui/DravionScrollWatch;->page:I
    invoke-static {v7, v6}, Lcom/rrs/dravion/ui/DravionMainUi;->onPageScrollOffset(II)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method
