.class public final Lm3/d;
.super Ljava/lang/Object;
.source "Fix65RateRowListener"

# Fix65: click listener for one shared rate-option row in the
# category Refresh sheet. Forwards the row value through the same
# OnCheckedChangeListener the old RadioGroup used (listeners ignore
# the group argument; verified k3/b and k3/c). Save/dismiss stays in
# that listener, exactly as before.

.implements Landroid/view/View$OnClickListener;

.field public final a:Lm3/c;

.field public final b:I

.method public constructor <init>(Lm3/c;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lm3/d;->a:Lm3/c;
    iput p2, p0, Lm3/d;->b:I
    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 3
    iget-object v0, p0, Lm3/d;->a:Lm3/c;
    if-eqz v0, :done
    iget-object v1, v0, Lm3/c;->r0:Landroid/widget/RadioGroup$OnCheckedChangeListener;
    if-eqz v1, :done
    const/4 v2, 0x0
    iget v0, p0, Lm3/d;->b:I
    invoke-interface {v1, v2, v0}, Landroid/widget/RadioGroup$OnCheckedChangeListener;->onCheckedChanged(Landroid/widget/RadioGroup;I)V
    # Fix219: rate pill info category/refresh sheet se bhi
    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    iget v0, p0, Lm3/d;->b:I
    invoke-static {v1, v0}, Lcom/rrs/dravion/ui/DravionPillToast;->showRate(Landroid/content/Context;I)V
    :done
    return-void
.end method
