.class public final Lcom/rrs/dravion/ui/DravionDockBg$Anim;
.super Ljava/lang/Object;
.source "DravionDockBg.java"
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private final dock:Lcom/rrs/dravion/ui/DravionDockBg;

.method public constructor <init>(Lcom/rrs/dravion/ui/DravionDockBg;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionDockBg$Anim;->dock:Lcom/rrs/dravion/ui/DravionDockBg;
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2
    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F
    move-result v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionDockBg$Anim;->dock:Lcom/rrs/dravion/ui/DravionDockBg;
    invoke-virtual {v1, v0}, Lcom/rrs/dravion/ui/DravionDockBg;->setFracX(F)V
    :done
    return-void
.end method
