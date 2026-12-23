.class public final Lcom/rrs/dravion/views/TabActivity$d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/widget/SearchView$OnQueryTextListener;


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

    iput-object p1, p0, Lcom/rrs/dravion/views/TabActivity$d;->a:Lcom/rrs/dravion/views/TabActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "newText"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity$d;->a:Lcom/rrs/dravion/views/TabActivity;

    sget v0, Lcom/rrs/dravion/views/TabActivity;->z:I

    .line 1
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->x()Li3/a;

    move-result-object p0

    .line 2
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    iget-object p0, p0, Li3/a;->f:Lz0/k;

    invoke-virtual {p0, p1}, Lz0/k;->j(Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "query"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity$d;->a:Lcom/rrs/dravion/views/TabActivity;

    .line 1
    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez p0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SearchView;->clearFocus()V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method
