.class public final Lcom/rrs/dravion/ui/DravionCategoryUi;
.super Ljava/lang/Object;
.source "DravionCategoryUi.java"
.implements Landroid/widget/AbsListView$OnScrollListener;

# Fix170: category detail pages (Games, Audio, Maps,
# Productivity, Social, Video, Others) use the same floating
# rounded header card and the same shared collapse code as
# the App List (DravionHeaderCollapse): title + category icon
# stay, subtitle hides, collapse tied to the finger, expand
# at the top, short lists keep the header expanded. Also
# installs pull-to-refresh on the app list. The round FAB
# and its function are untouched; list bottom padding in
# the layout lets the last row scroll fully above it.

.field private final activity:Landroid/app/Activity;
.field private final header:Landroid/view/View;
.field private final subtitle:Landroid/widget/TextView;
.field private final list:Landroid/widget/ListView;
.field private pull:Lcom/rrs/dravion/ui/DravionPullRefresh;
.field private fraction:F
.field private expanded:I
.field private offset:I
.field private prevRow:I
.field private prevTop:I
.field private measureTries:I

.method public constructor <init>(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/ListView;)V
    .registers 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->activity:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->header:Landroid/view/View;
    iput-object p3, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->subtitle:Landroid/widget/TextView;
    iput-object p4, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->list:Landroid/widget/ListView;
    const/4 v0, -0x1
    iput v0, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->prevRow:I
    return-void
.end method

.method public static install(Landroid/app/Activity;)V
    .registers 12
    if-eqz p0, :done
    :try_start
    const-string v0, "dr_cat_header"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done_try
    const-string v0, "dr_cat_sub"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
    const-string v0, "applicationsList"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/ListView;
    if-eqz v3, :done_try
    new-instance v4, Lcom/rrs/dravion/ui/DravionCategoryUi;
    move-object v5, p0
    move-object v6, v1
    move-object v7, v2
    move-object v8, v3
    invoke-direct/range {v4 .. v8}, Lcom/rrs/dravion/ui/DravionCategoryUi;-><init>(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/ListView;)V
    invoke-virtual {v3, v4}, Landroid/widget/AbsListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V
    const-string v0, "dr_cat_pull_pill"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/rrs/dravion/ui/DravionWavePill;
    new-instance v5, Lcom/rrs/dravion/ui/DravionPullRefresh;
    move-object v6, p0
    move-object v7, v1
    move-object v8, v0
    const/4 v9, 0x1
    move-object v10, v3
    invoke-direct/range {v5 .. v10}, Lcom/rrs/dravion/ui/DravionPullRefresh;-><init>(Landroid/app/Activity;Landroid/view/View;Lcom/rrs/dravion/ui/DravionWavePill;ILandroid/widget/AbsListView;)V
    iput-object v5, v4, Lcom/rrs/dravion/ui/DravionCategoryUi;->pull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    invoke-virtual {v3, v5}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    new-instance v0, Lcom/rrs/dravion/ui/DravionCategoryUi$1;
    invoke-direct {v0, v4}, Lcom/rrs/dravion/ui/DravionCategoryUi$1;-><init>(Lcom/rrs/dravion/ui/DravionCategoryUi;)V
    invoke-virtual {v1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "DravionCategoryUi.install failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :done
    return-void
.end method

# After first layout: capture expanded header height and fix
# the list top padding from it (expanded + 32dp, same spacing
# as the App List), so collapsing never resizes the list.
.method public measureExpanded()V
    .registers 8
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->header:Landroid/view/View;
    if-eqz v0, :done_try
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I
    move-result v1
    if-gtz v1, :height_ready
    # Fix171: posted before first layout (height 0) used to give
    # up forever: expanded height never captured, list padding
    # stayed at the XML estimate. Retry a few times.
    iget v1, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->measureTries:I
    const/16 v2, 0xa
    if-ge v1, v2, :done_try
    add-int/lit8 v1, v1, 0x1
    iput v1, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->measureTries:I
    new-instance v1, Lcom/rrs/dravion/ui/DravionCategoryUi$1;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionCategoryUi$1;-><init>(Lcom/rrs/dravion/ui/DravionCategoryUi;)V
    const-wide/16 v2, 0x32
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :done_try
    :height_ready
    iget v2, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->fraction:F
    const/4 v3, 0x0
    int-to-float v3, v3
    cmpl-float v4, v2, v3
    if-nez v4, :done_try
    iput v1, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->expanded:I
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->list:Landroid/widget/ListView;
    if-eqz v0, :done_try
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->activity:Landroid/app/Activity;
    const/16 v3, 0x20
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    add-int/2addr v1, v3
    invoke-virtual {v0}, Landroid/widget/ListView;->getPaddingLeft()I
    move-result v2
    invoke-virtual {v0}, Landroid/widget/ListView;->getPaddingRight()I
    move-result v3
    invoke-virtual {v0}, Landroid/widget/ListView;->getPaddingBottom()I
    move-result v4
    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/widget/ListView;->setPadding(IIII)V
    # Fix174: sync pull known base to measured padding
    iget-object v5, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->pull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    if-eqz v5, :done_try
    invoke-virtual {v5, v1}, Lcom/rrs/dravion/ui/DravionPullRefresh;->healPadding(I)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static reloadNow(Landroid/app/Activity;)Z
    .registers 4
    const/4 v0, 0x0
    if-eqz p0, :done
    instance-of v1, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;
    if-eqz v1, :done
    check-cast p0, Lcom/rrs/dravion/views/CategoryDetailActivity;
    iget-object p0, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;
    if-eqz p0, :done
    invoke-virtual {p0}, Li3/a;->d()V
    const/4 v0, 0x1
    :done
    return v0
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .registers 3
    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .registers 18
    move-object/from16 v0, p1
    move/from16 v1, p2
    if-gez v1, :pos_ok
    const/4 v1, 0x0
    :pos_ok
    :try_start
    const/4 v7, 0x0
    invoke-virtual {v0, v7}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done_try
    invoke-virtual {v2}, Landroid/view/View;->getTop()I
    move-result v5
    if-nez v1, :accumulate
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I
    move-result v6
    sub-int v6, v6, v5
    if-gez v6, :offset_ready
    const/4 v6, 0x0
    :offset_ready
    iput v6, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->offset:I
    goto :remember
    :accumulate
    iget v6, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->prevRow:I
    if-ltz v6, :remember
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I
    move-result v6
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getDividerHeight()I
    move-result v7
    add-int/2addr v6, v7
    iget v7, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->prevRow:I
    sub-int v7, v1, v7
    mul-int/2addr v6, v7
    iget v7, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->prevTop:I
    sub-int v7, v7, v5
    add-int/2addr v6, v7
    iget v7, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->offset:I
    add-int/2addr v6, v7
    if-gez v6, :acc_ready
    const/4 v6, 0x0
    :acc_ready
    iput v6, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->offset:I
    :remember
    iput v1, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->prevRow:I
    iput v5, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->prevTop:I
    iget v6, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->offset:I
    # short list: keep header expanded
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object v7
    if-eqz v7, :fraction
    invoke-interface {v7}, Landroid/widget/ListAdapter;->getCount()I
    move-result v7
    if-lez v7, :fraction
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I
    move-result v8
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getDividerHeight()I
    move-result v9
    add-int/2addr v8, v9
    mul-int/2addr v7, v8
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I
    move-result v8
    add-int/2addr v7, v8
    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I
    move-result v8
    add-int/2addr v7, v8
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getHeight()I
    move-result v8
    sub-int/2addr v7, v8
    iget-object v8, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->activity:Landroid/app/Activity;
    const/16 v9, 0x14
    invoke-static {v8, v9}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v9
    if-ge v7, v9, :fraction
    const/4 v6, 0x0
    :fraction
    iget-object v7, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->activity:Landroid/app/Activity;
    const/16 v8, 0x14
    invoke-static {v7, v8}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v8
    if-lez v8, :done_try
    int-to-float v6, v6
    int-to-float v8, v8
    div-float/2addr v6, v8
    const/4 v8, 0x0
    int-to-float v8, v8
    cmpl-float v9, v6, v8
    if-gez v9, :clamp_high
    move v6, v8
    :clamp_high
    const/high16 v8, 0x3f800000
    cmpl-float v9, v6, v8
    if-lez v9, :clamp_done
    move v6, v8
    :clamp_done
    iput v6, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->fraction:F
    iget-object v7, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->pull:Lcom/rrs/dravion/ui/DravionPullRefresh;
    if-eqz v7, :apply
    invoke-virtual {v7, v6}, Lcom/rrs/dravion/ui/DravionPullRefresh;->setFraction(F)V
    iget v10, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->offset:I
    invoke-virtual {v7, v10}, Lcom/rrs/dravion/ui/DravionPullRefresh;->onScrollOffset(I)V
    :apply
    iget-object v7, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->activity:Landroid/app/Activity;
    iget-object v8, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->header:Landroid/view/View;
    iget-object v9, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->subtitle:Landroid/widget/TextView;
    move v10, v6
    iget v11, p0, Lcom/rrs/dravion/ui/DravionCategoryUi;->expanded:I
    const/16 v12, 0x14
    invoke-static/range {v7 .. v12}, Lcom/rrs/dravion/ui/DravionHeaderCollapse;->apply(Landroid/content/Context;Landroid/view/View;Landroid/widget/TextView;FII)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method
