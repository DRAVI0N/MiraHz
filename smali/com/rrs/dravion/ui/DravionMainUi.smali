.class public final Lcom/rrs/dravion/ui/DravionMainUi;
.super Ljava/lang/Object;
.source "DravionMainUi.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Dravion"

.field private static current:Lcom/rrs/dravion/ui/DravionMainUi;

.field private static pendingHome:Z
.field private static previousContentPage:I


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final chips:[Landroid/widget/TextView;

.field private final chipsScroll:Landroid/view/View;

.field private final header:Landroid/view/View;

.field private lastHeaderHeight:I

.field private final navApps:Landroid/widget/LinearLayout;

.field private final navHome:Landroid/widget/LinearLayout;

.field private final navSettings:Landroid/widget/LinearLayout;

.field private page:I

.field private pageListener:Ljava/lang/Object;

.field private final pager:Landroid/view/View;

.field private final permissionsPage:Landroid/view/View;

.field private final searchEdit:Landroid/widget/EditText;

.field private final searchRow:Landroid/view/View;

.field private final settingsPage:Landroid/view/View;

.field private final segGrid:Landroid/widget/ImageView;

.field private final segRobot:Landroid/widget/ImageView;

.field private final subTitle:Landroid/widget/TextView;

.field private final title:Landroid/widget/TextView;

.field private transformListener:Ljava/lang/Object;

.field private final viewSegment:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .registers 4

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    const/4 v0, -0x1

    iput v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->lastHeaderHeight:I

    .line 45
    const/4 v0, 0x0

    iput v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I

    .line 50
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    .line 51
    const-string p1, "dr_header"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->header:Landroid/view/View;

    .line 52
    const-string p1, "view_pager"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    const-string p1, "dr_settings_page"
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->settingsPage:Landroid/view/View;

    const-string p1, "dr_permissions_page"
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->permissionsPage:Landroid/view/View;

    .line 53
    const-string p1, "dr_page_title"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->title:Landroid/widget/TextView;

    .line 54
    const-string p1, "dr_page_sub"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->subTitle:Landroid/widget/TextView;

    .line 55
    const-string p1, "dr_search_row"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->searchRow:Landroid/view/View;

    .line 56
    const-string p1, "dr_chips_scroll"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->chipsScroll:Landroid/view/View;

    .line 57
    const-string p1, "dr_search"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->searchEdit:Landroid/widget/EditText;

    .line 58
    const-string p1, "dr_view_segment"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->viewSegment:Landroid/view/View;

    .line 59
    const-string p1, "dr_seg_grid"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->segGrid:Landroid/widget/ImageView;

    .line 60
    const-string p1, "dr_seg_robot"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->segRobot:Landroid/widget/ImageView;

    .line 61
    const/4 p1, 0x3

    new-array p1, p1, [Landroid/widget/TextView;

    .line 62
    const-string v1, "dr_chip_all"

    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    aput-object v1, p1, v0

    .line 63
    const-string v0, "dr_chip_system"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x1

    aput-object v0, p1, v1

    .line 64
    const-string v0, "dr_chip_sideloaded"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x2

    aput-object v0, p1, v1

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->chips:[Landroid/widget/TextView;

    .line 65
    const-string p1, "dr_nav_home"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navHome:Landroid/widget/LinearLayout;

    .line 66
    const-string p1, "dr_nav_apps"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navApps:Landroid/widget/LinearLayout;

    # Fix98: Access dock tab removed; Permissions page (index 2)
    # stays reachable from Settings row + first-run setup.

    .line 68
    const-string p1, "dr_nav_settings"

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navSettings:Landroid/widget/LinearLayout;

    .line 69
    return-void
.end method

.method public static showSettings()V
    .registers 3

    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;
    if-eqz v0, :done

    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->getPage()I
    move-result v1
    const/4 v2, 0x3
    if-ne v1, v2, :save_previous
    goto :go_settings

    :save_previous
    sput v1, Lcom/rrs/dravion/ui/DravionMainUi;->previousContentPage:I

    :go_settings
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionMainUi;->setPage(I)V

    :done
    return-void
.end method

.method public static showPermissions()V
    .registers 3

    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;
    if-eqz v0, :done

    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->getPage()I
    move-result v1
    const/4 v2, 0x2
    if-ne v1, v2, :save_previous
    goto :go_permissions

    :save_previous
    sput v1, Lcom/rrs/dravion/ui/DravionMainUi;->previousContentPage:I

    :go_permissions
    invoke-direct {v0, v2}, Lcom/rrs/dravion/ui/DravionMainUi;->setPage(I)V

    :done
    return-void
.end method

.method public static showAppList()V
    .registers 2

    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;
    if-eqz v0, :done
    const/4 v1, 0x0
    invoke-direct {v0, v1}, Lcom/rrs/dravion/ui/DravionMainUi;->setPage(I)V
    :done
    return-void
.end method

.method public static hasCurrent()Z
    .registers 1
    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;
    if-eqz v0, :none
    const/4 v0, 0x1
    return v0
    :none
    const/4 v0, 0x0
    return v0
.end method

.method public static handleBack()Z
    .registers 4

    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;
    if-eqz v0, :not_settings

    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->getPage()I
    move-result v1
    const/4 v2, 0x2
    if-lt v1, v2, :not_settings

    sget v3, Lcom/rrs/dravion/ui/DravionMainUi;->previousContentPage:I
    if-ltz v3, :default_page
    const/4 v2, 0x3
    if-gt v3, v2, :default_page
    if-ne v3, v1, :restore_page

    :default_page
    const/4 v3, 0x0

    :restore_page
    invoke-direct {v0, v3}, Lcom/rrs/dravion/ui/DravionMainUi;->setPage(I)V
    const/4 v0, 0x1
    return v0

    :not_settings
    const/4 v0, 0x0
    return v0
.end method

.method static synthetic access$000(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/view/View;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->header:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lcom/rrs/dravion/ui/DravionMainUi;)I
    .registers 1

    .line 23
    iget p0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->lastHeaderHeight:I

    return p0
.end method

.method static synthetic access$102(Lcom/rrs/dravion/ui/DravionMainUi;I)I
    .registers 2

    .line 23
    iput p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->lastHeaderHeight:I

    return p1
.end method

.method static synthetic access$200(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/app/Activity;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$300(Lcom/rrs/dravion/ui/DravionMainUi;II)V
    .registers 3

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionMainUi;->setPagerMargins(II)V

    return-void
.end method

.method static synthetic access$400(Lcom/rrs/dravion/ui/DravionMainUi;Ljava/lang/String;)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->applyQuery(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->setFilter(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->setPage(I)V

    return-void
.end method

.method static synthetic access$700(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/widget/EditText;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->searchEdit:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$800(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->applyPage(I)V

    return-void
.end method

.method static synthetic access$900(Lcom/rrs/dravion/ui/DravionMainUi;IF)V
    .registers 3

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionMainUi;->transformPages(IF)V

    return-void
.end method

.method private addPageListener()V
    .registers 7

    .line 294
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pageListener:Ljava/lang/Object;

    if-eqz v0, :cond_5

    return-void

    .line 298
    :cond_5
    :try_start_5
    const-string v0, "androidx.viewpager.widget.ViewPager$i"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 299
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    new-instance v5, Lcom/rrs/dravion/ui/DravionMainUi$13;

    invoke-direct {v5, p0}, Lcom/rrs/dravion/ui/DravionMainUi$13;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-static {v1, v3, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    .line 317
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "b"

    new-array v2, v2, [Ljava/lang/Class;

    aput-object v0, v2, v4

    invoke-virtual {v3, v5, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 318
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pageListener:Ljava/lang/Object;
    :try_end_39
    .catchall {:try_start_5 .. :try_end_39} :catchall_3a

    .line 322
    goto :goto_42

    .line 320
    :catchall_3a
    move-exception v0

    .line 321
    const-string v1, "Dravion"

    const-string v2, "Could not register ViewPager page listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 323
    :goto_42
    return-void
.end method

.method private animatePageEntrance()V
    .registers 7
    # Fix49: incoming-only page entrance + dock pill pop.
    # Outgoing page is already GONE/instant-switched, so no overlap.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    if-eqz v0, :done
    iget v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I
    const/4 v2, 0x1
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navHome:Landroid/widget/LinearLayout;
    if-eqz v1, :enter_ready
    const/4 v2, 0x1
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navApps:Landroid/widget/LinearLayout;
    const/4 v5, 0x1
    if-eq v1, v5, :enter_ready
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionMainUi;->permissionsPage:Landroid/view/View;
    # Fix98: no Access tab; pop the Settings pill (Permissions lives there)
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navSettings:Landroid/widget/LinearLayout;
    const/4 v5, 0x2
    if-eq v1, v5, :enter_ready
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionMainUi;->settingsPage:Landroid/view/View;
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navSettings:Landroid/widget/LinearLayout;
    :enter_ready
    if-eqz v3, :dock_pop
    invoke-static {v0, v3, v2}, Lcom/rrs/dravion/ui/DravionMotion;->enter(Landroid/content/Context;Landroid/view/View;I)V
    :dock_pop
    if-eqz v4, :done
    invoke-static {v0, v4}, Lcom/rrs/dravion/ui/DravionMotion;->pop(Landroid/content/Context;Landroid/view/View;)V
    :done
    return-void
.end method

.method private applyPage(I)V
    .registers 9

    .line 450
    iget v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I
    if-eq v0, p1, :page_history_done
    const/4 v1, 0x2
    if-lt p1, v1, :page_history_done
    sput v0, Lcom/rrs/dravion/ui/DravionMainUi;->previousContentPage:I
    :page_history_done
    iput p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I
    move v5, p1

    const/4 v6, 0x2
    if-lt v5, v6, :not_special_page
    const/4 v6, 0x1
    goto :special_page_check_done
    :not_special_page
    const/4 v6, 0x0
    :special_page_check_done

    # Fix43: pager (App List/Categories) must not show through the
    # translucent Permissions/Settings overlays.
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;
    if-eqz v1, :pager_visibility_done
    const/4 v2, 0x0
    if-eqz v6, :set_pager_visibility
    # Fix59: GONE, not INVISIBLE. INVISIBLE pager kept drawing/laying
    # out under Permissions/Settings and showed through during fades.
    const/16 v2, 0x8
    :set_pager_visibility
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V
    :pager_visibility_done

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->settingsPage:Landroid/view/View;
    if-eqz v1, :settings_visibility_done
    const/16 v2, 0x8
    const/4 v3, 0x3
    if-ne v5, v3, :set_settings_visibility
    const/4 v2, 0x0
    :set_settings_visibility
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V
    :settings_visibility_done

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->permissionsPage:Landroid/view/View;
    if-eqz v1, :permissions_visibility_done
    const/16 v2, 0x8
    const/4 v3, 0x2
    if-ne v5, v3, :set_permissions_visibility
    const/4 v2, 0x0
    :set_permissions_visibility
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V
    :permissions_visibility_done

    .line 451
    const/4 v0, 0x0

    if-nez p1, :cond_7

    const/4 p1, 0x1

    goto :goto_8

    :cond_7
    move p1, v0

    .line 452
    :goto_8
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->title:Landroid/widget/TextView;

    if-eqz v1, :cond_26

    .line 453
    if-eqz p1, :cond_19

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    const-string v3, "dr_app_list"

    const-string v4, "App List"

    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :goto_23

    .line 454
    :cond_19
    const/4 v3, 0x1
    if-ne v5, v3, :check_permissions_title
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    const-string v3, "tab_categories_test"
    const-string v4, "Categories"
    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :goto_23

    :check_permissions_title
    const/4 v3, 0x2
    if-ne v5, v3, :settings_title
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    const-string v3, "dr_permissions"
    const-string v4, "Permissions"
    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :goto_23

    :settings_title
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    const-string v3, "dr_settings_title"
    const-string v4, "Settings"
    invoke-static {v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2

    .line 453
    :goto_23
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 456
    :cond_26
    # Fix37: mono micro-subtitle on every page (Thor-style header).
    # v2 must stay 8 (GONE) for the visibility logic below.
    const/16 v2, 0x8
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->subTitle:Landroid/widget/TextView;
    if-eqz v1, :cond_45
    const/4 v3, 0x0
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V
    const/4 v3, 0x1
    if-ne v5, v3, :subtitle_check_permissions
    const-string v3, "dr_sub_categories"
    const-string v4, "Refresh profiles"
    goto :subtitle_set
    :subtitle_check_permissions
    const/4 v3, 0x2
    if-ne v5, v3, :subtitle_check_settings
    const-string v3, "dr_sub_permissions"
    const-string v4, "Access setup"
    goto :subtitle_set
    :subtitle_check_settings
    const/4 v3, 0x3
    if-ne v5, v3, :subtitle_app_list
    const-string v3, "dr_sub_settings"
    const-string v4, "MiraHz configuration"
    goto :subtitle_set
    :subtitle_app_list
    const-string v3, "dr_refresh_control"
    const-string v4, "Refresh control"
    :subtitle_set
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    invoke-static {v1, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->subTitle:Landroid/widget/TextView;
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 460
    :cond_45
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->searchRow:Landroid/view/View;

    if-eqz v1, :cond_51

    if-eqz p1, :cond_4d
    move v3, v0
    goto :goto_4e

    :cond_4d
    move v3, v2

    :goto_4e
    if-eqz v6, :search_settings_done
    move v3, v2
    :search_settings_done
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 461
    :cond_51
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->chipsScroll:Landroid/view/View;

    if-eqz v1, :cond_5d

    if-eqz p1, :cond_59

    move v3, v0

    goto :goto_5a

    :cond_59
    move v3, v2

    :goto_5a
    if-eqz v6, :chips_settings_done
    move v3, v2
    :chips_settings_done
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 462
    :cond_5d
    const-string v1, "dr_header_action"

    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 463
    if-eqz v1, :cond_6d

    if-eqz p1, :cond_69

    move v3, v0

    goto :goto_6a

    :cond_69
    move v3, v2

    :goto_6a
    if-eqz v6, :action_settings_done
    move v3, v2
    :action_settings_done
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 464
    :cond_6d
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->viewSegment:Landroid/view/View;

    if-eqz v1, :cond_78

    if-eqz p1, :cond_74

    goto :goto_75

    :cond_74
    move v0, v2

    :goto_75
    if-eqz v6, :segment_settings_done
    move v0, v2
    :segment_settings_done
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 465
    :cond_78
    if-eqz p1, :cond_7d
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->updateFilterVisuals()V

    .line 466
    :cond_7d
    iget v3, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I
    const/4 v4, 0x3
    if-ne v3, v4, :settings_scroll_done
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->settingsPage:Landroid/view/View;
    if-eqz v1, :settings_scroll_done
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    const-string v3, "dr_settings_root"
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    instance-of v2, v1, Landroid/widget/ScrollView;
    if-eqz v2, :settings_scroll_done
    check-cast v1, Landroid/widget/ScrollView;
    const/4 v2, 0x0
    invoke-virtual {v1, v2, v2}, Landroid/widget/ScrollView;->scrollTo(II)V
    :settings_scroll_done

    # Fix68: header height changes per page (search/chips GONE on
    # Settings/Permissions/Categories). Re-sync pager top margin to
    # the measured header height after this visibility change lays
    # out; the OnGlobalLayoutListener alone left a stale small margin
    # for frames after returning to App List (tiles over chips).
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->header:Landroid/view/View;
    if-eqz v1, :margin_post_done
    new-instance v2, Lcom/rrs/dravion/ui/DravionMainUi$2;
    invoke-direct {v2, p0}, Lcom/rrs/dravion/ui/DravionMainUi$2;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :margin_post_done

    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->updateDock()V

    .line 467
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->animatePageEntrance()V

    .line 468
    return-void
.end method

.method private applyPageTransformer()V
    .registers 7

    .line 330
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->transformListener:Ljava/lang/Object;

    if-eqz v0, :cond_5

    return-void

    .line 332
    :cond_5
    :try_start_5
    const-string v0, "androidx.viewpager.widget.ViewPager$i"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 333
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    new-instance v5, Lcom/rrs/dravion/ui/DravionMainUi$14;

    invoke-direct {v5, p0}, Lcom/rrs/dravion/ui/DravionMainUi$14;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-static {v1, v3, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    .line 351
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "b"

    new-array v2, v2, [Ljava/lang/Class;

    aput-object v0, v2, v4

    invoke-virtual {v3, v5, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 352
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->transformListener:Ljava/lang/Object;
    :try_end_39
    .catchall {:try_start_5 .. :try_end_39} :catchall_3a

    .line 356
    goto :goto_42

    .line 354
    :catchall_3a
    move-exception v0

    .line 355
    const-string v1, "Dravion"

    const-string v2, "Could not register ViewPager transform listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 357
    :goto_42
    return-void
.end method

.method private applyQuery(Ljava/lang/String;)V
    .registers 10

    .line 506
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionAppList;->setQuery(Ljava/lang/String;)V

    .line 509
    :try_start_3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "x"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 510
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 511
    if-eqz v0, :cond_66

    .line 512
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "f"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 513
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 514
    nop

    .line 515
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_35
    if-ge v4, v3, :cond_5c

    aget-object v5, v1, v4

    .line 516
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "j"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_59

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_59

    .line 517
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    aget-object v6, v6, v2

    const-class v7, Ljava/lang/Object;

    if-ne v6, v7, :cond_59

    .line 518
    nop

    .line 519
    goto :goto_5d

    .line 515
    :cond_59
    add-int/lit8 v4, v4, 0x1

    goto :goto_35

    :cond_5c
    const/4 v5, 0x0

    .line 522
    :goto_5d
    if-eqz v5, :cond_66

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v5, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_66
    .catchall {:try_start_3 .. :try_end_66} :catchall_67

    .line 526
    :cond_66
    goto :goto_6f

    .line 524
    :catchall_67
    move-exception p1

    .line 525
    const-string v0, "Dravion"

    const-string v1, "Search query sync failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 527
    :goto_6f
    return-void
.end method

.method private bind()V
    .registers 7

    .line 155
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->onContent(Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->settingsPage:Landroid/view/View;
    if-eqz v0, :settings_bind_done
    if-eqz v1, :settings_bind_done
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->bindPage(Landroid/app/Activity;Landroid/view/View;)V
    :settings_bind_done

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    if-eqz v0, :permissions_bind_done
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->bindPage(Landroid/app/Activity;)V
    :permissions_bind_done

    .line 157
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->header:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$1;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionMainUi$1;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 167
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->header:Landroid/view/View;

    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$2;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionMainUi$2;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 178
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->addPageListener()V

    .line 179
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->applyPageTransformer()V

    .line 181
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->searchEdit:Landroid/widget/EditText;

    if-eqz v0, :cond_2f

    .line 182
    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$3;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionMainUi$3;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 197
    :cond_2f
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->chips:[Landroid/widget/TextView;

    if-eqz v0, :cond_49

    .line 198
    const/4 v0, 0x0

    :goto_34
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->chips:[Landroid/widget/TextView;

    array-length v2, v1

    if-ge v0, v2, :cond_49

    .line 199
    nop

    .line 200
    aget-object v1, v1, v0

    if-eqz v1, :cond_46

    .line 201
    new-instance v2, Lcom/rrs/dravion/ui/DravionMainUi$4;

    invoke-direct {v2, p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi$4;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    :cond_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    .line 210
    :cond_49
    const-string v0, "dr_filter_button"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 211
    const-string v1, "dr_header_action"

    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    # Fix109: restore persisted view mode + extra filter
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "dr_app_list_view"
    const/4 v4, 0x0
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAppList;->setListView(Z)V
    const-string v3, "dr_app_extra_filter"
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAppList;->setExtraFilter(I)V

    # Fix109: filter button (mode 1) opens filter sheet; header list icon (mode 0) toggles grid/list. Before, both shared one cycle-filter listener.
    if-eqz v0, :cond_5f
    new-instance v2, Lcom/rrs/dravion/ui/DravionMainUi$5;
    const/4 v3, 0x1
    invoke-direct {v2, p0, v3}, Lcom/rrs/dravion/ui/DravionMainUi$5;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const-string v2, "Filter apps"
    invoke-virtual {v0, v2}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_5f
    if-eqz v1, :cond_64
    new-instance v2, Lcom/rrs/dravion/ui/DravionMainUi$5;
    const/4 v3, 0x0
    invoke-direct {v2, p0, v3}, Lcom/rrs/dravion/ui/DravionMainUi$5;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    :cond_64
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->segGrid:Landroid/widget/ImageView;

    if-eqz v0, :cond_70

    .line 221
    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$6;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionMainUi$6;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 228
    :cond_70
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->segRobot:Landroid/widget/ImageView;

    if-eqz v0, :cond_7c

    .line 229
    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$7;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionMainUi$7;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->segGrid:Landroid/widget/ImageView;
    if-eqz v0, :seg_tip_robot
    const-string v1, "All apps"
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTooltipText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
    :seg_tip_robot
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->segRobot:Landroid/widget/ImageView;
    if-eqz v0, :seg_tip_done
    const-string v1, "System apps"
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTooltipText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
    :seg_tip_done

    .line 236
    :cond_7c
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navHome:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_88

    .line 237
    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$8;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionMainUi$8;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    :cond_88
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navApps:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_94

    .line 245
    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$9;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionMainUi$9;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 252
    :cond_94
    # Fix98: Access dock tab removed, no Access listener to bind.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navSettings:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_ac

    .line 261
    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$11;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionMainUi$11;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    :cond_ac
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getFilter()I

    move-result v0

    if-ltz v0, :cond_b9

    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getFilter()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->setFilter(I)V

    .line 271
    :cond_b9
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->getPage()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->applyPage(I)V

    .line 272
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->header:Landroid/view/View;

    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$12;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionMainUi$12;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 278
    return-void
.end method

.method private detach()V
    .registers 2

    .line 111
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pageListener:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->removePagerListener(Ljava/lang/Object;)V

    .line 112
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->transformListener:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->removePagerListener(Ljava/lang/Object;)V

    .line 113
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pageListener:Ljava/lang/Object;

    .line 114
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->transformListener:Ljava/lang/Object;

    .line 115
    return-void
.end method

.method public static detach(Landroid/app/Activity;)V
    .registers 3

    .line 104
    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;

    .line 105
    if-eqz v0, :cond_10

    iget-object v1, v0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    if-eq v1, p0, :cond_9

    goto :goto_10

    .line 106
    :cond_9
    const/4 p0, 0x0

    sput-object p0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;

    .line 107
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->detach()V

    .line 108
    return-void

    .line 105
    :cond_10
    :goto_10
    return-void
.end method

.method private find(Ljava/lang/String;)Landroid/view/View;
    .registers 3

    .line 72
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 73
    if-nez p1, :cond_a

    const/4 p1, 0x0

    goto :goto_10

    :cond_a
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_10
    return-object p1
.end method

.method private getPage()I
    .registers 5

    .line 421
    :try_start_0
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getCurrentItem"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 422
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 423
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_22

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_23

    return v0

    .line 426
    :cond_22
    goto :goto_2b

    .line 424
    :catchall_23
    move-exception v0

    .line 425
    const-string v1, "Dravion"

    const-string v2, "getCurrentItem failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 427
    :goto_2b
    iget v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I

    return v0
.end method

.method public static install(Landroid/app/Activity;)V
    .registers 3

    .line 78
    if-nez p0, :cond_3

    return-void

    .line 79
    :cond_3
    :try_start_3
    const/4 v1, 0x0

    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;

    if-eqz v0, :cond_12

    .line 80
    iget-object v1, v0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    if-ne v1, p0, :cond_f

    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->detach()V

    const/4 v1, 0x0

    goto :goto_12

    .line 81
    :cond_f
    # Fix47: a second TabActivity instance (e.g. notification tap while
    # the launcher instance still exists) used to null v0 then call
    # getPage() on it -- NPE caught by install's catchall, bind() never
    # ran, and the new instance showed the unstyled legacy UI (no
    # subtitle, unselected chips, no dock pill, header under status
    # bar). Preserve the old page, detach the old shell, bind the new.
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->getPage()I

    move-result v1

    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->detach()V

    .line 83
    :cond_12
    :goto_12
    new-instance v0, Lcom/rrs/dravion/ui/DravionMainUi;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionMainUi;-><init>(Landroid/app/Activity;)V

    iput v1, v0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I

    .line 84
    iget-object p0, v0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    if-eqz p0, :cond_26

    iget-object p0, v0, Lcom/rrs/dravion/ui/DravionMainUi;->header:Landroid/view/View;

    if-nez p0, :cond_20

    goto :goto_26

    .line 85
    :cond_20
    sput-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;

    .line 86
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->bind()V
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_27

    .line 89
    goto :goto_2f

    .line 84
    :cond_26
    :goto_26
    return-void

    .line 87
    :catchall_27
    move-exception p0

    .line 88
    const-string v0, "Dravion"

    const-string v1, "DravionMainUi.install failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 90
    :goto_2f
    return-void
.end method

.method public static onResume(Landroid/app/Activity;)V
    .registers 3

    .line 138
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->ensureFresh(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 139
    :cond_7
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAppList;->applyGridColumns(Landroid/app/Activity;)V

    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;
    if-eqz v0, :resume_bind_done
    iget-object v1, v0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    if-ne v1, p0, :resume_bind_done
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->bindHeaderActions()V
    :resume_bind_done

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->refreshInline(Landroid/app/Activity;)V

    .line 140
    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;

    .line 141
    if-eqz v0, :cond_2a

    iget-object v1, v0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    if-eq v1, p0, :cond_13

    goto :goto_2a

    .line 142
    :cond_13
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->applyPageTransformer()V

    .line 143
    sget-boolean p0, Lcom/rrs/dravion/ui/DravionMainUi;->pendingHome:Z

    if-eqz p0, :cond_22

    .line 144
    const/4 p0, 0x0

    sput-boolean p0, Lcom/rrs/dravion/ui/DravionMainUi;->pendingHome:Z

    .line 145
    const/4 p0, 0x0

    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionMainUi;->setPage(I)V

    goto :goto_29

    .line 147
    :cond_22
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->getPage()I

    move-result p0

    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionMainUi;->applyPage(I)V
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2b

    .line 151
    :goto_29
    goto :goto_33

    .line 141
    :cond_2a
    :goto_2a
    return-void

    .line 149
    :catchall_2b
    move-exception p0

    .line 150
    const-string v0, "Dravion"

    const-string v1, "DravionMainUi.onResume failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    :goto_33
    return-void
.end method

.method public static refreshAnimation()V
    .registers 1

    .line 97
    sget-object v0, Lcom/rrs/dravion/ui/DravionMainUi;->current:Lcom/rrs/dravion/ui/DravionMainUi;

    .line 98
    if-nez v0, :cond_5

    return-void

    .line 99
    :cond_5
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->applyPageTransformer()V

    .line 100
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->resetPageVisuals()V

    .line 101
    return-void
.end method

.method private removePagerListener(Ljava/lang/Object;)V
    .registers 8

    .line 118
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    if-eqz v0, :cond_3c

    if-nez p1, :cond_7

    goto :goto_3c

    .line 120
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_32

    aget-object v3, v0, v2

    .line 121
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 122
    if-ne v4, p1, :cond_24

    .line 123
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2f

    .line 124
    :cond_24
    instance-of v3, v4, Ljava/util/List;
    :try_end_26
    .catchall {:try_start_7 .. :try_end_26} :catchall_33

    if-eqz v3, :cond_2f

    .line 126
    :try_start_28
    check-cast v4, Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_2e

    .line 128
    goto :goto_2f

    .line 127
    :catchall_2e
    move-exception v3

    .line 120
    :cond_2f
    :goto_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 133
    :cond_32
    goto :goto_3b

    .line 131
    :catchall_33
    move-exception p1

    .line 132
    const-string v0, "Dravion"

    const-string v1, "Could not remove ViewPager listener"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 134
    :goto_3b
    return-void

    .line 118
    :cond_3c
    :goto_3c
    return-void
.end method

.method public static requestHome()V
    .registers 1

    .line 93
    const/4 v0, 0x1

    sput-boolean v0, Lcom/rrs/dravion/ui/DravionMainUi;->pendingHome:Z

    .line 94
    return-void
.end method

.method private resetPageVisuals()V
    .registers 5

    .line 391
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_7

    return-void

    .line 392
    :cond_7
    check-cast v0, Landroid/view/ViewGroup;

    .line 393
    const/4 v1, 0x0

    :goto_a
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 394
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 395
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 396
    invoke-virtual {v2, v3}, Landroid/view/View;->setScaleX(F)V

    .line 397
    invoke-virtual {v2, v3}, Landroid/view/View;->setScaleY(F)V

    .line 393
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 399
    :cond_22
    return-void
.end method


.method static synthetic access$1000(Lcom/rrs/dravion/ui/DravionMainUi;)V
    .registers 1
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->toggleViewMode()V
    return-void
.end method

.method static synthetic access$1100(Lcom/rrs/dravion/ui/DravionMainUi;)V
    .registers 1
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->showFilterSheet()V
    return-void
.end method

.method static synthetic access$1200(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    .registers 2
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->applyExtraFilter(I)V
    return-void
.end method

# Fix109: header list icon toggles grid/list (was cycling filter, same as filter button)
.method private toggleViewMode()V
    .registers 6
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getListView()Z
    move-result v0
    xor-int/lit8 v0, v0, 0x1
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAppList;->setListView(Z)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_app_list_view"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    # Fix110: apply directly to this activity's grid (not only via
    # setListView's all-instances post) and toast so the tap is visible
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->applyGridColumns(Landroid/app/Activity;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->updateFilterVisuals()V
    return-void
.end method

# Fix110: (re)bind header list/filter listeners. Called from bind()
# and onResume so a stale/overwritten listener can never leave the
# old cycle-filter behaviour or a dead button.
.method private bindHeaderActions()V
    .registers 5
    const-string v0, "dr_filter_button"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :bha_list
    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$5;
    const/4 v2, 0x1
    invoke-direct {v1, p0, v2}, Lcom/rrs/dravion/ui/DravionMainUi$5;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V
    :bha_list
    const-string v0, "dr_header_action"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :bha_done
    new-instance v1, Lcom/rrs/dravion/ui/DravionMainUi$5;
    const/4 v2, 0x0
    invoke-direct {v1, p0, v2}, Lcom/rrs/dravion/ui/DravionMainUi$5;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V
    :bha_done
    return-void
.end method

.method private applyExtraFilter(I)V
    .registers 5
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionAppList;->setExtraFilter(I)V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_app_extra_filter"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v1
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->updateFilterVisuals()V
    return-void
.end method

# Fix109: filter button opens shared-sheet filter options (was cycling All/System/Sideloaded)
.method private showFilterSheet()V
    .registers 8
    const/16 v0, 0x8
    new-array v0, v0, [Ljava/lang/CharSequence;
    const/4 v1, 0x0
    const-string v2, "All apps (clear filter, Sort A to Z)"
    aput-object v2, v0, v1
    const/4 v1, 0x1
    const-string v2, "Configured only"
    aput-object v2, v0, v1
    const/4 v1, 0x2
    const-string v2, "Auto only (not configured)"
    aput-object v2, v0, v1
    const/4 v1, 0x3
    const-string v2, "60 Hz"
    aput-object v2, v0, v1
    const/4 v1, 0x4
    const-string v2, "90 Hz"
    aput-object v2, v0, v1
    const/4 v1, 0x5
    const-string v2, "120 Hz"
    aput-object v2, v0, v1
    const/4 v1, 0x6
    const-string v2, "Sort A to Z (default)"
    aput-object v2, v0, v1
    const/4 v1, 0x7
    const-string v2, "Sort Z to A"
    aput-object v2, v0, v1
    new-instance v3, Lcom/rrs/dravion/ui/DravionMainUi$15;
    invoke-direct {v3, p0}, Lcom/rrs/dravion/ui/DravionMainUi$15;-><init>(Lcom/rrs/dravion/ui/DravionMainUi;)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    const-string v2, "Filter apps"
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getExtraFilter()I
    move-result v4
    invoke-static {v1, v2, v0, v4, v3}, Lcom/rrs/dravion/ui/DravionRatePicker;->show(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)V
    return-void
.end method

.method private setFilter(I)V
    .registers 2

    .line 490
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionAppList;->setFilter(I)V

    .line 491
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->updateFilterVisuals()V

    .line 492
    return-void
.end method

.method private setPage(I)V
    .registers 10

    # Dismiss the search keyboard whenever navigation changes pages.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    if-eqz v0, :page_keyboard_done
    invoke-virtual {v0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :page_keyboard_done
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v2
    if-eqz v2, :page_keyboard_done
    const-string v3, "input_method"
    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
    instance-of v4, v3, Landroid/view/inputmethod/InputMethodManager;
    if-eqz v4, :page_keyboard_done
    check-cast v3, Landroid/view/inputmethod/InputMethodManager;
    const/4 v4, 0x0
    invoke-virtual {v3, v2, v4}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :page_keyboard_done

    # Fix46: bundled androidx ViewPager has NO setCurrentItem(int,boolean)
    # overload (only setCurrentItem(int), which smooth-scrolls after first
    # layout). The old reflective lookup therefore fell back to the smooth
    # variant -- tab ghosting. w(IZZI) is the bundled (obfuscated)
    # setCurrentItemInternal(item, smoothScroll, always, velocity);
    # smoothScroll=false switches instantly at every Animation Intensity.
    :try_start_fix46
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;
    if-eqz v0, :fix46_page_done
    check-cast v0, Landroidx/viewpager/widget/ViewPager;
    const/4 v1, 0x0
    invoke-virtual {v0, p1, v1, v1, v1}, Landroidx/viewpager/widget/ViewPager;->w(IZZI)V
    :fix46_page_done
    :try_end_fix46
    .catchall {:try_start_fix46 .. :try_end_fix46} :catchall_fix46
    goto :goto_6a

    :catchall_fix46
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "setCurrentItem failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 445
    :goto_6a
    iput p1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I

    .line 446
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->applyPage(I)V

    .line 447
    return-void
.end method

.method private setPagerMargins(II)V
    .registers 7

    .line 282
    :try_start_0
    move v2, p1
    move v3, p2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;
    if-eqz v0, :settings_margin
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v1, :settings_margin
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->pager:Landroid/view/View;
    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :settings_margin
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->settingsPage:Landroid/view/View;
    if-eqz v0, :permissions_margin
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    instance-of v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v0, :permissions_margin
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->settingsPage:Landroid/view/View;
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :permissions_margin
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->permissionsPage:Landroid/view/View;
    if-eqz v0, :margin_done
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    instance-of v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v0, :margin_done
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->permissionsPage:Landroid/view/View;
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :margin_done
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    .line 290
    goto :goto_22

    .line 288
    :catchall_1a
    move-exception p1

    .line 289
    const-string p2, "Dravion"

    const-string v0, "setPagerMargins failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 291
    :goto_22
    return-void
.end method

.method private styleNav(Landroid/widget/LinearLayout;Z)V
    .registers 10

    # Fix41: selected dock pill background is built in code with the
    # resolved accent primary. Previously setBackgroundResource(
    # dr_lime_pill_bg) (?attr/colorPrimary): the cached drawable kept
    # the previous theme's olive colour after accent change/recreate
    # (blue accent, olive pill in user screenshot). Programmatic
    # GradientDrawable + DravionAccent.primary() is correct for
    # preset/custom/Dynamic, solid accent pill.
    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :have_children

    goto :done

    :have_children
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz p2, :unselected_bg

    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/16 v5, 0x64

    invoke-static {v3, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v5, 0x1

    invoke-static {v3, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x0
    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :bg_done

    :unselected_bg
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    :bg_done
    if-eqz p2, :label_gone

    const/4 v3, 0x0

    goto :label_vis

    :label_gone
    const/16 v3, 0x8

    :label_vis
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    # Fix65 bug hunt: dock item accessible name even when label GONE
    instance-of v3, v2, Landroid/widget/TextView;
    if-eqz v3, :desc_done
    check-cast v2, Landroid/widget/TextView;
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v3
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V
    :desc_done

    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;

    if-eqz p2, :unselected_fg

    const-string v4, "colorOnPrimary"

    const/4 v5, 0x0

    const/4 v6, -0x1

    invoke-static {v3, v4, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v3

    goto :have_fg

    :unselected_fg
    const-string v4, "colorOnBackground"

    const/4 v5, 0x0

    const v6, -0xe4e0ea

    invoke-static {v3, v4, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v3

    :have_fg
    instance-of v4, v1, Landroid/widget/ImageView;

    if-eqz v4, :label_color

    check-cast v1, Landroid/widget/ImageView;

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    :label_color
    instance-of v4, v2, Landroid/widget/TextView;

    if-eqz v4, :done

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    :done
    return-void
.end method

.method private transformPages(IF)V
    .registers 3
    # Fix45: no page transformer alpha/scale (ghosting).
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionMainUi;->resetPageVisuals()V
    return-void
.end method

.method private updateDock()V
    .registers 5

    .line 471
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navHome:Landroid/widget/LinearLayout;
    iget v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I
    const/4 v2, 0x0
    if-nez v1, :home_unselected
    const/4 v2, 0x1
    :home_unselected
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionMainUi;->styleNav(Landroid/widget/LinearLayout;Z)V

    .line 472
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navApps:Landroid/widget/LinearLayout;
    iget v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I
    const/4 v2, 0x0
    const/4 v3, 0x1
    if-ne v1, v3, :apps_unselected
    const/4 v2, 0x1
    :apps_unselected
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionMainUi;->styleNav(Landroid/widget/LinearLayout;Z)V

    .line 474
    # Fix98: Settings pill selected for Settings (3) and for
    # Permissions (2), which is now opened from Settings/first-run.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi;->navSettings:Landroid/widget/LinearLayout;
    iget v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->page:I
    const/4 v2, 0x0
    const/4 v3, 0x2
    if-lt v1, v3, :settings_unselected
    const/4 v2, 0x1
    :settings_unselected
    invoke-direct {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionMainUi;->styleNav(Landroid/widget/LinearLayout;Z)V

    .line 475
    return-void
.end method

.method private updateFilterVisuals()V
    .registers 9

    .line 495
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getFilter()I

    move-result v0

    .line 496
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->chips:[Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1f

    .line 497
    move v1, v2

    :goto_b
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionMainUi;->chips:[Landroid/widget/TextView;

    array-length v5, v4

    if-ge v1, v5, :cond_1f

    .line 498
    aget-object v4, v4, v1

    if-eqz v4, :cond_1c

    if-ne v1, v0, :cond_18

    move v5, v3

    goto :goto_19

    :cond_18
    move v5, v2

    :goto_19
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setSelected(Z)V
    invoke-static {v4, v5}, Lcom/rrs/dravion/ui/DravionUi;->applyPillElevation(Landroid/view/View;Z)V
    # Fix110: no pop here - updateFilterVisuals runs on every header
    # tap, popping the selected chip each time read as flicker.

    .line 497
    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 501
    :cond_1f
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->segGrid:Landroid/widget/ImageView;

    if-eqz v1, :cond_2b

    if-nez v0, :cond_27

    move v4, v3

    goto :goto_28

    :cond_27
    move v4, v2

    :goto_28
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setSelected(Z)V
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionUi;->applyPillElevation(Landroid/view/View;Z)V

    .line 502
    :cond_2b
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi;->segRobot:Landroid/widget/ImageView;

    if-eqz v1, :cond_35

    if-ne v0, v3, :cond_32

    move v2, v3

    :cond_32
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setSelected(Z)V
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->applyPillElevation(Landroid/view/View;Z)V

    .line 503
    :cond_35
    # Fix109: clearer selected state for view toggle + filter button
    const-string v1, "dr_header_action"
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :fix109_filter_vis
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getListView()Z
    move-result v2
    invoke-virtual {v1, v2}, Landroid/view/View;->setSelected(Z)V
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->applyPillElevation(Landroid/view/View;Z)V
    instance-of v3, v1, Landroid/widget/ImageView;
    if-eqz v3, :fix109_filter_vis
    check-cast v1, Landroid/widget/ImageView;
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    if-eqz v2, :fix109_icon_list
    const-string v4, "dr_ic_apps"
    const-string v5, "Grid view"
    goto :fix109_icon_set
    :fix109_icon_list
    const-string v4, "dr_ic_list"
    const-string v5, "List view"
    :fix109_icon_set
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->drawableId(Landroid/content/Context;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :fix109_icon_done
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageResource(I)V
    :fix109_icon_done
    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setTooltipText(Ljava/lang/CharSequence;)V
    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V
    :fix109_filter_vis
    const-string v1, "dr_filter_button"
    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionMainUi;->find(Ljava/lang/String;)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :fix109_vis_done
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getExtraFilter()I
    move-result v4
    if-eqz v4, :fix109_filter_off
    const/4 v2, 0x1
    goto :fix109_filter_set
    :fix109_filter_off
    const/4 v2, 0x0
    :fix109_filter_set
    invoke-virtual {v1, v2}, Landroid/view/View;->setSelected(Z)V
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->applyPillElevation(Landroid/view/View;Z)V
    const/4 v2, 0x6
    if-eq v4, v2, :fix111_tip_az
    const/4 v2, 0x7
    if-eq v4, v2, :fix111_tip_za
    if-nez v4, :fix111_tip_active
    const-string v2, "Filter apps"
    goto :fix111_tip_set
    :fix111_tip_az
    const-string v2, "Filter: Sort A to Z"
    goto :fix111_tip_set
    :fix111_tip_za
    const-string v2, "Filter: Sort Z to A"
    goto :fix111_tip_set
    :fix111_tip_active
    const-string v2, "Filter active"
    :fix111_tip_set
    invoke-virtual {v1, v2}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    :fix109_vis_done
    return-void
.end method
