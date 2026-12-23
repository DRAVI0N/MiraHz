.class Lcom/rrs/dravion/ui/DravionSettingsUi$14;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field final synthetic val$a:Landroid/app/Activity;

# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$14;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$14;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$600(Landroid/app/Activity;)V

    return-void
.end method
