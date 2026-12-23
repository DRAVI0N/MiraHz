.class public Landroidx/fragment/app/e;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lh0/b$a;


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Landroid/view/ViewGroup;

.field public final synthetic c:Landroidx/fragment/app/a$b;

.field public final synthetic d:Landroidx/fragment/app/l$d;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/a;Landroid/view/View;Landroid/view/ViewGroup;Landroidx/fragment/app/a$b;Landroidx/fragment/app/l$d;)V
    .locals 0

    iput-object p2, p0, Landroidx/fragment/app/e;->a:Landroid/view/View;

    iput-object p3, p0, Landroidx/fragment/app/e;->b:Landroid/view/ViewGroup;

    iput-object p4, p0, Landroidx/fragment/app/e;->c:Landroidx/fragment/app/a$b;

    iput-object p5, p0, Landroidx/fragment/app/e;->d:Landroidx/fragment/app/l$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/e;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    iget-object v0, p0, Landroidx/fragment/app/e;->b:Landroid/view/ViewGroup;

    iget-object v1, p0, Landroidx/fragment/app/e;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->endViewTransition(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/fragment/app/e;->c:Landroidx/fragment/app/a$b;

    invoke-virtual {v0}, Landroidx/fragment/app/a$c;->a()V

    const/4 v0, 0x2

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Animation from operation "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Landroidx/fragment/app/e;->d:Landroidx/fragment/app/l$d;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " has been cancelled."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FragmentManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
