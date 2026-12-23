.class Lcom/rrs/dravion/ui/DravionAppList$1;
.super Ljava/lang/Object;
.source "DravionAppList.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionAppList;->install(Ljava/lang/Object;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/rrs/dravion/ui/DravionAppList;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/ui/DravionAppList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 104
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$1;->val$controller:Lcom/rrs/dravion/ui/DravionAppList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 107
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionAppList$1;->val$controller:Lcom/rrs/dravion/ui/DravionAppList;

    # getter for: Lcom/rrs/dravion/ui/DravionAppList;->adapter:Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionAppList;->access$100(Lcom/rrs/dravion/ui/DravionAppList;)Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/rrs/dravion/ui/DravionAppList$TileAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    .line 108
    if-eqz p1, :cond_11

    iget-object p2, p0, Lcom/rrs/dravion/ui/DravionAppList$1;->val$controller:Lcom/rrs/dravion/ui/DravionAppList;

    # invokes: Lcom/rrs/dravion/ui/DravionAppList;->showRateDialog(Ljava/lang/Object;)V
    invoke-static {p2, p1}, Lcom/rrs/dravion/ui/DravionAppList;->access$200(Lcom/rrs/dravion/ui/DravionAppList;Ljava/lang/Object;)V

    .line 109
    :cond_11
    return-void
.end method
