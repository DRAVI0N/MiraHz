.class public final Lcom/rrs/dravion/ui/DravionMotion$Reset;
.super Ljava/lang/Object;
.source "DravionMotion.java"
.implements Ljava/lang/Runnable;

# Fix133: end-action for entrance/stagger/pop animators. Runs on
# finish AND cancel, restoring identity transform so a cancelled
# animation can never leave a view offset/translucent (ghosting).

.field private final view:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMotion$Reset;->view:Landroid/view/View;
    return-void
.end method

.method public run()V
    .locals 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMotion$Reset;->view:Landroid/view/View;
    if-eqz v0, :done
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V
    invoke-virtual {v0}, Landroid/view/View;->jumpDrawablesToCurrentState()V
    const/high16 v1, 0x3f800000
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V
    const/4 v1, 0x0
    int-to-float v1, v1
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V
    :done
    return-void
.end method
