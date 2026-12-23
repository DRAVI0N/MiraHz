.class Lcom/rrs/dravion/ui/DravionSettingsUi$3;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
.method constructor <init>(Landroid/view/View;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$3;->val$root:Landroid/view/View;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$3;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 112
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$3;->val$root:Landroid/view/View;

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$3;->val$a:Landroid/app/Activity;

    const-string v1, "dr_settings_root"

    # invokes: Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$000(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 113
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$3;->val$root:Landroid/view/View;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$3;->val$a:Landroid/app/Activity;

    const-string v2, "dr_battery_card"

    # invokes: Lcom/rrs/dravion/ui/DravionSettingsUi;->id(Landroid/app/Activity;Ljava/lang/String;)I
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$000(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 114
    instance-of v1, p1, Landroid/widget/ScrollView;

    if-eqz v1, :cond_39

    if-eqz v0, :cond_39

    .line 115
    check-cast p1, Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$3;->val$a:Landroid/app/Activity;

    const/16 v2, 0xc

    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 117
    :cond_39
    return-void
.end method
