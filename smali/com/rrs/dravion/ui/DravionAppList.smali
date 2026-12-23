.class public final Lcom/rrs/dravion/ui/DravionAppList;
.super Ljava/lang/Object;
.source "DravionAppList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;
    }
.end annotation


# static fields
.field private static final INSTANCES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/rrs/dravion/ui/DravionAppList;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "Dravion"

.field private static sFilter:I

# Fix109: extra filter 0 none,1 configured,2 auto,3 60Hz,4 90Hz,5 120Hz,6 sort A-Z,7 sort Z-A
.field private static sExtraFilter:I

.field private static sListView:Z

.field private static sQuery:Ljava/lang/String;

.field private static sCachedItems:Ljava/util/List;

.field private static sHasLoaded:Z


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final adapter:Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;

.field private allItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final empty:Landroid/widget/TextView;

.field private final fragment:Ljava/lang/Object;

.field private final grid:Landroid/widget/GridView;

.field private loading:Landroid/widget/ProgressBar;

.field private liveData:Ljava/lang/Object;

.field private final main:Landroid/os/Handler;

.field private observer:Ljava/lang/Object;

.field private observing:Z

.field private final systemCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private viewModel:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/rrs/dravion/ui/DravionAppList;->INSTANCES:Ljava/util/List;

    .line 40
    const-string v0, ""

    sput-object v0, Lcom/rrs/dravion/ui/DravionAppList;->sQuery:Ljava/lang/String;

    .line 41
    const/4 v0, 0x0
    sput v0, Lcom/rrs/dravion/ui/DravionAppList;->sFilter:I
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionAppList;->sHasLoaded:Z

    return-void
.end method

.method public static hasLoaded()Z
    .locals 1
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionAppList;->sHasLoaded:Z
    return v0
.end method

.method private constructor <init>(Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/GridView;Landroid/widget/TextView;)V
    .registers 7

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->systemCache:Ljava/util/Map;

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->main:Landroid/os/Handler;

    .line 54
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->allItems:Ljava/util/List;

    sget-boolean v0, Lcom/rrs/dravion/ui/DravionAppList;->sHasLoaded:Z
    if-eqz v0, :cached_items_done
    sget-object v0, Lcom/rrs/dravion/ui/DravionAppList;->sCachedItems:Ljava/util/List;
    if-eqz v0, :cached_items_done
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->allItems:Ljava/util/List;
    :cached_items_done

    .line 57
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    .line 58
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionAppList;->fragment:Ljava/lang/Object;

    .line 59
    iput-object p3, p0, Lcom/rrs/dravion/ui/DravionAppList;->grid:Landroid/widget/GridView;

    .line 60
    iput-object p4, p0, Lcom/rrs/dravion/ui/DravionAppList;->empty:Landroid/widget/TextView;

    .line 61
    new-instance p1, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;-><init>(Lcom/rrs/dravion/ui/DravionAppList;Lcom/rrs/dravion/ui/DravionAppList$1;)V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList;->adapter:Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;

    .line 62
    return-void
.end method

.method static synthetic access$100(Lcom/rrs/dravion/ui/DravionAppList;)Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;
    .registers 1

    .line 37
    iget-object p0, p0, Lcom/rrs/dravion/ui/DravionAppList;->adapter:Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/widget/TextView;
    .registers 1

    .line 37
    iget-object p0, p0, Lcom/rrs/dravion/ui/DravionAppList;->empty:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/rrs/dravion/ui/DravionAppList;Ljava/lang/Object;I)V
    .registers 3

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionAppList;->applyRate(Ljava/lang/Object;I)V

    return-void
.end method

.method static synthetic access$1200(Lcom/rrs/dravion/ui/DravionAppList;)V
    .registers 1

    .line 37
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppList;->refreshFilter()V

    return-void
.end method

.method static synthetic access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;
    .registers 1

    .line 37
    iget-object p0, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$200(Lcom/rrs/dravion/ui/DravionAppList;Ljava/lang/Object;)V
    .registers 2

    .line 37
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionAppList;->showRateDialog(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$300(Lcom/rrs/dravion/ui/DravionAppList;)V
    .registers 1

    .line 37
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppList;->applyGridNow()V

    return-void
.end method

.method static synthetic access$400(Lcom/rrs/dravion/ui/DravionAppList;Ljava/lang/Object;)V
    .registers 2

    .line 37
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionAppList;->updateItems(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$500(Lcom/rrs/dravion/ui/DravionAppList;)Ljava/util/List;
    .registers 1

    .line 37
    iget-object p0, p0, Lcom/rrs/dravion/ui/DravionAppList;->allItems:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700()Ljava/lang/String;
    .registers 1

    .line 37
    sget-object v0, Lcom/rrs/dravion/ui/DravionAppList;->sQuery:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(Lcom/rrs/dravion/ui/DravionAppList;Ljava/lang/String;)Z
    .registers 2

    .line 37
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionAppList;->isSystem(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$900()I
    .registers 1

    .line 37
    sget v0, Lcom/rrs/dravion/ui/DravionAppList;->sFilter:I

    return v0
.end method

.method public static applyGridColumns(Landroid/app/Activity;)V
    .registers 5

    .line 134
    sget-object v0, Lcom/rrs/dravion/ui/DravionAppList;->INSTANCES:Ljava/util/List;

    monitor-enter v0

    .line 135
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 136
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_2c

    .line 137
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/rrs/dravion/ui/DravionAppList;

    .line 138
    if-eqz p0, :cond_20

    iget-object v2, v1, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    if-eq v2, p0, :cond_20

    goto :goto_d

    .line 139
    :cond_20
    iget-object v2, v1, Lcom/rrs/dravion/ui/DravionAppList;->main:Landroid/os/Handler;

    new-instance v3, Lcom/rrs/dravion/ui/DravionAppList$2;

    invoke-direct {v3, v1}, Lcom/rrs/dravion/ui/DravionAppList$2;-><init>(Lcom/rrs/dravion/ui/DravionAppList;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 145
    goto :goto_d

    .line 146
    :cond_2b
    return-void

    .line 136
    :catchall_2c
    move-exception p0

    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw p0
.end method

.method private applyGridNow()V
    .registers 7

    .line 149
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->gridColumns(Landroid/content/Context;)I

    move-result v0

    # Fix109: list view = 1 column, grid = computed columns
    sget-boolean v3, Lcom/rrs/dravion/ui/DravionAppList;->sListView:Z
    if-eqz v3, :fix109_grid
    const/4 v0, 0x1
    :fix109_grid

    .line 150
    const/4 v1, 0x4

    const/4 v2, 0x5

    if-lt v0, v2, :cond_d

    const/16 v3, 0x10

    goto :goto_14

    :cond_d
    if-ne v0, v1, :cond_12

    const/16 v3, 0x10

    goto :goto_14

    :cond_12
    const/16 v3, 0x10

    .line 151
    :goto_14
    if-lt v0, v2, :cond_18

    const/4 v1, 0x6

    goto :goto_1f

    :cond_18
    if-ne v0, v1, :cond_1d

    const/16 v1, 0x9

    goto :goto_1f

    :cond_1d
    const/16 v1, 0xc

    .line 152
    :goto_1f
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppList;->grid:Landroid/widget/GridView;

    invoke-virtual {v2, v0}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 153
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->grid:Landroid/widget/GridView;

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    invoke-static {v2, v1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setHorizontalSpacing(I)V

    .line 154
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->grid:Landroid/widget/GridView;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    invoke-static {v1, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v1

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    const/16 v4, 0xc

    invoke-static {v2, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v2

    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    .line 155
    invoke-static {v4, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    const/16 v5, 0x18

    invoke-static {v4, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 154
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/GridView;->setPadding(IIII)V

    .line 156
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->grid:Landroid/widget/GridView;
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I
    move-result v5
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->adapter:Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->notifyDataSetChanged()V
    # Fix111: reset adapter so recycled tiles from other mode cannot
    # overlap/ghost during grid<->list transition; restore position.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->grid:Landroid/widget/GridView;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->adapter:Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;
    invoke-virtual {v0, v1}, Landroid/widget/AdapterView;->setAdapter(Landroid/widget/Adapter;)V
    invoke-virtual {v0, v5}, Landroid/widget/AbsListView;->setSelection(I)V

    # Fix110: force relayout so column change shows immediately
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->grid:Landroid/widget/GridView;
    if-eqz v0, :grid_relayout_done
    const/4 v1, 0x2
    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setStretchMode(I)V
    invoke-virtual {v0}, Landroid/widget/GridView;->requestLayout()V
    invoke-virtual {v0}, Landroid/widget/GridView;->invalidate()V
    :grid_relayout_done

    .line 157
    return-void
.end method

.method private applyRate(Ljava/lang/Object;I)V
    .registers 9

    .line 392
    :try_start_0
    const-string v0, "f"

    invoke-static {p1, v0, p2}, Lcom/rrs/dravion/ui/DravionAppList;->setField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 393
    const-string v0, "g"

    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 394
    const-string v1, "e"

    const/4 v2, -0x1

    if-ne p2, v2, :cond_17

    move p2, v0

    :cond_17
    invoke-static {p1, v1, p2}, Lcom/rrs/dravion/ui/DravionAppList;->setField(Ljava/lang/Object;Ljava/lang/String;I)V

    .line 395
    iget-object p2, p0, Lcom/rrs/dravion/ui/DravionAppList;->viewModel:Ljava/lang/Object;

    if-eqz p2, :cond_5f

    .line 396
    nop

    .line 397
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p2

    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_2a
    if-ge v2, v0, :cond_53

    aget-object v3, p2, v2

    .line 398
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "c"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_50

    .line 399
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    aget-object v4, v4, v1

    invoke-virtual {v4, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    .line 400
    nop

    .line 401
    goto :goto_54

    .line 397
    :cond_50
    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    :cond_53
    const/4 v3, 0x0

    .line 404
    :goto_54
    if-eqz v3, :cond_5f

    iget-object p2, p0, Lcom/rrs/dravion/ui/DravionAppList;->viewModel:Ljava/lang/Object;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v3, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    :cond_5f
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList;->main:Landroid/os/Handler;

    new-instance p2, Lcom/rrs/dravion/ui/DravionAppList$6;

    invoke-direct {p2, p0}, Lcom/rrs/dravion/ui/DravionAppList$6;-><init>(Lcom/rrs/dravion/ui/DravionAppList;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_69
    .catchall {:try_start_0 .. :try_end_69} :catchall_6a

    .line 414
    goto :goto_72

    .line 412
    :catchall_6a
    move-exception p1

    .line 413
    const-string p2, "Dravion"

    const-string v0, "applyRate failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 415
    :goto_72
    return-void
.end method

.method private bindViewModel()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 224
    monitor-enter p0

    .line 225
    :try_start_1
    iget-boolean v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->observing:Z

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    .line 226
    :cond_7
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->fragment:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "e0"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->fragment:Ljava/lang/Object;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 227
    if-nez v0, :cond_22

    monitor-exit p0

    return-void

    .line 228
    :cond_22
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->viewModel:Ljava/lang/Object;

    .line 229
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "g"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 230
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_32
    .catchall {:try_start_1 .. :try_end_32} :catchall_f0

    .line 231
    nop

    .line 233
    const/4 v1, 0x0

    :try_start_34
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppList;->fragment:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "v"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionAppList;->fragment:Ljava/lang/Object;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_4a
    .catchall {:try_start_34 .. :try_end_4a} :catchall_4b

    .line 236
    goto :goto_54

    .line 234
    :catchall_4b
    move-exception v3

    .line 235
    :try_start_4c
    const-string v4, "Dravion"

    const-string v5, "Fragment.v() lifecycle owner lookup failed"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v3, v1

    .line 237
    :goto_54
    if-nez v3, :cond_6c

    .line 238
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppList;->fragment:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getViewLifecycleOwner"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionAppList;->fragment:Ljava/lang/Object;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 241
    :cond_6c
    const-string v4, "z0.l"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 242
    const-string v5, "z0.h"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 243
    new-instance v6, Lcom/rrs/dravion/ui/DravionAppList$3;

    invoke-direct {v6, p0}, Lcom/rrs/dravion/ui/DravionAppList$3;-><init>(Lcom/rrs/dravion/ui/DravionAppList;)V

    .line 256
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    const/4 v8, 0x1

    new-array v9, v8, [Ljava/lang/Class;

    aput-object v4, v9, v2

    invoke-static {v7, v9, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v6

    .line 258
    nop

    .line 259
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v7

    array-length v9, v7

    move v10, v2

    :goto_95
    const/4 v11, 0x2

    if-ge v10, v9, :cond_cf

    aget-object v12, v7, v10

    .line 260
    invoke-virtual {v12}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v13

    .line 261
    const-string v14, "observe"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_ae

    const-string v14, "e"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_cc

    :cond_ae
    invoke-virtual {v12}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v13

    array-length v13, v13

    if-ne v13, v11, :cond_cc

    .line 262
    invoke-virtual {v12}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v13

    .line 263
    aget-object v14, v13, v2

    invoke-virtual {v14, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_cc

    aget-object v13, v13, v8

    invoke-virtual {v13, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_cc

    .line 264
    nop

    .line 265
    move-object v1, v12

    goto :goto_cf

    .line 259
    :cond_cc
    add-int/lit8 v10, v10, 0x1

    goto :goto_95

    .line 269
    :cond_cf
    :goto_cf
    if-nez v1, :cond_e1

    .line 270
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v7, "e"

    new-array v9, v11, [Ljava/lang/Class;

    aput-object v5, v9, v2

    aput-object v4, v9, v8

    invoke-virtual {v1, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 272
    :cond_e1
    filled-new-array {v3, v6}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->liveData:Ljava/lang/Object;

    .line 274
    iput-object v6, p0, Lcom/rrs/dravion/ui/DravionAppList;->observer:Ljava/lang/Object;

    .line 275
    iput-boolean v8, p0, Lcom/rrs/dravion/ui/DravionAppList;->observing:Z

    .line 277
    monitor-exit p0

    .line 278
    return-void

    .line 277
    :catchall_f0
    move-exception v0

    monitor-exit p0
    :try_end_f2
    .catchall {:try_start_4c .. :try_end_f2} :catchall_f0

    throw v0
.end method

.method private detach()V
    .registers 11

    .line 172
    monitor-enter p0

    .line 173
    :try_start_1
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->observer:Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_6e

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->liveData:Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_76

    if-eqz v0, :cond_6e

    .line 175
    :try_start_b
    const-string v0, "z0.l"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 176
    nop

    .line 177
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppList;->liveData:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_1e
    const/4 v6, 0x1

    if-ge v5, v4, :cond_4f

    aget-object v7, v3, v5

    .line 178
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v8, v8

    if-ne v8, v6, :cond_4c

    .line 179
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    .line 180
    const-string v9, "removeObserver"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3e

    const-string v9, "h"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4c

    .line 181
    :cond_3e
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    aget-object v8, v8, v2

    invoke-virtual {v8, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v8

    if-eqz v8, :cond_4c

    .line 182
    nop

    .line 183
    goto :goto_50

    .line 177
    :cond_4c
    add-int/lit8 v5, v5, 0x1

    goto :goto_1e

    :cond_4f
    move-object v7, v1

    .line 187
    :goto_50
    if-eqz v7, :cond_5e

    .line 188
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->liveData:Ljava/lang/Object;

    new-array v3, v6, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionAppList;->observer:Ljava/lang/Object;

    aput-object v4, v3, v2

    invoke-virtual {v7, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_65

    .line 190
    :cond_5e
    const-string v0, "Dravion"

    const-string v3, "LiveData.removeObserver method not found"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_65
    .catchall {:try_start_b .. :try_end_65} :catchall_66

    .line 194
    :goto_65
    goto :goto_6e

    .line 192
    :catchall_66
    move-exception v0

    .line 193
    :try_start_67
    const-string v3, "Dravion"

    const-string v4, "Could not remove LiveData observer"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 196
    :cond_6e
    :goto_6e
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->observer:Ljava/lang/Object;

    .line 197
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->liveData:Ljava/lang/Object;

    .line 198
    iput-boolean v2, p0, Lcom/rrs/dravion/ui/DravionAppList;->observing:Z

    .line 199
    monitor-exit p0

    .line 200
    return-void

    .line 199
    :catchall_76
    move-exception v0

    monitor-exit p0
    :try_end_78
    .catchall {:try_start_67 .. :try_end_78} :catchall_76

    throw v0
.end method

.method public static detachAll(Landroid/app/Activity;)V
    .registers 6

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 161
    sget-object v1, Lcom/rrs/dravion/ui/DravionAppList;->INSTANCES:Ljava/util/List;

    monitor-enter v1

    .line 162
    :try_start_8
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_e
    if-ltz v2, :cond_28

    .line 163
    sget-object v3, Lcom/rrs/dravion/ui/DravionAppList;->INSTANCES:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/rrs/dravion/ui/DravionAppList;

    iget-object v4, v4, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    if-ne v4, p0, :cond_25

    .line 164
    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/rrs/dravion/ui/DravionAppList;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    :cond_25
    add-int/lit8 v2, v2, -0x1

    goto :goto_e

    .line 167
    :cond_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_8 .. :try_end_29} :catchall_3e

    .line 168
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/rrs/dravion/ui/DravionAppList;

    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionAppList;->detach()V

    goto :goto_2d

    .line 169
    :cond_3d
    return-void

    .line 167
    :catchall_3e
    move-exception p0

    :try_start_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 327
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 328
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 329
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static getFilter()I
    .registers 1

    .line 213
    sget v0, Lcom/rrs/dravion/ui/DravionAppList;->sFilter:I

    return v0
.end method

.method public static install(Ljava/lang/Object;Landroid/view/View;)V
    .registers 14

    .line 66
    nop

    .line 68
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "j"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 69
    instance-of v3, v2, Landroid/app/Activity;

    if-eqz v3, :cond_1c

    check-cast v2, Landroid/app/Activity;
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1e

    goto :goto_1d

    :cond_1c
    move-object v2, v1

    .line 72
    :goto_1d
    goto :goto_27

    .line 70
    :catchall_1e
    move-exception v2

    .line 71
    :try_start_1f
    const-string v3, "Dravion"

    const-string v4, "Fragment.j() activity lookup failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_26
    .catchall {:try_start_1f .. :try_end_26} :catchall_101

    move-object v2, v1

    .line 73
    :goto_27
    if-nez v2, :cond_47

    .line 75
    :try_start_29
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getActivity"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;
    :try_end_3d
    .catchall {:try_start_29 .. :try_end_3d} :catchall_3f

    .line 78
    move-object v2, v3

    goto :goto_47

    .line 76
    :catchall_3f
    move-exception v3

    .line 77
    :try_start_40
    const-string v4, "Dravion"

    const-string v5, "Fragment.getActivity() lookup failed"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 80
    :cond_47
    :goto_47
    if-nez v2, :cond_4a

    return-void

    .line 81
    :cond_4a
    if-eqz p1, :goto_109
    const-string v3, "dr_apps_host"
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :goto_109

    .line 82
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 83
    instance-of v4, v3, Landroid/widget/FrameLayout;

    if-nez v4, :cond_59

    return-void

    .line 84
    :cond_59
    check-cast v3, Landroid/widget/FrameLayout;

    const-string v4, "dr_apps_loading"
    invoke-static {v2, v4}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v4
    const/4 v10, 0x0
    if-eqz v4, :loading_view_done
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v10
    instance-of v4, v10, Landroid/widget/ProgressBar;
    if-eqz v4, :loading_view_missing
    check-cast v10, Landroid/widget/ProgressBar;
    goto :loading_view_done
    :loading_view_missing
    const/4 v10, 0x0
    :loading_view_done

    .line 85
    const-string v4, "dr_apps_empty"

    invoke-static {v2, v4}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 86
    if-nez v4, :cond_65

    move-object p1, v1

    goto :goto_6b

    :cond_65
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 89
    :goto_6b
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 90
    new-instance v4, Landroid/widget/GridView;

    invoke-direct {v4, v2}, Landroid/widget/GridView;-><init>(Landroid/content/Context;)V

    .line 91
    const/16 v5, 0xc    # Fix68: 12dp spacing, light shadows do not overlap

    invoke-static {v2, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/GridView;->setHorizontalSpacing(I)V

    .line 92
    invoke-static {v2, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    .line 93
    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/GridView;->setStretchMode(I)V

    .line 94
    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/widget/GridView;->setGravity(I)V

    .line 95
    invoke-virtual {v4, v0}, Landroid/widget/GridView;->setClipToPadding(Z)V

    # Fix67: grid viewport is clipped between chips and dock.
    # clipChildren=true stops tiles/shadows drawing over the search
    # header or under the dock (shadow band); clipToPadding=false
    # keeps shadow room inside the grid padding, fading edge softens
    # the top/bottom cut.
    const/4 v7, 0x1
    invoke-virtual {v4, v7}, Landroid/widget/GridView;->setClipChildren(Z)V

    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Landroid/widget/GridView;->setVerticalFadingEdgeEnabled(Z)V

    const/16 v7, 0x10    # Fix68: short clean 16dp fade (was 32 muddy)

    invoke-static {v2, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/GridView;->setFadingEdgeLength(I)V

    .line 96
    const/16 v7, 0x10

    invoke-static {v2, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v8

    const/16 v5, 0xc

    invoke-static {v2, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 97
    invoke-static {v2, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v9, 0x18

    invoke-static {v2, v9}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v9

    .line 96
    invoke-virtual {v4, v8, v5, v7, v9}, Landroid/widget/GridView;->setPadding(IIII)V

    .line 98
    invoke-virtual {v4, v0}, Landroid/widget/GridView;->setVerticalScrollBarEnabled(Z)V

    .line 99
    const v0, 0x106000d

    invoke-virtual {v4, v0}, Landroid/widget/GridView;->setSelector(I)V
    const/4 v0, 0x0
    invoke-virtual {v4, v0}, Landroid/widget/GridView;->setDrawSelectorOnTop(Z)V

    .line 100
    invoke-virtual {v4, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 102
    new-instance v0, Lcom/rrs/dravion/ui/DravionAppList;
    invoke-direct {v0, v2, p0, v4, p1}, Lcom/rrs/dravion/ui/DravionAppList;-><init>(Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/GridView;Landroid/widget/TextView;)V

    iput-object v10, v0, Lcom/rrs/dravion/ui/DravionAppList;->loading:Landroid/widget/ProgressBar;
    if-eqz v10, :loading_visibility_done
    # Fix68: always show spinner until this instance's load completes
    # (hidden at load-complete). sHasLoaded gate hid it after the
    # first-ever load, so Appearance recreate showed a blank list.
    const/4 v11, 0x0
    invoke-virtual {v10, v11}, Landroid/view/View;->setVisibility(I)V
    :loading_visibility_done

    .line 103
    iget-object p0, v0, Lcom/rrs/dravion/ui/DravionAppList;->adapter:Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;

    invoke-virtual {v4, p0}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 104
    new-instance p0, Lcom/rrs/dravion/ui/DravionAppList$1;

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppList$1;-><init>(Lcom/rrs/dravion/ui/DravionAppList;)V

    invoke-virtual {v4, p0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 111
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p1, -0x1

    invoke-direct {p0, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    sget-object p0, Lcom/rrs/dravion/ui/DravionAppList;->INSTANCES:Ljava/util/List;

    monitor-enter p0
    :try_end_cf
    .catchall {:try_start_40 .. :try_end_cf} :catchall_101

    .line 115
    :try_start_cf
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v6

    :goto_d4
    if-ltz p1, :cond_ee

    .line 116
    sget-object v1, Lcom/rrs/dravion/ui/DravionAppList;->INSTANCES:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/rrs/dravion/ui/DravionAppList;

    iget-object v3, v3, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    if-ne v3, v2, :cond_eb

    .line 117
    invoke-interface {v1, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/rrs/dravion/ui/DravionAppList;

    .line 118
    invoke-direct {v1}, Lcom/rrs/dravion/ui/DravionAppList;->detach()V

    .line 115
    :cond_eb
    add-int/lit8 p1, p1, -0x1

    goto :goto_d4

    .line 121
    :cond_ee
    sget-object p1, Lcom/rrs/dravion/ui/DravionAppList;->INSTANCES:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    monitor-exit p0
    :try_end_f4
    .catchall {:try_start_cf .. :try_end_f4} :catchall_fe

    .line 123
    :try_start_f4
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionAppList;->bindViewModel()V

    .line 124
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionAppList;->applyGridNow()V

    .line 125
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionAppList;->refreshFilter()V
    :try_end_fd
    .catchall {:try_start_f4 .. :try_end_fd} :catchall_101

    .line 128
    goto :goto_109

    .line 122
    :catchall_fe
    move-exception p1

    :try_start_ff
    monitor-exit p0
    :try_end_100
    .catchall {:try_start_ff .. :try_end_100} :catchall_fe

    :try_start_100
    throw p1
    :try_end_101
    .catchall {:try_start_100 .. :try_end_101} :catchall_101

    .line 126
    :catchall_101
    move-exception p0

    .line 127
    const-string p1, "Dravion"

    const-string v0, "DravionAppList.install failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    :goto_109
    return-void
.end method

.method private isSystem(Ljava/lang/String;)Z
    .registers 6

    .line 313
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->systemCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 314
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    .line 315
    :cond_f
    nop

    .line 317
    const/4 v0, 0x0

    :try_start_11
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 318
    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_1d
    .catchall {:try_start_11 .. :try_end_1d} :catchall_23

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_22

    move v0, v2

    .line 321
    :cond_22
    goto :goto_3c

    .line 319
    :catchall_23
    move-exception v1

    .line 320
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Package info lookup failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Dravion"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 322
    :goto_3c
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->systemCache:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    return v0
.end method

.method private static notifyInstances()V
    .registers 3

    .line 217
    sget-object v0, Lcom/rrs/dravion/ui/DravionAppList;->INSTANCES:Ljava/util/List;

    monitor-enter v0

    .line 218
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 219
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/rrs/dravion/ui/DravionAppList;

    invoke-direct {v2}, Lcom/rrs/dravion/ui/DravionAppList;->refreshFilter()V

    goto :goto_c

    .line 220
    :cond_1c
    monitor-exit v0

    .line 221
    return-void

    .line 220
    :catchall_1e
    move-exception v1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1e

    throw v1
.end method

.method private refreshFilter()V
    .registers 4
    # Fix113: was 3 registers, so p0 aliased v2 and getMainLooper overwrote this -> VerifyError
    # Fix112: run synchronously on main thread so filter choice is
    # visible immediately, never lost behind sheet teardown posts.
    new-instance v1, Lcom/rrs/dravion/ui/DravionAppList$4;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionAppList$4;-><init>(Lcom/rrs/dravion/ui/DravionAppList;)V
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    if-ne v0, v2, :post_it
    invoke-virtual {v1}, Lcom/rrs/dravion/ui/DravionAppList$4;->run()V
    return-void
    :post_it
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->main:Landroid/os/Handler;
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 333
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 334
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 335
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 336
    return-void
.end method


.method public static getExtraFilter()I
    .registers 1
    sget v0, Lcom/rrs/dravion/ui/DravionAppList;->sExtraFilter:I
    return v0
.end method

.method public static setExtraFilter(I)V
    .registers 2
    if-gez p0, :lo_ok
    const/4 p0, 0x0
    :lo_ok
    const/4 v0, 0x7
    if-le p0, v0, :hi_ok
    const/4 p0, 0x0
    :hi_ok
    sput p0, Lcom/rrs/dravion/ui/DravionAppList;->sExtraFilter:I
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->notifyInstances()V
    return-void
.end method

.method public static getListView()Z
    .registers 1
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionAppList;->sListView:Z
    return v0
.end method

.method public static setListView(Z)V
    .registers 2
    sput-boolean p0, Lcom/rrs/dravion/ui/DravionAppList;->sListView:Z
    const/4 v0, 0x0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAppList;->applyGridColumns(Landroid/app/Activity;)V
    return-void
.end method

# Fix109: f=configured rate (-1=Auto), e=effective rate shown on tile
.method public static matchesExtra(Ljava/lang/Object;)Z
    .registers 6
    sget v0, Lcom/rrs/dravion/ui/DravionAppList;->sExtraFilter:I
    if-eqz v0, :yes
    const/4 v1, 0x6
    if-ge v0, v1, :yes
    :try_start
    const/4 v1, 0x2
    if-gt v0, v1, :hz
    const-string v2, "f"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Number;
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I
    move-result v2
    const/4 v3, -0x1
    const/4 v1, 0x1
    if-ne v0, v1, :auto
    if-ne v2, v3, :yes
    goto :no
    :auto
    if-eq v2, v3, :yes
    goto :no
    :hz
    const-string v2, "e"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Number;
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I
    move-result v2
    const/4 v1, 0x3
    if-ne v0, v1, :hz90
    const/16 v1, 0x3c
    goto :hz_cmp
    :hz90
    const/4 v1, 0x4
    if-ne v0, v1, :hz120
    const/16 v1, 0x5a
    goto :hz_cmp
    :hz120
    const/16 v1, 0x78
    :hz_cmp
    if-eq v2, v1, :yes
    goto :no
    :try_end
    .catchall {:try_start .. :try_end} :catch
    :yes
    const/4 v0, 0x1
    return v0
    :catch
    move-exception v0
    const/4 v0, 0x1
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method

.method public static sortExtra(Ljava/util/List;)V
    .registers 4
    if-eqz p0, :done
    sget v0, Lcom/rrs/dravion/ui/DravionAppList;->sExtraFilter:I
    const/4 v1, 0x6
    if-lt v0, v1, :done
    :try_start
    new-instance v1, Lcom/rrs/dravion/ui/DravionAppList$7;
    const/4 v2, 0x7
    if-ne v0, v2, :az
    const/4 v2, 0x1
    goto :mk
    :az
    const/4 v2, 0x0
    :mk
    invoke-direct {v1, v2}, Lcom/rrs/dravion/ui/DravionAppList$7;-><init>(Z)V
    invoke-static {p0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static setFilter(I)V
    .registers 1

    .line 208
    sput p0, Lcom/rrs/dravion/ui/DravionAppList;->sFilter:I

    .line 209
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->notifyInstances()V

    .line 210
    return-void
.end method

.method public static setQuery(Ljava/lang/String;)V
    .registers 1

    .line 203
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_d

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    :goto_d
    sput-object p0, Lcom/rrs/dravion/ui/DravionAppList;->sQuery:Ljava/lang/String;

    .line 204
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->notifyInstances()V

    .line 205
    return-void
.end method

.method private showRateDialog(Ljava/lang/Object;)V
    .registers 16

    # Fix29: dedicated labels (v11) and listener (v12) registers,
    # never reused for ints/other types. Reusing v3 (int size, then
    # String[]) and v6 (int loop var, then listener) made the catch
    # handler merge int+reference = Conflict -> VerifyError at launch.
    const-string v0, ""
    const/4 v11, 0x0
    new-array v11, v11, [Ljava/lang/String;
    const/4 v12, 0x0

    .line 340
    :try_start_0
    const-string v0, "a"

    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 341
    const-string v1, "f"

    invoke-static {p1, v1}, Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 342
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppList;->supportedRates()Ljava/util/List;

    move-result-object v2

    .line 343
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    new-array v11, v3, [Ljava/lang/String;

    .line 344
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    const-string v5, "dr_auto_category"

    const-string v6, "Auto (use category value)"

    invoke-static {v4, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v11, v5

    .line 345
    nop

    .line 346
    move v4, v5

    :goto_31
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_5c

    .line 347
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 348
    add-int/lit8 v5, v5, 0x1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " Hz"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v5

    .line 349
    if-ne v6, v1, :cond_5b

    move v4, v5

    .line 346
    :cond_5b
    goto :goto_31

    .line 351
    :cond_5c
    # Fix28: BottomSheetDialog picker with own content view. The old
    # AlertDialog single-choice sheet throws after its window is
    # added on this device, leaving dead taps; bypass it entirely.
    iget-object v5, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    # Fix30: construct the listener in scratch v13 (never read in the
    # catch handler) and move it into v12 only after <init> completes.
    # Constructing directly in v12 made the handler merge include the
    # uninitialized $5 type (zero + uninitialized + initialized =
    # Conflict) -> VerifyError at launch in v0.6.1.
    new-instance v13, Lcom/rrs/dravion/ui/DravionAppList$5;
    invoke-direct {v13, p0, v2, p1}, Lcom/rrs/dravion/ui/DravionAppList$5;-><init>(Lcom/rrs/dravion/ui/DravionAppList;Ljava/util/List;Ljava/lang/Object;)V
    move-object v12, v13
    invoke-static {v5}, Lcom/rrs/dravion/ui/DravionDiag;->probe(Landroid/content/Context;)V
    invoke-static {v5, v0, v11, v4, v12}, Lcom/rrs/dravion/ui/DravionRatePicker;->show(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)V
    :try_end_7f
    .catchall {:try_start_0 .. :try_end_7f} :catchall_80
    goto :goto_95

    :catchall_80
    move-exception v7
    const-string v8, "Dravion"
    const-string v9, "showRateDialog failed"
    invoke-static {v8, v9, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    iget-object v5, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;
    const-string v8, "rate picker sheet"
    invoke-static {v5, v8, v7}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    # Plain fallback: framework list dialog, no sheet styling, no
    # retint. Reuses the same labels/listener so the rate still sets.
    :try_fb_start
    new-instance v7, Landroid/app/AlertDialog$Builder;
    invoke-direct {v7, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    invoke-virtual {v7, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v7, v11, v12}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v8, "dr_cancel"
    const-string v9, "Cancel"
    invoke-static {v5, v8, v9}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const/4 v9, 0x0
    invoke-virtual {v7, v8, v9}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v7}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    move-result-object v7
    invoke-static {v7}, Lcom/rrs/dravion/ui/DravionUi;->applySheetDim(Landroid/app/Dialog;)V
    :try_fb_end
    .catchall {:try_fb_start .. :try_fb_end} :fb_catch
    goto :goto_95

    :fb_catch
    move-exception v7
    const-string v8, "Dravion"
    const-string v9, "showRateDialog fallback failed"
    invoke-static {v8, v9, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    const-string v8, "rate picker fallback"
    invoke-static {v5, v8, v7}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    const-string v9, "dr_rate_picker_fail"
    const-string v10, "Could not open refresh-rate picker."
    invoke-static {v5, v9, v10}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    const-string v9, " ("
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v9
    invoke-virtual {v9}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    const-string v9, ")"
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    invoke-static {v5, v8}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_95
    return-void
.end method

.method private supportedRates()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 370
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 372
    :try_start_5
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v1

    .line 373
    if-eqz v1, :cond_2b

    .line 374
    invoke-virtual {v1}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_2b

    aget-object v4, v1, v3

    .line 375
    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 376
    if-lez v4, :cond_28

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_2c

    .line 374
    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 381
    :cond_2b
    goto :goto_34

    .line 379
    :catchall_2c
    move-exception v1

    .line 380
    const-string v2, "Dravion"

    const-string v3, "Supported display modes failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 382
    :goto_34
    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_55

    .line 383
    const/16 v1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 384
    const/16 v1, 0x5a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 385
    const/16 v1, 0x78

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 387
    :cond_55
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method

.method private updateItems(Ljava/lang/Object;)V
    .registers 5

    .line 282
    instance-of v0, p1, Ljava/util/List;

    if-nez v0, :cond_5

    return-void

    .line 283
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    check-cast p1, Ljava/util/List;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList;->allItems:Ljava/util/List;
    sput-object v0, Lcom/rrs/dravion/ui/DravionAppList;->sCachedItems:Ljava/util/List;
    const/4 v1, 0x1
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionAppList;->sHasLoaded:Z
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList;->loading:Landroid/widget/ProgressBar;
    if-eqz v1, :loading_hidden
    const/16 v2, 0x8
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V
    :loading_hidden

    .line 284
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppList;->refreshFilter()V

    .line 285
    return-void
.end method
