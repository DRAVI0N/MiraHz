.class Lcom/rrs/dravion/ui/DravionMainUi$14;
.super Ljava/lang/Object;
.source "DravionMainUi.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionMainUi;->applyPageTransformer()V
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

    .line 334
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$14;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 337
    invoke-static {p1, p2, p3}, Lcom/rrs/dravion/ui/DravionProxyUtil;->handleObjectMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 338
    sget-object v0, Lcom/rrs/dravion/ui/DravionProxyUtil;->UNHANDLED:Ljava/lang/Object;

    if-eq p1, v0, :cond_9

    return-object p1

    .line 340
    :cond_9
    if-eqz p2, :cond_54

    :try_start_b
    const-string p1, "a"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_23

    const-string p1, "onPageScrolled"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_54

    :cond_23
    if-eqz p3, :cond_54

    array-length p1, p3

    const/4 v0, 0x3

    if-ne p1, v0, :cond_54

    const/4 p1, 0x0

    aget-object p1, p3, p1

    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_54

    const/4 v0, 0x1

    aget-object v1, p3, v0

    instance-of v1, v1, Ljava/lang/Float;

    if-eqz v1, :cond_54

    .line 343
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi$14;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object p3, p3, v0

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    # invokes: Lcom/rrs/dravion/ui/DravionMainUi;->transformPages(IF)V
    invoke-static {v1, p1, p3}, Lcom/rrs/dravion/ui/DravionMainUi;->access$900(Lcom/rrs/dravion/ui/DravionMainUi;IF)V
    :try_end_4a
    .catchall {:try_start_b .. :try_end_4a} :catchall_4b

    goto :goto_54

    .line 345
    :catchall_4b
    move-exception p1

    .line 346
    const-string p3, "Dravion"

    const-string v0, "Page transform failed"

    invoke-static {p3, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_55

    .line 347
    :cond_54
    :goto_54
    nop

    .line 348
    :goto_55
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionProxyUtil;->safeReturn(Ljava/lang/reflect/Method;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
