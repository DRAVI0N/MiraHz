.class public Lw0/o$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lw0/o;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Landroidx/fragment/app/k;

.field public final synthetic e:Lw0/o;


# direct methods
.method public constructor <init>(Lw0/o;Landroidx/fragment/app/k;)V
    .locals 0

    iput-object p1, p0, Lw0/o$a;->e:Lw0/o;

    iput-object p2, p0, Lw0/o$a;->d:Landroidx/fragment/app/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lw0/o$a;->d:Landroidx/fragment/app/k;

    .line 1
    iget-object v0, p1, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 2
    invoke-virtual {p1}, Landroidx/fragment/app/k;->k()V

    iget-object p1, v0, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iget-object p0, p0, Lw0/o$a;->e:Lw0/o;

    iget-object p0, p0, Lw0/o;->d:Lw0/q;

    invoke-static {p1, p0}, Landroidx/fragment/app/l;->f(Landroid/view/ViewGroup;Lw0/q;)Landroidx/fragment/app/l;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/l;->e()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method
