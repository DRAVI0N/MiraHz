.class public Ly1/r$a;
.super Ly1/w;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ly1/r;->E(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ly1/w<",
        "TS;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ly1/r;


# direct methods
.method public constructor <init>(Ly1/r;)V
    .locals 0

    iput-object p1, p0, Ly1/r$a;->a:Ly1/r;

    invoke-direct {p0}, Ly1/w;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;)V"
        }
    .end annotation

    iget-object p0, p0, Ly1/r$a;->a:Ly1/r;

    iget-object p0, p0, Ly1/x;->Y:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ly1/w;

    invoke-virtual {v0, p1}, Ly1/w;->a(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method
