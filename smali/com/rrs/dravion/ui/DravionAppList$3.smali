.class Lcom/rrs/dravion/ui/DravionAppList$3;
.super Ljava/lang/Object;
.source "DravionAppList.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionAppList;->bindViewModel()V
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

    .line 243
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$3;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 246
    invoke-static {p1, p2, p3}, Lcom/rrs/dravion/ui/DravionProxyUtil;->handleObjectMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 247
    sget-object v0, Lcom/rrs/dravion/ui/DravionProxyUtil;->UNHANDLED:Ljava/lang/Object;

    if-eq p1, v0, :cond_9

    return-object p1

    .line 249
    :cond_9
    if-eqz p3, :cond_21

    :try_start_b
    array-length p1, p3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_21

    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$3;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    const/4 v0, 0x0

    aget-object p3, p3, v0

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->updateItems(Ljava/lang/Object;)V
    invoke-static {p1, p3}, Lcom/rrs/dravion/ui/DravionAppList;->access$400(Lcom/rrs/dravion/ui/DravionAppList;Ljava/lang/Object;)V
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_18

    goto :goto_21

    .line 250
    :catchall_18
    move-exception p1

    .line 251
    const-string p3, "Dravion"

    const-string v0, "LiveData observer callback failed"

    invoke-static {p3, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_22

    .line 252
    :cond_21
    :goto_21
    nop

    .line 253
    :goto_22
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionProxyUtil;->safeReturn(Ljava/lang/reflect/Method;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
