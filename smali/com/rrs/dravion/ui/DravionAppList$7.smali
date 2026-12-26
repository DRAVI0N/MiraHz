.class Lcom/rrs/dravion/ui/DravionAppList$7;
.super Ljava/lang/Object;
.source "DravionAppList.java"
.implements Ljava/util/Comparator;
# Fix160: mode 0 A to Z, 1 Z to A, 2 configured first then A to Z.
.field private final mode:I
.method constructor <init>(I)V
    .registers 2
    iput p1, p0, Lcom/rrs/dravion/ui/DravionAppList$7;->mode:I
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 10
    :try_start
    iget v5, p0, Lcom/rrs/dravion/ui/DravionAppList$7;->mode:I
    const/4 v6, 0x2
    if-ne v5, v6, :by_name
    const-string v0, "f"
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Number;
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I
    move-result v3
    const-string v0, "f"
    invoke-static {p2, v0}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Number;
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I
    move-result v4
    const/4 v0, -0x1
    if-eq v3, v0, :first_auto
    if-ne v4, v0, :by_name
    const/4 v0, -0x1
    return v0
    :first_auto
    if-eq v4, v0, :by_name
    const/4 v0, 0x1
    return v0
    :by_name
    const-string v0, "a"
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    const-string v0, "a"
    invoke-static {p2, v0}, Lcom/rrs/dravion/ui/DravionAppList;->access$600(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I
    move-result v0
    iget v5, p0, Lcom/rrs/dravion/ui/DravionAppList$7;->mode:I
    const/4 v6, 0x1
    if-ne v5, v6, :done
    neg-int v0, v0
    :done
    return v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    :catch
    move-exception v0
    const/4 v0, 0x0
    return v0
.end method
