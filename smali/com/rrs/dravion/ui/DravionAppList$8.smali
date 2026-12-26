.class Lcom/rrs/dravion/ui/DravionAppList$8;
.super Ljava/lang/Object;
.source "DravionAppList.java"
.implements Landroid/widget/AdapterView$OnItemLongClickListener;
# Fix160: grid long-press shows full app name + package name.
# List mode returns false (tap behaviour unchanged everywhere).
.field final synthetic val$controller:Lcom/rrs/dravion/ui/DravionAppList;
.method constructor <init>(Lcom/rrs/dravion/ui/DravionAppList;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$8;->val$controller:Lcom/rrs/dravion/ui/DravionAppList;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .registers 13
    const/4 v0, 0x0
    :try_start
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getListView()Z
    move-result v1
    if-nez v1, :not_handled
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$8;->val$controller:Lcom/rrs/dravion/ui/DravionAppList;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAppList;->access$100(Lcom/rrs/dravion/ui/DravionAppList;)Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;
    move-result-object v1
    invoke-virtual {v1, p3}, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->getItem(I)Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :not_handled
    const-string v2, "a"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "b"
    invoke-static {v1, v3}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v2, "\n"
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v5
    const/4 v6, 0x1
    invoke-static {v5, v4, v6}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    const/4 v0, 0x1
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :catch
    move-exception v1
    :not_handled
    const/4 v0, 0x0
    return v0
.end method
