.class Lcom/rrs/dravion/ui/DravionMainUi$4;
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

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/rrs/dravion/ui/DravionMainUi;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 201
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$4;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    iput p2, p0, Lcom/rrs/dravion/ui/DravionMainUi$4;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 204
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$4;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    iget v0, p0, Lcom/rrs/dravion/ui/DravionMainUi$4;->val$index:I

    # invokes: Lcom/rrs/dravion/ui/DravionMainUi;->setFilter(I)V
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionMainUi;->access$500(Lcom/rrs/dravion/ui/DravionMainUi;I)V

    .line 205
    return-void
.end method
