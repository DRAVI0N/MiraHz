.class Lcom/rrs/dravion/ui/DravionMainUi$6;
.super Ljava/lang/Object;
.source "DravionMainUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 221
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$6;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 224
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$6;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    const/4 v0, 0x0

    # invokes: Lcom/rrs/dravion/ui/DravionMainUi;->setFilter(I)V
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->access$500(Lcom/rrs/dravion/ui/DravionMainUi;I)V

    .line 225
    return-void
.end method
