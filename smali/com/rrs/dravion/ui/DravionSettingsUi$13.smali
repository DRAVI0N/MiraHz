.class Lcom/rrs/dravion/ui/DravionSettingsUi$13;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;

# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$which:I

# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .registers 3

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$13;->val$a:Landroid/app/Activity;

    iput p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$13;->val$which:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$13;->val$a:Landroid/app/Activity;

    iget v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$13;->val$which:I

    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$800(Landroid/app/Activity;I)V

    return-void
.end method
