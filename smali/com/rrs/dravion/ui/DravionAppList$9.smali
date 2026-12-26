.class Lcom/rrs/dravion/ui/DravionAppList$9;
.super Ljava/lang/Object;
.source "DravionAppList.java"
.implements Landroid/widget/AbsListView$OnScrollListener;
# Fix162: header collapse tied to scroll position. Reports the
# content scroll offset in px; DravionMainUi turns it into a
# 0..1 fraction over the collapsible header height, so the
# header shrinks smoothly as the finger moves. Offset is exact
# while the first row is visible (paddingTop - childTop) and
# accumulated by row pitch after that (grid/list rows are
# uniform height). Column-count change (grid/list switch) keeps
# the accumulated offset, so the header state does not jump.
.field private offset:I
.field private prevRow:I
.field private prevTop:I
.field private prevCols:I
.method constructor <init>()V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    const/4 v0, -0x1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->prevRow:I
    return-void
.end method
.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .registers 3
    return-void
.end method
.method public onScroll(Landroid/widget/AbsListView;III)V
    .registers 14
    move-object/from16 v0, p1
    move/from16 v1, p2
    # Fix176: phantom first row reports -1; treat as top so
    # header fraction/heal use the exact offset branch.
    if-gez v1, :pos_ok
    const/4 v1, 0x0
    :pos_ok
    :try_start
    const/4 v7, 0x0
    invoke-virtual {v0, v7}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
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
    iput v6, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->offset:I
    goto :remember
    :accumulate
    iget v6, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->prevRow:I
    if-ltz v6, :remember
    iget v7, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->prevCols:I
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
    iget v7, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->prevRow:I
    sub-int v7, v4, v7
    mul-int/2addr v6, v7
    iget v7, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->prevTop:I
    sub-int v7, v7, v5
    add-int/2addr v6, v7
    iget v7, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->offset:I
    add-int/2addr v6, v7
    if-gez v6, :acc_ready
    const/4 v6, 0x0
    :acc_ready
    iput v6, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->offset:I
    :remember
    iput v4, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->prevRow:I
    iput v5, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->prevTop:I
    iput v3, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->prevCols:I
    iget v6, p0, Lcom/rrs/dravion/ui/DravionAppList$9;->offset:I
    invoke-static {v6}, Lcom/rrs/dravion/ui/DravionMainUi;->onAppListScrollOffset(I)V
    invoke-static {v6}, Lcom/rrs/dravion/ui/DravionPullRefresh;->onAppListScrollOffset(I)V
    :done
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method
