.class Lcom/rrs/dravion/ui/DravionPermissionsSheet$1;
.super Ljava/lang/Object;
.source "DravionPermissionsSheet.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;

.field private final sheet:Lcom/rrs/dravion/ui/DravionPermissionsSheet;

.method constructor <init>(Lcom/rrs/dravion/ui/DravionPermissionsSheet;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet$1;->sheet:Lcom/rrs/dravion/ui/DravionPermissionsSheet;
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    sget-object v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->current:Lcom/rrs/dravion/ui/DravionPermissionsSheet;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionPermissionsSheet$1;->sheet:Lcom/rrs/dravion/ui/DravionPermissionsSheet;
    if-ne v0, v1, :done
    const/4 v0, 0x0
    sput-object v0, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->current:Lcom/rrs/dravion/ui/DravionPermissionsSheet;
    :done
    return-void
.end method
