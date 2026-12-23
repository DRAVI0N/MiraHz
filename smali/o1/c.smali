.class public Lo1/c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ll0/m;


# instance fields
.field public final synthetic a:Lcom/google/android/material/appbar/CollapsingToolbarLayout;


# direct methods
.method public constructor <init>(Lcom/google/android/material/appbar/CollapsingToolbarLayout;)V
    .locals 0

    iput-object p1, p0, Lo1/c;->a:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ll0/a0;)Ll0/a0;
    .locals 1

    iget-object p0, p0, Lo1/c;->a:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1
    sget-object p1, Ll0/u;->a:Ljava/util/WeakHashMap;

    .line 2
    invoke-static {p0}, Ll0/u$d;->b(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_0

    move-object p1, p2

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 3
    :goto_0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->B:Ll0/a0;

    .line 4
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 5
    iput-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->B:Ll0/a0;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->requestLayout()V

    :cond_1
    invoke-virtual {p2}, Ll0/a0;->a()Ll0/a0;

    move-result-object p0

    return-object p0
.end method
