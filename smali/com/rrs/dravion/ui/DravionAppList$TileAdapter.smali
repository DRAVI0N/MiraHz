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

    .line 417
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 418
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/rrs/dravion/ui/DravionAppList;Lcom/rrs/dravion/ui/DravionAppList$1;)V
    .registers 3

    .line 417
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;-><init>(Lcom/rrs/dravion/ui/DravionAppList;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 426
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 431
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    .line 436
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 13

    .line 441
    nop

    .line 442
    const/4 v0, 0x0

    if-nez p2, :cond_2e

    .line 443
    iget-object p2, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dravion_app_tile"

    const-string v3, "layout"

    invoke-virtual {p2, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 444
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {v1, p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 446
    :cond_2e
    # Fix47: retint tile subtree per bind so custom-accent rims
    # recolour on scroll-bound tiles (no-op unless custom active).
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;
    move-result-object v1
    invoke-static {v1, p2}, Lcom/rrs/dravion/ui/DravionAccent;->retintTree(Landroid/content/Context;Landroid/view/View;)V
    iget-object p3, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;

    move-result-object p3

    const-string v1, "dr_tile_icon"

    invoke-static {p3, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    .line 447
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;

    move-result-object v1

    const-string v2, "dr_tile_name"

    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 448
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;

    move-result-object v2

    const-string v3, "dr_tile_rate"

    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;


    # Fix111: proper list row (icon left, name weight, rate right,
    # compact) vs grid tile restore, EVERY bind so recycled views
    # never keep the other mode / blank / ghost state.
    :try_mode
    const/high16 v3, 0x3f800000
    invoke-virtual {p2, v3}, Landroid/view/View;->setAlpha(F)V
    invoke-virtual {p2, v3}, Landroid/view/View;->setScaleX(F)V
    invoke-virtual {p2, v3}, Landroid/view/View;->setScaleY(F)V
    const/4 v3, 0x0
    int-to-float v3, v3
    invoke-virtual {p2, v3}, Landroid/view/View;->setTranslationX(F)V
    invoke-virtual {p2, v3}, Landroid/view/View;->setTranslationY(F)V
    instance-of v3, p2, Landroid/widget/LinearLayout;
    if-eqz v3, :mode_done
    check-cast p2, Landroid/widget/LinearLayout;
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;
    move-result-object v3
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getListView()Z
    move-result v4
    if-eqz v4, :mode_grid
    const/4 v4, 0x0
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v4, 0x10
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V
    const/4 v4, 0x0
    invoke-virtual {p2, v4}, Landroid/view/View;->setMinimumHeight(I)V
    const/16 v4, 0x10
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    const/16 v5, 0xa
    invoke-static {v3, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    invoke-virtual {p2, v4, v5, v4, v5}, Landroid/view/View;->setPadding(IIII)V
    if-eqz v1, :mode_list_rate
    const/16 v4, 0x13
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V
    const/4 v4, 0x2
    const/high16 v7, 0x41700000
    invoke-virtual {v1, v4, v7}, Landroid/widget/TextView;->setTextSize(IF)V
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    instance-of v5, v4, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v5, :mode_list_rate
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x0
    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/high16 v7, 0x3f800000
    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    const/16 v5, 0xc
    invoke-static {v3, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    invoke-virtual {v1, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :mode_list_rate
    if-eqz p3, :mode_done
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    if-eqz v4, :mode_done
    const/16 v5, 0x28
    invoke-static {v3, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->width:I
    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-virtual {p3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    goto :mode_done
    :mode_grid
    const/4 v4, 0x1
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/4 v4, 0x1
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V
    const/16 v4, 0x76
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {p2, v4}, Landroid/view/View;->setMinimumHeight(I)V
    const/4 v4, 0x6
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    const/16 v5, 0xc
    invoke-static {v3, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    const/16 v6, 0xa
    invoke-static {v3, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v6
    invoke-virtual {p2, v4, v5, v4, v6}, Landroid/view/View;->setPadding(IIII)V
    if-eqz v1, :mode_done
    const/16 v4, 0x11
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    instance-of v5, v4, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v5, :mode_done
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -0x1
    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/4 v7, 0x0
    int-to-float v7, v7
    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    const/4 v5, 0x0
    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    const/4 v5, 0x7
    invoke-static {v3, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual {v1, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :mode_done
    :try_mode_end
    .catchall {:try_mode .. :try_mode_end} :mode_catch
    goto :mode_ok
    :mode_catch
    move-exception v3
    :mode_ok
    # clear stale recycled content before bind (blank-row fix)
    if-eqz p3, :clear_name
    const/4 v3, 0x0
    invoke-virtual {p3, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :clear_name
    if-eqz v1, :clear_rate
    const-string v3, ""
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :clear_rate
    if-eqz v2, :clear_done
    const-string v3, ""
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :clear_done

    .line 450
    :try_start_64
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;

    move-result-object v3

    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionUi;->gridColumns(Landroid/content/Context;)I

    move-result v3
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getListView()Z
    move-result v4
    if-nez v4, :fix111_list_skip

    .line 451
    const/4 v4, 0x4

    const/4 v5, 0x5

    if-eqz p3, :cond_9d

    .line 452
    iget-object v6, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    invoke-static {v6}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;

    move-result-object v6

    if-lt v3, v5, :cond_7d

    const/16 v7, 0x28

    goto :goto_84

    :cond_7d
    if-ne v3, v4, :cond_82

    const/16 v7, 0x2e

    goto :goto_84

    :cond_82
    const/16 v7, 0x34

    :goto_84
    invoke-static {v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v6

    .line 453
    invoke-virtual {p3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    .line 454
    if-eqz v7, :cond_9d

    iget v8, v7, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v8, v6, :cond_96

    iget v8, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v8, v6, :cond_9d

    .line 455
    :cond_96
    iput v6, v7, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 456
    iput v6, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 457
    invoke-virtual {p3, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    :fix111_list_skip
    const/4 v4, 0x4
    const/4 v5, 0x5
    :cond_9d
    const/4 v6, 0x2
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getListView()Z
    move-result v4
    if-nez v4, :cond_af
    if-eqz v1, :cond_af

    .line 461
    if-lt v3, v5, :cond_a5

    const/high16 v4, 0x41180000    # 9.5f

    goto :goto_ac

    :cond_a5
    if-ne v3, v4, :cond_aa

    const/high16 v4, 0x41200000    # 10.0f

    goto :goto_ac

    :cond_aa
    const/high16 v4, 0x41300000    # 11.0f

    :goto_ac
    invoke-virtual {v1, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 463
    :cond_af
    if-eqz v2, :cond_bb

    .line 464
    if-lt v3, v5, :cond_b6

    const/high16 v3, 0x41000000    # 8.0f

    goto :goto_b8

    :cond_b6
    const/high16 v3, 0x41100000    # 9.0f

    :goto_b8
    invoke-virtual {v2, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 466
    :cond_bb
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 467
    const-string v3, "a"

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {p1, v3}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 468
    const-string v4, "c"

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {p1, v4}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/Drawable;

    .line 469
    const-string v5, "e"

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {p1, v5}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 470
    const-string v6, "f"

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {p1, v6}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 471
    if-eqz v1, :cond_f0

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 472
    :cond_f0
    if-eqz p3, :cond_f7

    if-eqz v4, :cond_f7

    invoke-virtual {p3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 473
    :cond_f7
    if-eqz v2, :cond_12d

    .line 474
    if-lez v5, :cond_112

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "Hz"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_123

    .line 475
    :cond_112
    iget-object p3, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;

    move-result-object p3

    const-string v1, "dr_auto_label"

    const-string v3, "AUTO"

    invoke-static {p3, v1, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 476
    :goto_123
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 477
    const/4 p3, -0x1

    if-eq p1, p3, :cond_12a

    const/4 v0, 0x1

    :cond_12a
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setSelected(Z)V

    invoke-static {v2, v5}, Lcom/rrs/dravion/ui/DravionPillStyler;->styleRateTextView(Landroid/widget/TextView;I)V
    :try_end_12d
    .catchall {:try_start_64 .. :try_end_12d} :catchall_12e

    .line 481
    :cond_12d
    goto :goto_136

    .line 479
    :catchall_12e
    move-exception p1

    .line 480
    const-string p3, "Dravion"

    const-string v0, "Tile bind failed"

    invoke-static {p3, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 482
    :goto_136
    # Fix49: accent ripple + colored shadow + press scale on tiles
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0, p2}, Lcom/rrs/dravion/ui/DravionMotion;->applyLeaf(Landroid/content/Context;Landroid/view/View;)V
    return-object p2
.end method

.method setItems(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 421
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->items:Ljava/util/List;

    .line 422
    return-void
.end method
