.class public Lg1/i;
.super Landroid/animation/AnimatorListenerAdapter;
.source ""


# instance fields
.field public final synthetic a:Lr/a;

.field public final synthetic b:Lg1/h;


# direct methods
.method public constructor <init>(Lg1/h;Lr/a;)V
    .locals 0

    iput-object p1, p0, Lg1/i;->b:Lg1/h;

    iput-object p2, p0, Lg1/i;->a:Lr/a;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    iget-object v0, p0, Lg1/i;->a:Lr/a;

    invoke-virtual {v0, p1}, Lr/h;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lg1/i;->b:Lg1/h;

    iget-object p0, p0, Lg1/h;->p:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    iget-object p0, p0, Lg1/i;->b:Lg1/h;

    iget-object p0, p0, Lg1/h;->p:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
