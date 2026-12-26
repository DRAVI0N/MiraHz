.class final Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;
.super Landroid/widget/BaseAdapter;
.source "DravionAppList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/ui/DravionAppList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TileAdapter"
.end annotation


# instance fields
.field private items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/rrs/dravion/ui/DravionAppList;


# direct methods
.method private constructor <init>(Lcom/rrs/dravion/ui/DravionAppList;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;
    return-void
.end method

.method synthetic constructor <init>(Lcom/rrs/dravion/ui/DravionAppList;Lcom/rrs/dravion/ui/DravionAppList$1;)V
    .registers 3
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;-><init>(Lcom/rrs/dravion/ui/DravionAppList;)V
    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 4
    # Fix176: GridView can ask for position -1 (touch-mode
    # selection is INVALID_POSITION; see getView guard).
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;
    if-ltz p1, :item_null
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v1
    if-ge p1, v1, :item_null
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    return-object v0
    :item_null
    const/4 v0, 0x0
    return-object v0
.end method

.method public getItemId(I)J
    .registers 4
    int-to-long v0, p1
    return-wide v0
.end method

# Fix160 getView rewrite. Register map (19 regs, p0=v15..p3=v18,
# params copied to low regs before any invoke using them):
# v0 int temp, v1 nameTV, v2 rateTV, v3 activity, v4 int temp,
# v5 configured f / cols temp, v6 name String, v7 pkg String,
# v8 position then effective e, v9 pkgTV, v10 badgeTV, v11 iconIV,
# v12 root, v13 texts/item temp ref, v14 temp ref.
# Every register keeps one type family across try/catch merges.
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 19
    move/from16 v8, p1
    move-object/from16 v12, p2
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;
    move-result-object v3
    if-nez v12, :have_root
    const-string v13, "layout"
    const-string v14, "dravion_app_tile"
    invoke-static {v3, v13, v14}, Lcom/rrs/dravion/ui/DravionUi;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    invoke-virtual {v3}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v13
    move-object/from16 v6, p3
    const/4 v0, 0x0
    invoke-virtual {v13, v4, v6, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v12
    :have_root
    invoke-static {v3, v12}, Lcom/rrs/dravion/ui/DravionAccent;->retintTree(Landroid/content/Context;Landroid/view/View;)V
    const-string v13, "dr_tile_icon"
    invoke-static {v3, v13}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v4
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v11
    check-cast v11, Landroid/widget/ImageView;
    const-string v13, "dr_tile_name"
    invoke-static {v3, v13}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v4
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    const-string v13, "dr_tile_pkg"
    invoke-static {v3, v13}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v4
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v9
    check-cast v9, Landroid/widget/TextView;
    const-string v13, "dr_tile_rate"
    invoke-static {v3, v13}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v4
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
    const-string v13, "dr_tile_badge"
    invoke-static {v3, v13}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v4
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v10
    check-cast v10, Landroid/widget/TextView;
    const-string v13, "dr_tile_texts"
    invoke-static {v3, v13}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v4
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v13
    check-cast v13, Landroid/widget/LinearLayout;

    # Mode layout EVERY bind (recycled views never keep other mode).
    :try_mode
    const/high16 v0, 0x3f800000
    invoke-virtual {v12, v0}, Landroid/view/View;->setAlpha(F)V
    invoke-virtual {v12, v0}, Landroid/view/View;->setScaleX(F)V
    invoke-virtual {v12, v0}, Landroid/view/View;->setScaleY(F)V
    const/4 v0, 0x0
    int-to-float v0, v0
    invoke-virtual {v12, v0}, Landroid/view/View;->setTranslationX(F)V
    invoke-virtual {v12, v0}, Landroid/view/View;->setTranslationY(F)V
    instance-of v4, v12, Landroid/widget/LinearLayout;
    if-eqz v4, :mode_done
    check-cast v12, Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getListView()Z
    move-result v4
    if-eqz v4, :mode_grid

    # LIST: icon left, name+package centred with icon, pill right.
    const/4 v4, 0x0
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v4, 0x10
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setGravity(I)V
    const/4 v4, 0x0
    invoke-virtual {v12, v4}, Landroid/view/View;->setMinimumHeight(I)V
    const/16 v4, 0x10
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    const/16 v5, 0xa
    invoke-static {v3, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    invoke-virtual {v12, v4, v5, v4, v5}, Landroid/view/View;->setPadding(IIII)V
    if-eqz v11, :list_texts
    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v14
    if-eqz v14, :list_texts
    const/16 v4, 0x28
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    iput v4, v14, Landroid/view/ViewGroup$LayoutParams;->width:I
    iput v4, v14, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-virtual {v11, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :list_texts
    if-eqz v13, :list_name
    const/16 v4, 0x10
    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->setGravity(I)V
    invoke-virtual {v13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v14
    instance-of v4, v14, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v4, :list_name
    check-cast v14, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x0
    iput v4, v14, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/high16 v4, 0x3f800000
    iput v4, v14, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    const/16 v4, 0xc
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    iput v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    const/4 v4, 0x0
    iput v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual {v13, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :list_name
    if-eqz v1, :list_pkg
    const v4, 0x800013
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V
    const/4 v4, 0x2
    const/high16 v0, 0x41700000
    invoke-virtual {v1, v4, v0}, Landroid/widget/TextView;->setTextSize(IF)V
    const/4 v4, 0x1
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setMaxLines(I)V
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setMinLines(I)V
    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    :list_pkg
    if-eqz v9, :list_rate
    const/4 v4, 0x0
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setVisibility(I)V
    const v4, 0x800003
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setGravity(I)V
    :list_rate
    if-eqz v2, :mode_done
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v14
    instance-of v4, v14, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v4, :mode_done
    check-cast v14, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v4, 0x8
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    iput v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    const/4 v4, 0x0
    iput v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual {v2, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v4, 0x2
    const/high16 v0, 0x41300000
    invoke-virtual {v2, v4, v0}, Landroid/widget/TextView;->setTextSize(IF)V
    goto :mode_done

    # GRID: icon, name 2 lines, tag under name, no pkg/pill.
    :mode_grid
    const/4 v4, 0x1
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setGravity(I)V
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionUi;->gridColumns(Landroid/content/Context;)I
    move-result v5
    const/4 v4, 0x6
    if-lt v5, v4, :grid_h5
    const/16 v4, 0x54
    goto :grid_h_set
    :grid_h5
    const/4 v4, 0x5
    if-lt v5, v4, :grid_h4
    const/16 v4, 0x5e
    goto :grid_h_set
    :grid_h4
    const/4 v4, 0x4
    if-lt v5, v4, :grid_h_small
    const/16 v4, 0x66
    goto :grid_h_set
    :grid_h_small
    const/16 v4, 0x6a
    :grid_h_set
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v12, v4}, Landroid/view/View;->setMinimumHeight(I)V
    const/4 v4, 0x6
    if-lt v5, v4, :grid_pad5
    const/4 v4, 0x5
    goto :grid_pad_set
    :grid_pad5
    const/4 v4, 0x5
    if-lt v5, v4, :grid_pad4
    const/4 v4, 0x7
    goto :grid_pad_set
    :grid_pad4
    const/16 v4, 0x8
    :grid_pad_set
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    const/16 v0, 0x8
    invoke-static {v3, v0}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual {v12, v4, v0, v4, v0}, Landroid/view/View;->setPadding(IIII)V
    if-eqz v11, :grid_texts
    const/4 v4, 0x6
    if-lt v5, v4, :grid_icon5
    const/16 v4, 0x1e
    goto :grid_icon_set
    :grid_icon5
    const/4 v4, 0x5
    if-lt v5, v4, :grid_icon4
    const/16 v4, 0x24
    goto :grid_icon_set
    :grid_icon4
    const/4 v4, 0x4
    if-ne v5, v4, :grid_icon_small
    const/16 v4, 0x2a
    goto :grid_icon_set
    :grid_icon_small
    const/16 v4, 0x34
    :grid_icon_set
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v14
    if-eqz v14, :grid_texts
    iput v4, v14, Landroid/view/ViewGroup$LayoutParams;->width:I
    iput v4, v14, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-virtual {v11, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :grid_texts
    if-eqz v13, :grid_name
    const/4 v4, 0x1
    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->setGravity(I)V
    invoke-virtual {v13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v14
    instance-of v4, v14, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v4, :grid_name
    check-cast v14, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    iput v4, v14, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/4 v4, 0x0
    int-to-float v4, v4
    iput v4, v14, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    const/4 v4, 0x0
    iput v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    const/4 v4, 0x6
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    iput v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual {v13, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :grid_name
    if-eqz v1, :grid_pkg
    const/16 v4, 0x11
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V
    const/4 v4, 0x6
    if-lt v5, v4, :grid_name5
    const/high16 v0, 0x41100000
    goto :grid_name_size
    :grid_name5
    const/4 v4, 0x5
    if-lt v5, v4, :grid_name4
    const/high16 v0, 0x41180000
    goto :grid_name_size
    :grid_name4
    const/4 v4, 0x4
    if-ne v5, v4, :grid_name_small
    const/high16 v0, 0x41200000
    goto :grid_name_size
    :grid_name_small
    const/high16 v0, 0x41300000
    :grid_name_size
    const/4 v4, 0x2
    invoke-virtual {v1, v4, v0}, Landroid/widget/TextView;->setTextSize(IF)V
    const/4 v4, 0x0
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V
    const/4 v4, 0x2
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setMaxLines(I)V
    # Fix166: reserve 2 name lines so the tag under the name
    # sits at the same height on 1-line and 2-line tiles.
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setMinLines(I)V
    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    :grid_pkg
    if-eqz v9, :grid_rate
    const/16 v4, 0x8
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setVisibility(I)V
    :grid_rate
    if-eqz v2, :mode_done
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v14
    instance-of v4, v14, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v4, :mode_done
    check-cast v14, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x0
    iput v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    const/4 v4, 0x5
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    iput v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual {v2, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :mode_done
    :try_mode_end
    .catchall {:try_mode .. :try_mode_end} :mode_catch
    goto :mode_ok
    :mode_catch
    move-exception v4
    :mode_ok

    # Fix176 root guard: in touch mode GridView selection is
    # INVALID_POSITION (-1). Any LAYOUT_SPECIFIC layout
    # (setSelectionFromTop) then fillSpecific(-1) -> makeRow(-1)
    # -> getView(-1): bind threw, the recycled tile kept the
    # previous app (duplicate-looking 1DM) and mFirstPosition
    # stayed -1 so every heal gate (firstVisible == 0) was
    # bypassed and the blank gap never healed. Callers no
    # longer use setSelectionFromTop; this guard makes any
    # out-of-range ask bind a blank tile, never a stale app.
    iget-object v13, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;
    invoke-interface {v13}, Ljava/util/List;->size()I
    move-result v4
    if-ltz v8, :bind_blank
    if-ge v8, v4, :bind_blank
    goto :try_bind
    :bind_blank
    const-string v6, ""
    if-eqz v1, :blank_pkg
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :blank_pkg
    if-eqz v9, :blank_icon
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :blank_icon
    if-eqz v11, :blank_rate
    const/4 v4, 0x0
    invoke-virtual {v11, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :blank_rate
    const/16 v4, 0x8
    if-eqz v2, :blank_badge
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V
    :blank_badge
    if-eqz v10, :blank_desc
    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setVisibility(I)V
    :blank_desc
    invoke-virtual {v12, v6}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    goto :bind_ok

    # Bind content. a=name, b=package, c=icon, e=effective, f=configured.
    :try_bind
    iget-object v13, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;
    invoke-interface {v13, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v13
    const-string v14, "a"
    invoke-static {v13, v14}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v6
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v6
    const-string v14, "b"
    invoke-static {v13, v14}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v7
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v7
    const-string v14, "e"
    invoke-static {v13, v14}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v14
    check-cast v14, Ljava/lang/Number;
    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I
    move-result v8
    const-string v14, "f"
    invoke-static {v13, v14}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v14
    check-cast v14, Ljava/lang/Number;
    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I
    move-result v5
    const-string v14, "c"
    invoke-static {v13, v14}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v14
    check-cast v14, Landroid/graphics/drawable/Drawable;
    if-eqz v1, :bind_pkg
    # Fix162: grid names wrap only between words (helper
    # pre-wraps to 2 lines, long single word ends with ellipsis).
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getListView()Z
    move-result v4
    if-nez v4, :name_ready
    move-object/from16 v13, p3
    const/4 v4, 0x0
    if-eqz v13, :name_width_ready
    invoke-virtual {v13}, Landroid/view/View;->getWidth()I
    move-result v4
    :name_width_ready
    invoke-static {v1, v6, v3, v4}, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->wrapGridName(Landroid/widget/TextView;Ljava/lang/String;Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v6
    :name_ready
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :bind_pkg
    if-eqz v9, :bind_icon
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :bind_icon
    if-eqz v11, :bind_desc
    invoke-static {v11, v7, v14}, Lcom/rrs/dravion/ui/DravionSmooth;->loadIcon(Landroid/widget/ImageView;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    :bind_desc
    new-instance v14, Ljava/lang/StringBuilder;
    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v14
    const-string v6, ", "
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v14
    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v14
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v14
    invoke-virtual {v12, v14}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getListView()Z
    move-result v4
    if-eqz v4, :bind_grid
    # LIST pill: AUTO readable neutral, rates tier colours.
    if-eqz v10, :list_pill
    const/16 v4, 0x8
    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setVisibility(I)V
    :list_pill
    if-eqz v2, :bind_done
    const/4 v4, 0x0
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V
    if-lez v8, :list_auto
    new-instance v14, Ljava/lang/StringBuilder;
    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v14
    const-string v6, "Hz"
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v14
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v14
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :list_style
    :list_auto
    const-string v6, "dr_auto_label"
    const-string v7, "AUTO"
    invoke-static {v3, v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v14
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :list_style
    invoke-static {v2, v8}, Lcom/rrs/dravion/ui/DravionPillStyler;->styleAppBadge(Landroid/widget/TextView;I)V
    goto :bind_done
    # GRID (Fix226, reverses Fix168 hide): pill hidden; tag
    # under the name ALWAYS shows the selection -- custom
    # rate 60/90/120Hz, or AUTO (neutral) when Auto is
    # selected, same as the list pill. User 2026-12-26:
    # "Agar Auto Selected he to Nhi Dikha Raha Fix kar".
    # Value logic: effective e > 0 is the rate, custom f
    # is the fallback if e is unset, f <= 0 means AUTO.
    # Text + visibility are set on every bind so a recycled
    # tile never keeps the previous app's badge state.
    :bind_grid
    if-eqz v2, :grid_badge
    const/16 v4, 0x8
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V
    :grid_badge
    if-eqz v10, :bind_done
    if-gtz v8, :badge_show
    if-gtz v5, :badge_custom
    goto :badge_auto
    :badge_custom
    move v8, v5
    goto :badge_show
    :badge_show
    const/4 v4, 0x0
    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setVisibility(I)V
    new-instance v14, Ljava/lang/StringBuilder;
    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v14
    const-string v6, "Hz"
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v14
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v14
    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :badge_style
    :badge_auto
    const/4 v4, 0x0
    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setVisibility(I)V
    const-string v6, "dr_auto_label"
    const-string v7, "AUTO"
    invoke-static {v3, v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v14
    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v8, 0x0
    goto :badge_style
    :badge_style
    invoke-static {v10, v8}, Lcom/rrs/dravion/ui/DravionPillStyler;->styleAppBadge(Landroid/widget/TextView;I)V
    :bind_done
    :try_bind_end
    .catchall {:try_bind .. :try_bind_end} :bind_catch
    goto :bind_ok
    :bind_catch
    move-exception v14
    const-string v6, "Dravion"
    const-string v7, "Tile bind failed"
    invoke-static {v6, v7, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :bind_ok
    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v14
    invoke-static {v14, v12}, Lcom/rrs/dravion/ui/DravionMotion;->applyLeaf(Landroid/content/Context;Landroid/view/View;)V
    return-object v12
.end method

# Fix162: wrap a grid app name only between words, max 2 lines.
# A single word too long for the tile is truncated with an
# ellipsis on its own line instead of breaking mid-word.
# Register map (.registers 17, p0=v13..p3=v16):
# v0 Paint, v1 avail width F, v2 words, v3 index, v4 line no,
# v5 line1 SB, v6 line2 SB, v7 current SB, v8 word, v9 cand,
# v10 int temp, v11 float temp, v12 temp ref.
.method private static wrapGridName(Landroid/widget/TextView;Ljava/lang/String;Landroid/content/Context;I)Ljava/lang/String;
    .registers 17
    if-nez p1, :name_ok
    const-string v9, ""
    return-object v9
    :name_ok
    if-nez p0, :tv_ok
    return-object p1
    :tv_ok
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionUi;->gridColumns(Landroid/content/Context;)I
    move-result v10
    if-gtz v10, :cols_ok
    const/4 v10, 0x5
    :cols_ok
    move/from16 v4, p3
    if-gtz v4, :width_ok
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v12
    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v12
    iget v4, v12, Landroid/util/DisplayMetrics;->widthPixels:I
    :width_ok
    # Overhead dp = grid padding 32 + spacing*(cols-1) +
    # tile padding*2 + 4 safety. 5 cols: 32+32+14+4 = 82.
    const/4 v3, 0x6
    if-lt v10, v3, :overhead5
    mul-int/lit8 v3, v10, 0x6
    add-int/lit8 v3, v3, 0x28
    goto :overhead
    :overhead5
    const/4 v3, 0x5
    if-lt v10, v3, :overhead4
    const/16 v3, 0x52
    goto :overhead
    :overhead4
    const/16 v3, 0x58
    :overhead
    invoke-static {p2, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    sub-int v4, v4, v3
    # Fix168: avail width is per TILE. This divide by the
    # column count was missing, so every name measured as
    # fitting one line, was returned unwrapped, and the
    # TextView broke single words mid-word (AndroidHarness,
    # Authenticator in the screenshot). Now a single word
    # too long for the tile truncates with an ellipsis on
    # one line, and multi-word names wrap only between
    # words, max 2 lines, overflow ellipsized.
    div-int/2addr v4, v10
    const/16 v3, 0x18
    invoke-static {p2, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    if-ge v4, v3, :avail_ok
    move v4, v3
    :avail_ok
    int-to-float v1, v4
    const/16 v10, 0xa
    invoke-virtual {p1, v10, v10}, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object v9
    const/16 v10, 0x20
    invoke-virtual {v9, v10, v10}, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9
    const-string v12, " +"
    invoke-virtual {v9, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v2
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    move-object v7, v5
    const/4 v4, 0x0
    const/4 v3, 0x0
    :loop
    array-length v10, v2
    if-ge v3, v10, :finish
    aget-object v8, v2, v3
    invoke-virtual {v8}, Ljava/lang/String;->length()I
    move-result v10
    if-nez v10, :word_ok
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :word_ok
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I
    move-result v10
    if-nez v10, :cand_join
    move-object v9, v8
    goto :cand_ready
    :cand_join
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    const-string v9, " "
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    :cand_ready
    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F
    move-result v11
    cmpl-float v10, v11, v1
    if-gtz v10, :no_fit
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I
    move-result v10
    if-eqz v10, :cand_append
    const-string v9, " "
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    :cand_append
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :no_fit
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I
    move-result v10
    if-eqz v10, :truncate_word
    if-nez v4, :ellipsize_line
    const/4 v4, 0x1
    move-object v7, v6
    goto :loop
    :truncate_word
    invoke-virtual {v8}, Ljava/lang/String;->length()I
    move-result v10
    :trunc_loop
    const/4 v4, 0x1
    if-le v10, v4, :trunc_done
    const/4 v4, 0x0
    invoke-virtual {v8, v4, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    const-string v9, "\u2026"
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F
    move-result v11
    cmpl-float v4, v11, v1
    if-lez v4, :trunc_done
    add-int/lit8 v10, v10, -0x1
    goto :trunc_loop
    :trunc_done
    const/4 v4, 0x0
    invoke-virtual {v8, v4, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "\u2026"
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    goto :finish
    :ellipsize_line
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I
    move-result v10
    if-eqz v10, :finish
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    const-string v9, "\u2026"
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F
    move-result v11
    cmpl-float v4, v11, v1
    if-lez v4, :ellipsize_append
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I
    move-result v10
    add-int/lit8 v10, v10, -0x1
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->setLength(I)V
    goto :ellipsize_line
    :ellipsize_append
    const-string v9, "\u2026"
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    :finish
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I
    move-result v10
    if-nez v10, :join_lines
    return-object p1
    :join_lines
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I
    move-result v10
    if-nez v10, :two_lines
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    return-object v9
    :two_lines
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    const-string v9, "\n"
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    return-object v9
.end method

.method setItems(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation
    # Fix174: final adapter guard, fresh deduped copy
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    if-eqz p1, :fix174_set_done
    new-instance v1, Ljava/util/HashSet;
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
    :fix174_set_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :fix174_set_done
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    :fix174_set_try
    const-string v4, "b"
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :fix174_set_loop
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :fix174_set_try_end
    .catchall {:fix174_set_try .. :fix174_set_try_end} :fix174_set_catch
    goto :fix174_set_loop
    :fix174_set_catch
    move-exception v4
    goto :fix174_set_loop
    :fix174_set_done
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;
    return-void
.end method
