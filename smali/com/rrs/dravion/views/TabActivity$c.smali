.class public final Lcom/rrs/dravion/views/TabActivity$c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/MenuItem$OnActionExpandListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/views/TabActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z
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

    iput-object p1, p0, Lcom/rrs/dravion/views/TabActivity$c;->a:Lcom/rrs/dravion/views/TabActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemActionCollapse(Landroid/view/MenuItem;)Z
    .locals 1

    iget-object p1, p0, Lcom/rrs/dravion/views/TabActivity$c;->a:Lcom/rrs/dravion/views/TabActivity;

    .line 1
    iget-boolean v0, p1, Lcom/rrs/dravion/views/TabActivity;->v:Z

    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {p1}, Lcom/rrs/dravion/views/TabActivity;->x()Li3/a;

    move-result-object p1

    .line 3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    iget-object p1, p1, Li3/a;->f:Lz0/k;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lz0/k;->j(Ljava/lang/Object;)V

    .line 5
    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity$c;->a:Lcom/rrs/dravion/views/TabActivity;

    .line 6
    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez p0, :cond_0

    goto :goto_0

    .line 7
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SearchView;->clearFocus()V

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public onMenuItemActionExpand(Landroid/view/MenuItem;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
