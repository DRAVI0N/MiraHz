.class Lcom/rrs/dravion/ui/DravionMainUi$3;
.super Ljava/lang/Object;
.source "DravionMainUi.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 182
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$3;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    .line 194
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 185
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 189
    iget-object p2, p0, Lcom/rrs/dravion/ui/DravionMainUi$3;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    if-nez p1, :cond_7

    const-string p1, ""

    goto :goto_b

    :cond_7
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_b
    # invokes: Lcom/rrs/dravion/ui/DravionMainUi;->applyQuery(Ljava/lang/String;)V
    invoke-static {p2, p1}, Lcom/rrs/dravion/ui/DravionMainUi;->access$400(Lcom/rrs/dravion/ui/DravionMainUi;Ljava/lang/String;)V

    .line 190
    return-void
.end method
