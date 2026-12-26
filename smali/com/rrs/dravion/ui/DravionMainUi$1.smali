.class Lcom/rrs/dravion/ui/DravionMainUi$1;
.super Ljava/lang/Object;
.source "DravionMainUi.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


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

    .line 157
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$1;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 5
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi$1;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->access$000(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I
    move-result v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->onHeaderMeasured(I)V
    :done
    return-void
.end method
