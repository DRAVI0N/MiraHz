.class public abstract Lw0/v;
.super Lj1/a;
.source ""


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field public final b:Lw0/q;

.field public final c:I

.field public d:Lw0/x;

.field public e:Lw0/f;

.field public f:Z


# direct methods
.method public constructor <init>(Lw0/q;I)V
    .locals 1

    invoke-direct {p0}, Lj1/a;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lw0/v;->d:Lw0/x;

    iput-object v0, p0, Lw0/v;->e:Lw0/f;

    iput-object p1, p0, Lw0/v;->b:Lw0/q;

    iput p2, p0, Lw0/v;->c:I

    return-void
.end method

.method public static k(IJ)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "android:switcher:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 1

    check-cast p3, Lw0/f;

    iget-object p1, p0, Lw0/v;->d:Lw0/x;

    if-nez p1, :cond_0

    iget-object p1, p0, Lw0/v;->b:Lw0/q;

    .line 1
    new-instance p2, Lw0/a;

    invoke-direct {p2, p1}, Lw0/a;-><init>(Lw0/q;)V

    .line 2
    iput-object p2, p0, Lw0/v;->d:Lw0/x;

    :cond_0
    iget-object p1, p0, Lw0/v;->d:Lw0/x;

    check-cast p1, Lw0/a;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    iget-object p2, p3, Lw0/f;->v:Lw0/q;

    if-eqz p2, :cond_2

    iget-object v0, p1, Lw0/a;->q:Lw0/q;

    if-ne p2, v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cannot detach Fragment attached to a different FragmentManager. Fragment "

    invoke-static {p1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Lw0/f;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is already attached to a FragmentManager."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 4
    :cond_2
    :goto_0
    new-instance p2, Lw0/x$a;

    const/4 v0, 0x6

    invoke-direct {p2, v0, p3}, Lw0/x$a;-><init>(ILw0/f;)V

    invoke-virtual {p1, p2}, Lw0/x;->b(Lw0/x$a;)V

    .line 5
    iget-object p1, p0, Lw0/v;->e:Lw0/f;

    invoke-virtual {p3, p1}, Lw0/f;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    iput-object p1, p0, Lw0/v;->e:Lw0/f;

    :cond_3
    return-void
.end method

.method public b(Landroid/view/ViewGroup;)V
    .locals 2

    iget-object p1, p0, Lw0/v;->d:Lw0/x;

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lw0/v;->f:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p0, Lw0/v;->f:Z

    invoke-virtual {p1}, Lw0/x;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v1, p0, Lw0/v;->f:Z

    goto :goto_0

    :catchall_0
    move-exception p1

    iput-boolean v1, p0, Lw0/v;->f:Z

    throw p1

    :cond_0
    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lw0/v;->d:Lw0/x;

    :cond_1
    return-void
.end method

.method public e(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 5

    iget-object v0, p0, Lw0/v;->d:Lw0/x;

    if-nez v0, :cond_0

    iget-object v0, p0, Lw0/v;->b:Lw0/q;

    .line 1
    new-instance v1, Lw0/a;

    invoke-direct {v1, v0}, Lw0/a;-><init>(Lw0/q;)V

    .line 2
    iput-object v1, p0, Lw0/v;->d:Lw0/x;

    :cond_0
    int-to-long v0, p2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I

    move-result v2

    invoke-static {v2, v0, v1}, Lw0/v;->k(IJ)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lw0/v;->b:Lw0/q;

    invoke-virtual {v3, v2}, Lw0/q;->F(Ljava/lang/String;)Lw0/f;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    iget-object p1, p0, Lw0/v;->d:Lw0/x;

    .line 3
    new-instance p2, Lw0/x$a;

    const/4 v0, 0x7

    invoke-direct {p2, v0, v2}, Lw0/x$a;-><init>(ILw0/f;)V

    invoke-virtual {p1, p2}, Lw0/x;->b(Lw0/x$a;)V

    goto :goto_1

    :cond_1
    if-nez p2, :cond_2

    .line 4
    new-instance p2, Ll3/b;

    invoke-direct {p2}, Ll3/b;-><init>()V

    goto :goto_0

    :cond_2
    new-instance p2, Ll3/c;

    invoke-direct {p2}, Ll3/c;-><init>()V

    :goto_0
    move-object v2, p2

    .line 5
    iget-object p2, p0, Lw0/v;->d:Lw0/x;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I

    move-result p1

    invoke-static {p1, v0, v1}, Lw0/v;->k(IJ)Ljava/lang/String;

    move-result-object p1

    .line 6
    invoke-virtual {p2, v4, v2, p1, v3}, Lw0/x;->d(ILw0/f;Ljava/lang/String;I)V

    .line 7
    :goto_1
    iget-object p1, p0, Lw0/v;->e:Lw0/f;

    if-eq v2, p1, :cond_4

    const/4 p1, 0x0

    invoke-virtual {v2, p1}, Lw0/f;->Z(Z)V

    iget p2, p0, Lw0/v;->c:I

    if-ne p2, v3, :cond_3

    iget-object p0, p0, Lw0/v;->d:Lw0/x;

    sget-object p1, Landroidx/lifecycle/c$c;->g:Landroidx/lifecycle/c$c;

    invoke-virtual {p0, v2, p1}, Lw0/x;->f(Lw0/f;Landroidx/lifecycle/c$c;)Lw0/x;

    goto :goto_2

    :cond_3
    invoke-virtual {v2, p1}, Lw0/f;->c0(Z)V

    :cond_4
    :goto_2
    return-object v2
.end method

.method public f(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    check-cast p2, Lw0/f;

    .line 1
    iget-object p0, p2, Lw0/f;->I:Landroid/view/View;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public g(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V
    .locals 0

    return-void
.end method

.method public h()Landroid/os/Parcelable;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public i(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 2

    check-cast p3, Lw0/f;

    iget-object p1, p0, Lw0/v;->e:Lw0/f;

    if-eq p3, p1, :cond_5

    const/4 p2, 0x1

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lw0/f;->Z(Z)V

    iget p1, p0, Lw0/v;->c:I

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lw0/v;->d:Lw0/x;

    if-nez p1, :cond_0

    iget-object p1, p0, Lw0/v;->b:Lw0/q;

    .line 1
    new-instance v0, Lw0/a;

    invoke-direct {v0, p1}, Lw0/a;-><init>(Lw0/q;)V

    .line 2
    iput-object v0, p0, Lw0/v;->d:Lw0/x;

    :cond_0
    iget-object p1, p0, Lw0/v;->d:Lw0/x;

    iget-object v0, p0, Lw0/v;->e:Lw0/f;

    sget-object v1, Landroidx/lifecycle/c$c;->g:Landroidx/lifecycle/c$c;

    invoke-virtual {p1, v0, v1}, Lw0/x;->f(Lw0/f;Landroidx/lifecycle/c$c;)Lw0/x;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lw0/v;->e:Lw0/f;

    invoke-virtual {p1, v0}, Lw0/f;->c0(Z)V

    :cond_2
    :goto_0
    invoke-virtual {p3, p2}, Lw0/f;->Z(Z)V

    iget p1, p0, Lw0/v;->c:I

    if-ne p1, p2, :cond_4

    iget-object p1, p0, Lw0/v;->d:Lw0/x;

    if-nez p1, :cond_3

    iget-object p1, p0, Lw0/v;->b:Lw0/q;

    .line 3
    new-instance p2, Lw0/a;

    invoke-direct {p2, p1}, Lw0/a;-><init>(Lw0/q;)V

    .line 4
    iput-object p2, p0, Lw0/v;->d:Lw0/x;

    :cond_3
    iget-object p1, p0, Lw0/v;->d:Lw0/x;

    sget-object p2, Landroidx/lifecycle/c$c;->h:Landroidx/lifecycle/c$c;

    invoke-virtual {p1, p3, p2}, Lw0/x;->f(Lw0/f;Landroidx/lifecycle/c$c;)Lw0/x;

    goto :goto_1

    :cond_4
    invoke-virtual {p3, p2}, Lw0/f;->c0(Z)V

    :goto_1
    iput-object p3, p0, Lw0/v;->e:Lw0/f;

    :cond_5
    return-void
.end method

.method public j(Landroid/view/ViewGroup;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ViewPager with adapter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " requires a view id"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
