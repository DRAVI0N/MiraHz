.class final Lcom/rrs/dravion/ui/DravionFilterSheet$Chip;
.super Ljava/lang/Object;
.source "DravionFilterSheet.java"
.implements Landroid/view/View$OnClickListener;
.field private final sheet:Lcom/rrs/dravion/ui/DravionFilterSheet;
.field private final kind:I
.field private final index:I
.method constructor <init>(Lcom/rrs/dravion/ui/DravionFilterSheet;II)V
    .registers 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Chip;->sheet:Lcom/rrs/dravion/ui/DravionFilterSheet;
    iput p2, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Chip;->kind:I
    iput p3, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Chip;->index:I
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .registers 5
    if-eqz p1, :no_haptic
    const/4 v0, 0x1
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :no_haptic
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Chip;->sheet:Lcom/rrs/dravion/ui/DravionFilterSheet;
    iget v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Chip;->kind:I
    iget v2, p0, Lcom/rrs/dravion/ui/DravionFilterSheet$Chip;->index:I
    invoke-virtual {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionFilterSheet;->onChip(II)V
    return-void
.end method
