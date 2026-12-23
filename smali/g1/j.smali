.class public Lg1/j;
.super Landroid/animation/AnimatorListenerAdapter;
.source ""


# instance fields
.field public final synthetic a:Lg1/h;


# direct methods
.method public constructor <init>(Lg1/h;)V
    .locals 0

    iput-object p1, p0, Lg1/j;->a:Lg1/h;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    iget-object v0, p0, Lg1/j;->a:Lg1/h;

    invoke-virtual {v0}, Lg1/h;->m()V

    invoke-virtual {p1, p0}, Landroid/animation/Animator;->removeListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method
