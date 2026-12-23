.class Lcom/rrs/dravion/ui/DravionSettingsUi$4;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$4;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 126
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$4;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->show(Landroid/app/Activity;)V

    .line 127
    return-void
.end method
