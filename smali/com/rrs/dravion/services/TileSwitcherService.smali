.class public final Lcom/rrs/dravion/services/TileSwitcherService;
.super Landroid/service/quicksettings/TileService;
.source ""


# instance fields
.field public d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public e:Lh3/c;

.field public final f:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 7

    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V

    const/16 v0, 0xa

    new-array v1, v0, [Lq3/b;

    const/16 v2, 0x1e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f08007d

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1
    new-instance v4, Lq3/b;

    invoke-direct {v4, v2, v3}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x0

    aput-object v4, v1, v2

    const/16 v3, 0x30

    .line 2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const v4, 0x7f08007e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 3
    new-instance v5, Lq3/b;

    invoke-direct {v5, v3, v4}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x1

    aput-object v5, v1, v3

    const/4 v3, 0x2

    const/16 v4, 0x32

    .line 4
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0x7f08007f

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 5
    new-instance v6, Lq3/b;

    invoke-direct {v6, v4, v5}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v1, v3

    const/4 v3, 0x3

    const/16 v4, 0x3c

    .line 6
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0x7f080080

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 7
    new-instance v6, Lq3/b;

    invoke-direct {v6, v4, v5}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v1, v3

    const/4 v3, 0x4

    const/16 v4, 0x4b

    .line 8
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0x7f080081

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 9
    new-instance v6, Lq3/b;

    invoke-direct {v6, v4, v5}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v1, v3

    const/4 v3, 0x5

    const/16 v4, 0x5a

    .line 10
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0x7f080082

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 11
    new-instance v6, Lq3/b;

    invoke-direct {v6, v4, v5}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v1, v3

    const/4 v3, 0x6

    const/16 v4, 0x60

    .line 12
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0x7f080083

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 13
    new-instance v6, Lq3/b;

    invoke-direct {v6, v4, v5}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v1, v3

    const/4 v3, 0x7

    const/16 v4, 0x78

    .line 14
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0x7f08007b

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 15
    new-instance v6, Lq3/b;

    invoke-direct {v6, v4, v5}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v1, v3

    const/16 v3, 0x8

    const/16 v4, 0x90

    .line 16
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0x7f08007c

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 17
    new-instance v6, Lq3/b;

    invoke-direct {v6, v4, v5}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v1, v3

    const/16 v3, 0x9

    .line 18
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0x7f080067

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 19
    new-instance v6, Lq3/b;

    invoke-direct {v6, v4, v5}, Lq3/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v1, v3

    const-string v3, "pairs"

    .line 20
    invoke-static {v1, v3}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/util/HashMap;

    invoke-static {v0}, Le2/f;->k(I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/HashMap;-><init>(I)V

    const-string v5, "<this>"

    .line 21
    invoke-static {v4, v5}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v3}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    .line 22
    iget-object v5, v3, Lq3/b;->d:Ljava/lang/Object;

    .line 23
    iget-object v3, v3, Lq3/b;->e:Ljava/lang/Object;

    .line 24
    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 25
    :cond_0
    iput-object v4, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 3

    invoke-static {p0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const v1, 0x7f1000db

    invoke-virtual {p0, v1}, Landroid/service/quicksettings/TileService;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    iget-object p0, p0, Lcom/rrs/dravion/services/TileSwitcherService;->d:Ljava/util/List;

    if-eqz p0, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_1
    const-string p0, "refreshRateList"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final b(I)V
    .locals 3

    invoke-virtual {p0}, Landroid/service/quicksettings/TileService;->getQsTile()Landroid/service/quicksettings/Tile;

    move-result-object v0

    if-eqz v0, :tile_null_return

    # Fix122: Service OFF - tile shows Off, click turns it back ON
    # (rate cycling resumes once service is on).
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :service_on_tile
    const-string v1, "MiraHz Off"
    invoke-virtual {v0, v1}, Landroid/service/quicksettings/Tile;->setLabel(Ljava/lang/CharSequence;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/service/quicksettings/Tile;->setState(I)V
    invoke-virtual {v0}, Landroid/service/quicksettings/Tile;->updateTile()V
    return-void
    :service_on_tile
    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->e:Lh3/c;

    if-eqz v1, :cond_a

    invoke-virtual {v1, p1, p0}, Lh3/c;->c(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/service/quicksettings/Tile;->setLabel(Ljava/lang/CharSequence;)V

    const v1, 0x7f10003e

    invoke-virtual {p0, v1}, Landroid/service/quicksettings/TileService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/service/quicksettings/Tile;->setContentDescription(Ljava/lang/CharSequence;)V

    if-nez p1, :cond_0

    .line 1
    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x27

    if-gt p1, v1, :cond_1

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/16 v2, 0x1e

    goto :goto_0

    :cond_1
    const/16 v1, 0x31

    if-gt p1, v1, :cond_2

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/16 v2, 0x30

    goto :goto_0

    :cond_2
    const/16 v1, 0x39

    if-gt p1, v1, :cond_3

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/16 v2, 0x32

    goto :goto_0

    :cond_3
    const/16 v1, 0x46

    if-ge p1, v1, :cond_4

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/16 v2, 0x3c

    goto :goto_0

    :cond_4
    const/16 v1, 0x50

    if-ge p1, v1, :cond_5

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/16 v2, 0x4b

    goto :goto_0

    :cond_5
    const/16 v1, 0x5f

    if-ge p1, v1, :cond_6

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/16 v2, 0x5a

    goto :goto_0

    :cond_6
    const/16 v1, 0x63

    if-gt p1, v1, :cond_7

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/16 v2, 0x60

    goto :goto_0

    :cond_7
    const/16 v1, 0x82

    if-ge p1, v1, :cond_8

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/16 v2, 0x78

    goto :goto_0

    :cond_8
    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->f:Ljava/util/HashMap;

    const/16 v2, 0x90

    :goto_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lx/d;->b(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {p0, v1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object p0

    const-string v1, "createWithResource(\n    \u2026!\n            }\n        )"

    invoke-static {p0, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0, p0}, Landroid/service/quicksettings/Tile;->setIcon(Landroid/graphics/drawable/Icon;)V

    if-nez p1, :cond_9

    const/4 p0, 0x1

    goto :goto_1

    :cond_9
    const/4 p0, 0x2

    :goto_1
    invoke-virtual {v0, p0}, Landroid/service/quicksettings/Tile;->setState(I)V

    invoke-virtual {v0}, Landroid/service/quicksettings/Tile;->updateTile()V

    return-void

    :tile_null_return
    return-void

    :cond_a
    const-string p0, "displayHelper"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onClick()V
    .locals 4

    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onClick()V

    # Fix65 bug hunt: do not change rate from lockscreen QS panel.
    invoke-virtual {p0}, Landroid/service/quicksettings/TileService;->isLocked()Z
    move-result v0
    if-eqz v0, :tile_unlocked
    return-void
    :tile_unlocked
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :tile_cycle
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSmart;->setService(Landroid/content/Context;Z)V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/TileSwitcherService;->a()I
    move-result v0
    if-gez v0, :tile_refresh
    const/4 v0, 0x0
    :tile_refresh
    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->d:Ljava/util/List;
    if-eqz v1, :tile_done
    invoke-interface {v1}, Ljava/util/List;->size()I
    move-result v1
    if-lt v0, v1, :tile_have_rate
    const/4 v0, 0x0
    :tile_have_rate
    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->d:Ljava/util/List;
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Number;
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I
    move-result v0
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/services/TileSwitcherService;->b(I)V
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionPillToast;->showRate(Landroid/content/Context;I)V
    :tile_done
    return-void
    :tile_cycle
    invoke-virtual {p0}, Lcom/rrs/dravion/services/TileSwitcherService;->a()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->d:Ljava/util/List;

    const/4 v2, 0x0

    const-string v3, "refreshRateList"

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->d:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/services/TileSwitcherService;->b(I)V
    # Fix219: QS tile rate pill info
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionPillToast;->showRate(Landroid/content/Context;I)V

    invoke-static {p0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f1000db

    invoke-virtual {p0, v2}, Landroid/service/quicksettings/TileService;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_1
    invoke-static {v3}, Lx/d;->g(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v3}, Lx/d;->g(Ljava/lang/String;)V

    throw v2
.end method

.method public onCreate()V
    .locals 2

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const-string v0, "context"

    .line 1
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object v0, Lh3/c;->b:Lh3/c;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    new-instance v0, Lh3/c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lh3/c;-><init>(Landroid/content/Context;Le2/f;)V

    .line 4
    sput-object v0, Lh3/c;->b:Lh3/c;

    .line 5
    :goto_0
    invoke-static {v0}, Lx/d;->b(Ljava/lang/Object;)V

    .line 6
    iput-object v0, p0, Lcom/rrs/dravion/services/TileSwitcherService;->e:Lh3/c;

    invoke-virtual {v0}, Lh3/c;->b()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/rrs/dravion/services/TileSwitcherService;->d:Ljava/util/List;

    return-void
.end method

.method public onStartListening()V
    .locals 4

    invoke-virtual {p0}, Lcom/rrs/dravion/services/TileSwitcherService;->a()I

    move-result v0

    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->d:Ljava/util/List;

    const/4 v2, 0x0

    const-string v3, "refreshRateList"

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_2

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/rrs/dravion/services/TileSwitcherService;->d:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_1

    :cond_1
    invoke-static {v3}, Lx/d;->g(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_0
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/services/TileSwitcherService;->b(I)V

    return-void

    :cond_3
    invoke-static {v3}, Lx/d;->g(Ljava/lang/String;)V

    throw v2
.end method

.method public onTileRemoved()V
    .locals 2

    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onTileRemoved()V

    invoke-static {p0}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const v1, 0x7f1000db

    invoke-virtual {p0, v1}, Landroid/service/quicksettings/TileService;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
