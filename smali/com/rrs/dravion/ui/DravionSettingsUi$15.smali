.class Lcom/rrs/dravion/ui/DravionSettingsUi$15;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# Fix65 bug hunt: battery limit row tap toggles its switch, like the
# other switch cards.

.implements Landroid/view/View$OnClickListener;

.field final synthetic val$sw:Landroid/widget/Switch;

.method constructor <init>(Landroid/widget/Switch;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$15;->val$sw:Landroid/widget/Switch;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$15;->val$sw:Landroid/widget/Switch;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/widget/Switch;->toggle()V
    :done
    return-void
.end method
