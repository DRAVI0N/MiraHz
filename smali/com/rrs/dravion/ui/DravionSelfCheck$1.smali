.class Lcom/rrs/dravion/ui/DravionSelfCheck$1;
.super Ljava/lang/Object;
.source "DravionSelfCheck.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionSelfCheck;->scheduleCheck(Landroid/app/Activity;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$ref:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Ljava/lang/ref/WeakReference;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$1;->val$ref:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 122
    const/4 v0, 0x0

    # setter for: Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingCheck:Ljava/lang/Runnable;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSelfCheck;->access$002(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 123
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$1;->val$ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$1;->val$ctx:Landroid/content/Context;

    # invokes: Lcom/rrs/dravion/ui/DravionSelfCheck;->check(Landroid/app/Activity;Landroid/content/Context;)V
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionSelfCheck;->access$100(Landroid/app/Activity;Landroid/content/Context;)V

    .line 124
    return-void
.end method
