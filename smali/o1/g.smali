.class public Lo1/g;
.super Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Landroid/view/View;",
        ">",
        "Landroidx/coordinatorlayout/widget/CoordinatorLayout$c<",
        "TV;>;"
    }
.end annotation


# instance fields
.field public a:Lo1/h;

.field public b:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lo1/g;->b:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput p1, p0, Lo1/g;->b:I

    return-void
.end method


# virtual methods
.method public h(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
            "TV;I)Z"
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lo1/g;->t(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V

    iget-object p1, p0, Lo1/g;->a:Lo1/h;

    if-nez p1, :cond_0

    new-instance p1, Lo1/h;

    invoke-direct {p1, p2}, Lo1/h;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lo1/g;->a:Lo1/h;

    :cond_0
    iget-object p1, p0, Lo1/g;->a:Lo1/h;

    .line 1
    iget-object p2, p1, Lo1/h;->a:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    iput p2, p1, Lo1/h;->b:I

    iget-object p2, p1, Lo1/h;->a:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result p2

    iput p2, p1, Lo1/h;->c:I

    .line 2
    iget-object p1, p0, Lo1/g;->a:Lo1/h;

    invoke-virtual {p1}, Lo1/h;->a()V

    iget p1, p0, Lo1/g;->b:I

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    iget-object p3, p0, Lo1/g;->a:Lo1/h;

    invoke-virtual {p3, p1}, Lo1/h;->b(I)Z

    iput p2, p0, Lo1/g;->b:I

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public s()I
    .locals 0

    iget-object p0, p0, Lo1/g;->a:Lo1/h;

    if-eqz p0, :cond_0

    .line 1
    iget p0, p0, Lo1/h;->d:I

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public t(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
            "TV;I)V"
        }
    .end annotation

    invoke-virtual {p1, p2, p3}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->s(Landroid/view/View;I)V

    return-void
.end method
