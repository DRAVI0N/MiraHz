.class Lcom/rrs/dravion/ui/DravionMainUi$12;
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

    .line 272
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$12;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 275
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi$12;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    # getter for: Lcom/rrs/dravion/ui/DravionMainUi;->searchEdit:Landroid/widget/EditText;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->access$700(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/widget/EditText;

    move-result-object v1

    if-nez v1, :cond_b

    const-string v1, ""

    goto :goto_19

    :cond_b
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionMainUi$12;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    # getter for: Lcom/rrs/dravion/ui/DravionMainUi;->searchEdit:Landroid/widget/EditText;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMainUi;->access$700(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_19
    # invokes: Lcom/rrs/dravion/ui/DravionMainUi;->applyQuery(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionMainUi;->access$400(Lcom/rrs/dravion/ui/DravionMainUi;Ljava/lang/String;)V

    .line 276
    return-void
.end method
