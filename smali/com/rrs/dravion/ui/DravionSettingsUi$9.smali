.class Lcom/rrs/dravion/ui/DravionSettingsUi$9;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionSettingsUi;->bind(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$9;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$9;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    .line 190
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 181
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 185
    iget-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$9;->val$a:Landroid/app/Activity;

    iget-object p3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$9;->val$root:Landroid/view/View;

    if-nez p1, :cond_9

    const-string p1, ""

    goto :goto_d

    :cond_9
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_d
    # invokes: Lcom/rrs/dravion/ui/DravionSettingsUi;->filter(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)V
    invoke-static {p2, p3, p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$500(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)V

    .line 186
    return-void
.end method
