.class Lcom/rrs/dravion/ui/DravionAppList$4;
.super Ljava/lang/Object;
.source "DravionAppList.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionAppList;->refreshFilter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rrs/dravion/ui/DravionAppList;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/ui/DravionAppList;)V
    .registers 2

    .line 288
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$4;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 291
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    # Fix173: final adapter guard, one row per package
    new-instance v6, Ljava/util/HashSet;
    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 292
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$4;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->allItems:Ljava/util/List;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$500(Lcom/rrs/dravion/ui/DravionAppList;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 294
    :try_start_19
    const-string v3, "a"

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 295
    const-string v4, "b"

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v2, v4}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v7, v4

    .line 296
    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->sQuery:Ljava/lang/String;
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->access$700()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_54

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->sQuery:Ljava/lang/String;
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->access$700()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_54

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->sQuery:Ljava/lang/String;
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->access$700()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_54

    goto :goto_f

    .line 297
    :cond_54
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppList$4;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->isSystem(Ljava/lang/String;)Z
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionAppList;->access$800(Lcom/rrs/dravion/ui/DravionAppList;Ljava/lang/String;)Z

    move-result v3

    .line 298
    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->sFilter:I
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->access$900()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_64

    if-nez v3, :cond_64

    goto :goto_f

    .line 299
    :cond_64
    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->sFilter:I
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->access$900()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_6e

    if-eqz v3, :cond_6e

    goto :goto_f

    .line 300
    :cond_6e
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAppList;->matchesExtra(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :fix109_add
    goto :goto_f
    :fix109_add
    invoke-virtual {v6, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :goto_f
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_71
    .catchall {:try_start_19 .. :try_end_71} :catchall_72

    .line 303
    goto :goto_7a

    .line 301
    :catchall_72
    move-exception v2

    .line 302
    const-string v3, "Dravion"

    const-string v4, "App row filter failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 304
    :goto_7a
    goto :goto_f

    .line 305
    :cond_7b
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAppList;->sortExtra(Ljava/util/List;)V
    # Fix163: diagnostics result-count proof (deduped inside).
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$4;->this$0:Lcom/rrs/dravion/ui/DravionAppList;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$1300(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/app/Activity;
    move-result-object v1
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v2
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionAppList;->logFilterResult(Landroid/content/Context;I)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$4;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->adapter:Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$100(Lcom/rrs/dravion/ui/DravionAppList;)Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->setItems(Ljava/util/List;)V

    .line 306
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$4;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->adapter:Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$100(Lcom/rrs/dravion/ui/DravionAppList;)Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->notifyDataSetChanged()V

    .line 307
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$4;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->empty:Landroid/widget/TextView;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$1000(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_a8

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$4;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->empty:Landroid/widget/TextView;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$1000(Lcom/rrs/dravion/ui/DravionAppList;)Landroid/widget/TextView;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    # Fix65 bug hunt: no "No apps match" while first load is running
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->hasLoaded()Z

    move-result v2

    and-int/2addr v0, v2

    if-eqz v0, :cond_a3

    const/4 v0, 0x0

    goto :goto_a5

    :cond_a3
    const/16 v0, 0x8

    :goto_a5
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 308
    :cond_a8
    return-void
.end method
