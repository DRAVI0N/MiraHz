.class Lcom/rrs/dravion/ui/DravionSettingsUi$5;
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

.field final synthetic val$enginePill:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 133
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$5;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$5;->val$enginePill:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 136
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$5;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$5;->val$enginePill:Landroid/widget/TextView;

    # invokes: Lcom/rrs/dravion/ui/DravionSettingsUi;->toggleEngine(Landroid/app/Activity;Landroid/widget/TextView;)V
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$100(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 137
    return-void
.end method
