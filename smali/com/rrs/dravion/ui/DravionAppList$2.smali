.class Lcom/rrs/dravion/ui/DravionAppList$2;
.super Ljava/lang/Object;
.source "DravionAppList.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionAppList;->applyGridColumns(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Lcom/rrs/dravion/ui/DravionAppList;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/ui/DravionAppList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 139
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$2;->val$c:Lcom/rrs/dravion/ui/DravionAppList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 142
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$2;->val$c:Lcom/rrs/dravion/ui/DravionAppList;

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->applyGridNow()V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAppList;->access$300(Lcom/rrs/dravion/ui/DravionAppList;)V

    .line 143
    return-void
.end method
