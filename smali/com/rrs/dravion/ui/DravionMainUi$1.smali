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

    .line 160
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi$1;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    # getter for: Lcom/rrs/dravion/ui/DravionMainUi;->header:Landroid/view/View;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->access$000(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 161
    if-lez v0, :cond_28

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi$1;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    # getter for: Lcom/rrs/dravion/ui/DravionMainUi;->lastHeaderHeight:I
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMainUi;->access$100(Lcom/rrs/dravion/ui/DravionMainUi;)I

    move-result v1

    if-eq v0, v1, :cond_28

    .line 162
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi$1;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    # setter for: Lcom/rrs/dravion/ui/DravionMainUi;->lastHeaderHeight:I
    invoke-static {v1, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->access$102(Lcom/rrs/dravion/ui/DravionMainUi;I)I

    .line 163
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi$1;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    # getter for: Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMainUi;->access$200(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/app/Activity;

    move-result-object v2

    # Fix69: pager top = header height + 20dp (8dp panel gap under
    # status bar + 12dp below floating panel); viewport below panel.
    const/16 v3, 0x14
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    add-int v0, v0, v3
    const/16 v3, 0x58    # 88dp bottom (dock clearance, Fix68)

    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v2

    # invokes: Lcom/rrs/dravion/ui/DravionMainUi;->setPagerMargins(II)V
    invoke-static {v1, v0, v2}, Lcom/rrs/dravion/ui/DravionMainUi;->access$300(Lcom/rrs/dravion/ui/DravionMainUi;II)V

    .line 165
    :cond_28
    return-void
.end method
