.class Lcom/rrs/dravion/ui/DravionMainUi$2;
.super Ljava/lang/Object;
.source "DravionMainUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionMainUi;->bind()V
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

    .line 167
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$2;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi$2;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;
    # Fix168: this runnable is posted after layout from
    # applyPage (every page switch and onResume, which
    # re-applies the current page) and from the grid/list
    # toggle. On the App List page, re-apply the collapse
    # fraction after layout so card height and contents are
    # re-synced from the one fraction value, then measure.
    # Fix170: re-apply this page collapse fraction after
    # layout on every page, and attach scroll watchers for
    # pages whose views were just created.
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->access$1300(Lcom/rrs/dravion/ui/DravionMainUi;)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->access$1500(Lcom/rrs/dravion/ui/DravionMainUi;)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->access$000(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I
    move-result v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->onHeaderMeasured(I)V
    :done
    return-void
.end method
