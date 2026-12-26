.class public final Lcom/rrs/dravion/ui/DravionUi$DialogText224;
.super Ljava/lang/Object;
.source "DravionUi.java"

# Fix224: re-apply bottom-card title/message/button text colour
# after the retint post, so retint cannot pale it again.

.implements Ljava/lang/Runnable;

.field private final dialog224:Landroid/app/AlertDialog;

.method public constructor <init>(Landroid/app/AlertDialog;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionUi$DialogText224;->dialog224:Landroid/app/AlertDialog;
    return-void
.end method

.method public run()V
    .locals 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionUi$DialogText224;->dialog224:Landroid/app/AlertDialog;
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->fixDialogText224(Landroid/app/AlertDialog;Z)V
    return-void
.end method
