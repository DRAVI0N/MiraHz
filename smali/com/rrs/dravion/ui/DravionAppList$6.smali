.class Lcom/rrs/dravion/ui/DravionAppList$6;
.super Ljava/lang/Object;
.source "DravionAppList.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionAppList;->applyRate(Ljava/lang/Object;I)V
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

    .line 406
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$6;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 409
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$6;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->refreshFilter()V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAppList;->access$1200(Lcom/rrs/dravion/ui/DravionAppList;)V

    .line 410
    return-void
.end method
