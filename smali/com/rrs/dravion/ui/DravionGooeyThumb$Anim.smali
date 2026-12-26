.class public final Lcom/rrs/dravion/ui/DravionGooeyThumb$Anim;
.super Ljava/lang/Object;
.source "DravionGooeyThumb.java"
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private final thumb:Lcom/rrs/dravion/ui/DravionGooeyThumb;

.method public constructor <init>(Lcom/rrs/dravion/ui/DravionGooeyThumb;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb$Anim;->thumb:Lcom/rrs/dravion/ui/DravionGooeyThumb;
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
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionGooeyThumb$Anim;->thumb:Lcom/rrs/dravion/ui/DravionGooeyThumb;
    invoke-virtual {v1, v0}, Lcom/rrs/dravion/ui/DravionGooeyThumb;->setFrac(F)V
    :done
    return-void
.end method
