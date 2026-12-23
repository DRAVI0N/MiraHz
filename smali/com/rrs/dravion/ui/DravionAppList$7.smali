.class Lcom/rrs/dravion/ui/DravionAppList$7;
.super Ljava/lang/Object;
.source "DravionAppList.java"
.implements Ljava/util/Comparator;
.field private final reverse:Z
.method constructor <init>(Z)V
    .registers 2
    iput-boolean p1, p0, Lcom/rrs/dravion/ui/DravionAppList$7;->reverse:Z
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 7
    :try_start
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
    iget-boolean v1, p0, Lcom/rrs/dravion/ui/DravionAppList$7;->reverse:Z
    if-eqz v1, :done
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
