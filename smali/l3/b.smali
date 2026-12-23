.class public final Ll3/b;
.super Lw0/f;
.source ""


# static fields
.field public static final synthetic b0:I


# instance fields
.field public Y:Landroidx/appcompat/widget/m;

.field public final Z:Lq3/a;

.field public a0:Lb3/a;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lw0/f;-><init>()V

    new-instance v0, Ll3/b$b;

    invoke-direct {v0, p0}, Ll3/b$b;-><init>(Ll3/b;)V

    const-class v1, Li3/a;

    invoke-static {v1}, La4/k;->a(Ljava/lang/Class;)Le4/b;

    move-result-object v1

    new-instance v2, Ll3/b$a;

    invoke-direct {v2, p0}, Ll3/b$a;-><init>(Lw0/f;)V

    invoke-static {p0, v1, v2, v0}, Lw0/d0;->a(Lw0/f;Le4/b;Lz3/a;Lz3/a;)Lq3/a;

    move-result-object v0

    iput-object v0, p0, Ll3/b;->Z:Lq3/a;

    return-void
.end method


# virtual methods
.method public E(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lw0/f;->n()Landroid/view/LayoutInflater;

    move-result-object p1

    const p3, 0x7f0c0021

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090055

    .line 2
    invoke-static {p1, p2}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ListView;

    if-eqz p3, :cond_3

    new-instance p2, Landroidx/appcompat/widget/m;

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1, p3}, Landroidx/appcompat/widget/m;-><init>(Landroid/widget/FrameLayout;Landroid/widget/ListView;)V

    .line 3
    iput-object p2, p0, Ll3/b;->Y:Landroidx/appcompat/widget/m;

    .line 4
    new-instance p1, Lb3/a;

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object p2

    const-string p3, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {p2, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p2, Landroid/app/Activity;

    const/4 p3, 0x2

    invoke-direct {p1, p2, v0, p3}, Lb3/a;-><init>(Landroid/app/Activity;ZI)V

    iput-object p1, p0, Ll3/b;->a0:Lb3/a;

    iget-object p2, p0, Ll3/b;->Y:Landroidx/appcompat/widget/m;

    const-string p3, "binding"

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    iget-object p2, p2, Landroidx/appcompat/widget/m;->c:Ljava/lang/Object;

    check-cast p2, Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Ll3/b;->Y:Landroidx/appcompat/widget/m;

    if-eqz p1, :cond_1

    iget-object p1, p1, Landroidx/appcompat/widget/m;->c:Ljava/lang/Object;

    check-cast p1, Landroid/widget/ListView;

    new-instance p2, Lk3/a;

    invoke-direct {p2, p0}, Lk3/a;-><init>(Ll3/b;)V

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 5
    invoke-virtual {p0}, Ll3/b;->e0()Li3/a;

    move-result-object p1

    .line 6
    iget-object p1, p1, Li3/a;->f:Lz0/k;

    .line 7
    invoke-virtual {p0}, Lw0/f;->v()Lz0/h;

    move-result-object p2

    new-instance v2, Ll3/a;

    invoke-direct {v2, p0, v0}, Ll3/a;-><init>(Ll3/b;I)V

    invoke-virtual {p1, p2, v2}, Landroidx/lifecycle/LiveData;->e(Lz0/h;Lz0/l;)V

    invoke-virtual {p0}, Ll3/b;->e0()Li3/a;

    move-result-object p1

    .line 8
    iget-object p1, p1, Li3/a;->g:Lz0/k;

    .line 9
    invoke-virtual {p0}, Lw0/f;->v()Lz0/h;

    move-result-object p2

    new-instance v0, Ll3/a;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2}, Ll3/a;-><init>(Ll3/b;I)V

    invoke-virtual {p1, p2, v0}, Landroidx/lifecycle/LiveData;->e(Lz0/h;Lz0/l;)V

    iget-object p0, p0, Ll3/b;->Y:Landroidx/appcompat/widget/m;

    if-eqz p0, :cond_0

    iget p1, p0, Landroidx/appcompat/widget/m;->a:I

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 10
    :pswitch_0
    iget-object p0, p0, Landroidx/appcompat/widget/m;->b:Ljava/lang/Object;

    check-cast p0, Landroid/widget/FrameLayout;

    goto :goto_1

    .line 11
    :goto_0
    iget-object p0, p0, Landroidx/appcompat/widget/m;->b:Ljava/lang/Object;

    check-cast p0, Landroid/widget/FrameLayout;

    :goto_1
    const-string p1, "binding.root"

    .line 12
    invoke-static {p0, p1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_0
    invoke-static {p3}, Lx/d;->g(Ljava/lang/String;)V

    throw v1

    .line 13
    :cond_1
    invoke-static {p3}, Lx/d;->g(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {p3}, Lx/d;->g(Ljava/lang/String;)V

    throw v1

    .line 14
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Missing required view with ID: "

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public N(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    # Dravion: install the custom app grid into this fragment view.
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionAppList;->install(Ljava/lang/Object;Landroid/view/View;)V

    const-string p2, "view"

    invoke-static {p1, p2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll3/b;->e0()Li3/a;

    move-result-object p0

    invoke-virtual {p0}, Li3/a;->d()V

    return-void
.end method

.method public final e0()Li3/a;
    .locals 0

    iget-object p0, p0, Ll3/b;->Z:Lq3/a;

    invoke-interface {p0}, Lq3/a;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Li3/a;

    return-object p0
.end method
