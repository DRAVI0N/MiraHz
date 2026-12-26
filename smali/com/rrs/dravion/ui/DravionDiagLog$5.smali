.class Lcom/rrs/dravion/ui/DravionDiagLog$5;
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


# direct methods
.method constructor <init>()V
    .registers 1

    .line 419
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 421
    # setter for: Lcom/rrs/dravion/ui/DravionDiagLog;->filterEnabled:Z
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$702(Z)Z

    .line 422
    # invokes: Lcom/rrs/dravion/ui/DravionDiagLog;->render()V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$200()V
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p1
    const-string v0, "Log filter"
    invoke-static {p1, v0, p2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 423
    return-void
.end method
