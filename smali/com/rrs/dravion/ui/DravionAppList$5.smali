.class Lcom/rrs/dravion/ui/DravionAppList$5;
.super Ljava/lang/Object;
.source "DravionAppList.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionAppList;->showRateDialog(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rrs/dravion/ui/DravionAppList;

.field final synthetic val$item:Ljava/lang/Object;

.field final synthetic val$rates:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/ui/DravionAppList;Ljava/util/List;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 353
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$5;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionAppList$5;->val$rates:Ljava/util/List;

    iput-object p3, p0, Lcom/rrs/dravion/ui/DravionAppList$5;->val$item:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 356
    if-nez p2, :cond_4

    const/4 p2, -0x1

    goto :goto_12

    :cond_4
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$5;->val$rates:Ljava/util/List;

    add-int/lit8 p2, p2, -0x1

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 357
    :goto_12
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppList$5;->this$0:Lcom/rrs/dravion/ui/DravionAppList;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppList$5;->val$item:Ljava/lang/Object;

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->applyRate(Ljava/lang/Object;I)V
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionAppList;->access$1100(Lcom/rrs/dravion/ui/DravionAppList;Ljava/lang/Object;I)V

    .line 358
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 359
    return-void
.end method
