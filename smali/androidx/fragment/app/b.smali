.class public Landroidx/fragment/app/b;
.super Landroid/animation/AnimatorListenerAdapter;
.source ""


# instance fields
.field public final synthetic a:Landroid/view/ViewGroup;

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:Z

.field public final synthetic d:Landroidx/fragment/app/l$d;

.field public final synthetic e:Landroidx/fragment/app/a$b;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/a;Landroid/view/ViewGroup;Landroid/view/View;ZLandroidx/fragment/app/l$d;Landroidx/fragment/app/a$b;)V
    .locals 0

    iput-object p2, p0, Landroidx/fragment/app/b;->a:Landroid/view/ViewGroup;

    iput-object p3, p0, Landroidx/fragment/app/b;->b:Landroid/view/View;

    iput-boolean p4, p0, Landroidx/fragment/app/b;->c:Z

    iput-object p5, p0, Landroidx/fragment/app/b;->d:Landroidx/fragment/app/l$d;

    iput-object p6, p0, Landroidx/fragment/app/b;->e:Landroidx/fragment/app/a$b;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    iget-object p1, p0, Landroidx/fragment/app/b;->a:Landroid/view/ViewGroup;

    iget-object v0, p0, Landroidx/fragment/app/b;->b:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->endViewTransition(Landroid/view/View;)V

    iget-boolean p1, p0, Landroidx/fragment/app/b;->c:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Landroidx/fragment/app/b;->d:Landroidx/fragment/app/l$d;

    .line 1
    iget-object p1, p1, Landroidx/fragment/app/l$d;->a:Landroidx/fragment/app/l$d$c;

    .line 2
    iget-object v0, p0, Landroidx/fragment/app/b;->b:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroidx/fragment/app/l$d$c;->a(Landroid/view/View;)V

    :cond_0
    iget-object p1, p0, Landroidx/fragment/app/b;->e:Landroidx/fragment/app/a$b;

    invoke-virtual {p1}, Landroidx/fragment/app/a$c;->a()V

    const/4 p1, 0x2

    invoke-static {p1}, Lw0/q;->K(I)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "Animator from operation "

    invoke-static {p1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Landroidx/fragment/app/b;->d:Landroidx/fragment/app/l$d;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " has ended."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FragmentManager"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method
