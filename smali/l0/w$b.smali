.class public Ll0/w$b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ll0/w;->f(Ll0/z;)Ll0/w;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ll0/z;


# direct methods
.method public constructor <init>(Ll0/w;Ll0/z;Landroid/view/View;)V
    .locals 0

    iput-object p2, p0, Ll0/w$b;->a:Ll0/z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 0

    iget-object p0, p0, Ll0/w$b;->a:Ll0/z;

    check-cast p0, Lh/t$c;

    .line 1
    iget-object p0, p0, Lh/t$c;->a:Lh/t;

    iget-object p0, p0, Lh/t;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
