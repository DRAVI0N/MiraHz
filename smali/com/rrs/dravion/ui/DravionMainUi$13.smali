.class Lcom/rrs/dravion/ui/DravionMainUi$13;
.super Ljava/lang/Object;
.source "DravionMainUi.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionMainUi;->addPageListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rrs/dravion/ui/DravionMainUi;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/ui/DravionMainUi;)V
    .registers 2

    .line 300
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$13;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 303
    invoke-static {p1, p2, p3}, Lcom/rrs/dravion/ui/DravionProxyUtil;->handleObjectMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 304
    sget-object v0, Lcom/rrs/dravion/ui/DravionProxyUtil;->UNHANDLED:Ljava/lang/Object;

    if-eq p1, v0, :cond_9

    return-object p1

    .line 306
    :cond_9
    if-eqz p2, :cond_45

    :try_start_b
    const-string p1, "c"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_23

    const-string p1, "onPageSelected"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_45

    :cond_23
    if-eqz p3, :cond_45

    array-length p1, p3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_45

    const/4 p1, 0x0

    aget-object p1, p3, p1

    instance-of p3, p1, Ljava/lang/Integer;

    if-eqz p3, :cond_45

    .line 308
    iget-object p3, p0, Lcom/rrs/dravion/ui/DravionMainUi$13;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    # invokes: Lcom/rrs/dravion/ui/DravionMainUi;->applyPage(I)V
    invoke-static {p3, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->access$800(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    :try_end_3b
    .catchall {:try_start_b .. :try_end_3b} :catchall_3c

    goto :goto_45

    .line 310
    :catchall_3c
    move-exception p1

    .line 311
    const-string p3, "Dravion"

    const-string v0, "Page listener failed"

    invoke-static {p3, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_46

    .line 312
    :cond_45
    :goto_45
    nop

    .line 313
    :goto_46
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionProxyUtil;->safeReturn(Ljava/lang/reflect/Method;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
