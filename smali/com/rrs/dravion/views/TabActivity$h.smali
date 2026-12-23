.class public final Lcom/rrs/dravion/views/TabActivity$h;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$i;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/views/TabActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/rrs/dravion/views/TabActivity;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/views/TabActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/rrs/dravion/views/TabActivity$h;->a:Lcom/rrs/dravion/views/TabActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(IFI)V
    .locals 0

    return-void
.end method

.method public b(I)V
    .locals 0

    return-void
.end method

.method public c(I)V
    .locals 3

    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity$h;->a:Lcom/rrs/dravion/views/TabActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v2

    .line 1
    :goto_0
    iput-boolean p1, v0, Lcom/rrs/dravion/views/TabActivity;->v:Z

    .line 2
    iget-object p1, v0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez p1, :cond_1

    goto :goto_1

    .line 3
    :cond_1
    invoke-virtual {p1}, Landroid/widget/SearchView;->clearFocus()V

    :goto_1
        iget-object p1, v0, Lcom/rrs/dravion/views/TabActivity;->t:Landroid/view/MenuItem;

        if-eqz p1, :menu_not_ready

    iget-object p1, p0, Lcom/rrs/dravion/views/TabActivity$h;->a:Lcom/rrs/dravion/views/TabActivity;

    .line 4
    iget-boolean v0, p1, Lcom/rrs/dravion/views/TabActivity;->v:Z

    if-nez v0, :cond_2

    .line 5
    invoke-virtual {p1}, Lcom/rrs/dravion/views/TabActivity;->z()Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/MenuItem;->collapseActionView()Z

    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity$h;->a:Lcom/rrs/dravion/views/TabActivity;

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->z()Landroid/view/MenuItem;

    move-result-object p0

    invoke-interface {p0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/rrs/dravion/views/TabActivity$h;->a:Lcom/rrs/dravion/views/TabActivity;

    invoke-virtual {p1}, Lcom/rrs/dravion/views/TabActivity;->z()Landroid/view/MenuItem;

    move-result-object p0

    invoke-interface {p0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;
    :goto_2
    return-void

    :menu_not_ready
    return-void
.end method
