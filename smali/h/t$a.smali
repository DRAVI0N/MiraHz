.class public Lh/t$a;
.super Ll0/y;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lh/t;


# direct methods
.method public constructor <init>(Lh/t;)V
    .locals 0

    iput-object p1, p0, Lh/t$a;->a:Lh/t;

    invoke-direct {p0}, Ll0/y;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lh/t$a;->a:Lh/t;

    iget-boolean v0, p1, Lh/t;->p:Z

    if-eqz v0, :cond_0

    iget-object p1, p1, Lh/t;->g:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    iget-object p1, p0, Lh/t$a;->a:Lh/t;

    iget-object p1, p1, Lh/t;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    :cond_0
    iget-object p1, p0, Lh/t$a;->a:Lh/t;

    iget-object p1, p1, Lh/t;->d:Landroidx/appcompat/widget/ActionBarContainer;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContainer;->setVisibility(I)V

    iget-object p1, p0, Lh/t$a;->a:Lh/t;

    iget-object p1, p1, Lh/t;->d:Landroidx/appcompat/widget/ActionBarContainer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContainer;->setTransitioning(Z)V

    iget-object p1, p0, Lh/t$a;->a:Lh/t;

    const/4 v0, 0x0

    iput-object v0, p1, Lh/t;->t:Ll/h;

    .line 1
    iget-object v1, p1, Lh/t;->k:Ll/a$a;

    if-eqz v1, :cond_1

    iget-object v2, p1, Lh/t;->j:Ll/a;

    invoke-interface {v1, v2}, Ll/a$a;->c(Ll/a;)V

    iput-object v0, p1, Lh/t;->j:Ll/a;

    iput-object v0, p1, Lh/t;->k:Ll/a$a;

    .line 2
    :cond_1
    iget-object p0, p0, Lh/t$a;->a:Lh/t;

    iget-object p0, p0, Lh/t;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    if-eqz p0, :cond_2

    sget-object p1, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 3
    invoke-static {p0}, Ll0/u$h;->c(Landroid/view/View;)V

    :cond_2
    return-void
.end method
