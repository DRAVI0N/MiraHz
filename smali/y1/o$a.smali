.class public Ly1/o$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ly1/o;->E(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Ly1/o;


# direct methods
.method public constructor <init>(Ly1/o;)V
    .locals 0

    iput-object p1, p0, Ly1/o$a;->d:Ly1/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Ly1/o$a;->d:Ly1/o;

    .line 1
    iget-object p1, p1, Ly1/o;->o0:Ljava/util/LinkedHashSet;

    .line 2
    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ly1/q;

    iget-object v1, p0, Ly1/o$a;->d:Ly1/o;

    .line 3
    iget-object v1, v1, Ly1/o;->t0:Ly1/d;

    invoke-interface {v1}, Ly1/d;->a()Ljava/lang/Object;

    move-result-object v1

    .line 4
    invoke-interface {v0, v1}, Ly1/q;->a(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ly1/o$a;->d:Ly1/o;

    const/4 p1, 0x0

    .line 5
    invoke-virtual {p0, p1, p1}, Lw0/d;->e0(ZZ)V

    return-void
.end method
