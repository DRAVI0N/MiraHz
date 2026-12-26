.class Lcom/rrs/dravion/ui/DravionDiagLog$7;
.super Ljava/lang/Object;
.source "DravionDiagLog.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionDiagLog;->showFilterSheet(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$idx:I


# direct methods
.method constructor <init>(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 459
    iput p1, p0, Lcom/rrs/dravion/ui/DravionDiagLog$7;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 5
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1

    .line 462
    # getter for: Lcom/rrs/dravion/ui/DravionDiagLog;->levels:[Z
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$900()[Z

    move-result-object p1

    iget v0, p0, Lcom/rrs/dravion/ui/DravionDiagLog$7;->val$idx:I

    aput-boolean p2, p1, v0

    .line 463
    # invokes: Lcom/rrs/dravion/ui/DravionDiagLog;->render()V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$200()V
    const-string v0, "Log filter applied"
    invoke-static {v1, v0}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 464
    return-void
.end method
