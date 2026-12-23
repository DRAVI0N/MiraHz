.class final Lcom/rrs/dravion/ui/DravionRatePicker$1;
.super Ljava/lang/Object;
.source "DravionRatePicker.java"

# Fix28: click handler for one rate-picker row (or Cancel when the
# listener is null). Forwards the chosen index, then dismisses.

.implements Landroid/view/View$OnClickListener;

.field private final dialog:Landroid/app/Dialog;
.field private final listener:Landroid/content/DialogInterface$OnClickListener;
.field private final index:I

.method constructor <init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->dialog:Landroid/app/Dialog;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->listener:Landroid/content/DialogInterface$OnClickListener;
    iput p3, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->index:I
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->listener:Landroid/content/DialogInterface$OnClickListener;
    if-eqz v0, :dismiss
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->dialog:Landroid/app/Dialog;
    iget v2, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->index:I
    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V
    :dismiss
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->dialog:Landroid/app/Dialog;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
    :done
    return-void
.end method
