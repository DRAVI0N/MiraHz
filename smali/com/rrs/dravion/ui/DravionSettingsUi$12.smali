.class Lcom/rrs/dravion/ui/DravionSettingsUi$12;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;

# instance fields
.field final synthetic val$a:Landroid/app/Activity;

# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$12;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$12;->val$a:Landroid/app/Activity;

    invoke-static {v0, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$700(Landroid/app/Activity;I)V

    return-void
.end method
