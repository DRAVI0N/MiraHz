.class final Lcom/rrs/dravion/ui/DravionRatePicker$1;
.super Ljava/lang/Object;
.source "DravionRatePicker.java"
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
    .locals 4
    # Fix112: dismiss FIRST, then forward choice. Listener refresh
    # must never fight sheet teardown / drag state.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->dialog:Landroid/app/Dialog;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->listener:Landroid/content/DialogInterface$OnClickListener;
    iget v2, p0, Lcom/rrs/dravion/ui/DravionRatePicker$1;->index:I
    :try_dismiss
    if-eqz v0, :dismiss_done
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :dismiss_done
    :try_end_dismiss
    .catchall {:try_dismiss .. :try_end_dismiss} :catch_dismiss
    goto :forward
    :catch_dismiss
    move-exception v3
    :forward
    if-eqz v1, :done
    :try_forward
    invoke-interface {v1, v0, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V
    :try_end_forward
    .catchall {:try_forward .. :try_end_forward} :catch_forward
    goto :done
    :catch_forward
    move-exception v3
    const-string v0, "Dravion"
    const-string v1, "sheet option click failed"
    invoke-static {v0, v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :done
    return-void
.end method
