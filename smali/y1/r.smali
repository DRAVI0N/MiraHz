.class public final Ly1/r;
.super Ly1/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Ljava/lang/Object;",
        ">",
        "Ly1/x<",
        "TS;>;"
    }
.end annotation


# instance fields
.field public Z:I

.field public a0:Ly1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ly1/d<",
            "TS;>;"
        }
    .end annotation
.end field

.field public b0:Ly1/a;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ly1/x;-><init>()V

    return-void
.end method


# virtual methods
.method public D(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Lw0/f;->D(Landroid/os/Bundle;)V

    if-nez p1, :cond_0

    .line 1
    iget-object p1, p0, Lw0/f;->j:Landroid/os/Bundle;

    :cond_0
    const-string v0, "THEME_RES_ID_KEY"

    .line 2
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ly1/r;->Z:I

    const-string v0, "DATE_SELECTOR_KEY"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Ly1/d;

    iput-object v0, p0, Ly1/r;->a0:Ly1/d;

    const-string v0, "CALENDAR_CONSTRAINTS_KEY"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Ly1/a;

    iput-object p1, p0, Ly1/r;->b0:Ly1/a;

    return-void
.end method

.method public E(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 9

    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Ly1/r;->Z:I

    invoke-direct {v0, v1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1, v0}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    iget-object v3, p0, Ly1/r;->a0:Ly1/d;

    iget-object v7, p0, Ly1/r;->b0:Ly1/a;

    new-instance v8, Ly1/r$a;

    invoke-direct {v8, p0}, Ly1/r$a;-><init>(Ly1/r;)V

    move-object v5, p2

    move-object v6, p3

    invoke-interface/range {v3 .. v8}, Ly1/d;->d(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;Ly1/a;Ly1/w;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public K(Landroid/os/Bundle;)V
    .locals 2

    iget v0, p0, Ly1/r;->Z:I

    const-string v1, "THEME_RES_ID_KEY"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Ly1/r;->a0:Ly1/d;

    const-string v1, "DATE_SELECTOR_KEY"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    iget-object p0, p0, Ly1/r;->b0:Ly1/a;

    const-string v0, "CALENDAR_CONSTRAINTS_KEY"

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-void
.end method
