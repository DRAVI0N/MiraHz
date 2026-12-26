.class Lcom/rrs/dravion/ui/DravionAppList$10;
.super Ljava/lang/Object;
.source "DravionAppList.java"
.implements Ljava/lang/Runnable;

# Fix171: delayed empty-list check (reload if still no apps).
.field final synthetic this$0:Lcom/rrs/dravion/ui/DravionAppList;

.method constructor <init>(Lcom/rrs/dravion/ui/DravionAppList;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$10;->this$0:Lcom/rrs/dravion/ui/DravionAppList;
    return-void
.end method

.method public run()V
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$10;->this$0:Lcom/rrs/dravion/ui/DravionAppList;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAppList;->access$1400(Lcom/rrs/dravion/ui/DravionAppList;)V
    return-void
.end method
