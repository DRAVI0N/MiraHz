.class Lcom/rrs/dravion/ui/DravionBootStart$1;
.super Ljava/lang/Object;
.source "DravionBootStart.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionBootStart;->bindSettings(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 193
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionBootStart$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 6
    move v2, p2
    .line 195
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionBootStart$1;->val$act:Landroid/app/Activity;

    invoke-static {p1, p2}, Lcom/rrs/dravion/ui/DravionBootStart;->setEnabled(Landroid/content/Context;Z)V

    .line 196
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionBootStart$1;->val$act:Landroid/app/Activity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Start after restart "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p2, :cond_17

    const-string p2, "ON"

    goto :goto_19

    :cond_17
    const-string p2, "OFF"

    :goto_19
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionBootStart$1;->val$act:Landroid/app/Activity;
    const-string v0, "Start after restart"
    invoke-static {p1, v0, v2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 197
    return-void
.end method
