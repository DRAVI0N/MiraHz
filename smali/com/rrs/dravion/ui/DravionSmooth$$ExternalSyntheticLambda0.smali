.class public final synthetic Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Landroid/view/Window;


# direct methods
.method public synthetic constructor <init>(Landroid/view/Window;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda0;->f$0:Landroid/view/Window;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSmooth$$ExternalSyntheticLambda0;->f$0:Landroid/view/Window;

    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->lambda$sheetDialog$4(Landroid/view/Window;Landroid/animation/ValueAnimator;)V

    return-void
.end method
