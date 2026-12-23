.class public final Lcom/rrs/dravion/views/TabActivity$b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/views/TabActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lcom/rrs/dravion/views/TabActivity;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/views/TabActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/rrs/dravion/views/TabActivity$b;->d:Lcom/rrs/dravion/views/TabActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 1

    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity$b;->d:Lcom/rrs/dravion/views/TabActivity;
    invoke-virtual {v0}, Lcom/rrs/dravion/views/TabActivity;->y()Ls/e;
    move-result-object v0
    iget-object v0, v0, Ls/e;->a:Ljava/lang/Object;
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v0, p0, Lcom/rrs/dravion/views/TabActivity$b;->d:Lcom/rrs/dravion/views/TabActivity;
    const/4 v1, 0x1
    iput-boolean v1, v0, Lcom/rrs/dravion/views/TabActivity;->u:Z
    invoke-static {v0}, Lcom/rrs/dravion/views/TabActivity;->v(Lcom/rrs/dravion/views/TabActivity;)V
    return-void
.end method
