.class public final synthetic Lk3/n;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/widget/SearchView$OnCloseListener;


# instance fields
.field public final synthetic a:Lcom/rrs/dravion/views/TabActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/rrs/dravion/views/TabActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/n;->a:Lcom/rrs/dravion/views/TabActivity;

    return-void
.end method


# virtual methods
.method public final onClose()Z
    .locals 1

    iget-object p0, p0, Lk3/n;->a:Lcom/rrs/dravion/views/TabActivity;

    sget v0, Lcom/rrs/dravion/views/TabActivity;->z:I

    const-string v0, "this$0"

    .line 1
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->z()Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/MenuItem;->collapseActionView()Z

    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity;->s:Landroid/widget/SearchView;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/widget/SearchView;->clearFocus()V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method
