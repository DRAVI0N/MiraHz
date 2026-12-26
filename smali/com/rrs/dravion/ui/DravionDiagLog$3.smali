.class Lcom/rrs/dravion/ui/DravionDiagLog$3;
.super Ljava/lang/Object;
.source "DravionDiagLog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionDiagLog;->buildCard(Landroid/app/Activity;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$pause:Landroid/widget/ImageButton;


# direct methods
.method constructor <init>(Landroid/widget/ImageButton;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 247
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionDiagLog$3;->val$pause:Landroid/widget/ImageButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 249
    # getter for: Lcom/rrs/dravion/ui/DravionDiagLog;->paused:Z
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$400()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    # setter for: Lcom/rrs/dravion/ui/DravionDiagLog;->paused:Z
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$402(Z)Z

    .line 250
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionDiagLog$3;->val$pause:Landroid/widget/ImageButton;

    # getter for: Lcom/rrs/dravion/ui/DravionDiagLog;->paused:Z
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$400()Z

    move-result v0

    if-eqz v0, :cond_14
    const-string v0, "dr_ic_play"
    const-string v1, "Play"
    goto :goto_16
    :cond_14
    const-string v0, "dr_ic_pause"
    const-string v1, "Pause"
    :goto_16
    invoke-virtual {p1}, Landroid/widget/ImageButton;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static {v2, v0}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V
    const-string v0, "colorOnBackground"
    const/high16 v1, -0x1000000
    const/4 v2, 0x0
    invoke-virtual {p1}, Landroid/widget/ImageButton;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-static {p1, v0, v2, v1}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v0
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionDiagLog$3;->val$pause:Landroid/widget/ImageButton;
    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 251
    # getter for: Lcom/rrs/dravion/ui/DravionDiagLog;->paused:Z
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$400()Z

    move-result p1

    if-nez p1, :cond_22

    # invokes: Lcom/rrs/dravion/ui/DravionDiagLog;->render()V
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$200()V

    .line 252
    :cond_22
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionDiagLog$3;->val$pause:Landroid/widget/ImageButton;
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz p1, :resumed219
    const-string p1, "Log paused"
    goto :pause_pill219
    :resumed219
    const-string p1, "Log resumed"
    :pause_pill219
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
