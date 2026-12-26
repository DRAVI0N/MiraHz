.class Lcom/rrs/dravion/ui/DravionDiagLog$1;
.super Ljava/lang/Object;
.source "DravionDiagLog.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionDiagLog;->buildCard(Landroid/app/Activity;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    .line 231
    if-nez p1, :cond_5

    const-string p1, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_9
    # setter for: Lcom/rrs/dravion/ui/DravionDiagLog;->query:Ljava/lang/String;
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$102(Ljava/lang/String;)Ljava/lang/String;

    .line 232
    # invokes: Lcom/rrs/dravion/ui/DravionDiagLog;->render()V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$200()V

    .line 233
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 228
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 229
    return-void
.end method
