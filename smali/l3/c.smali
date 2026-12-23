.class public final Ll3/c;
.super Lw0/f;
.source ""


# static fields
.field public static final synthetic b0:I


# instance fields
.field public final Y:Lq3/a;

.field public Z:Lb3/b;

.field public a0:Landroidx/appcompat/widget/m;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lw0/f;-><init>()V

    const-class v0, Li3/b;

    invoke-static {v0}, La4/k;->a(Ljava/lang/Class;)Le4/b;

    move-result-object v0

    new-instance v1, Ll3/c$a;

    invoke-direct {v1, p0}, Ll3/c$a;-><init>(Lw0/f;)V

    new-instance v2, Ll3/c$b;

    invoke-direct {v2, p0}, Ll3/c$b;-><init>(Lw0/f;)V

    invoke-static {p0, v0, v1, v2}, Lw0/d0;->a(Lw0/f;Le4/b;Lz3/a;Lz3/a;)Lq3/a;

    move-result-object v0

    iput-object v0, p0, Ll3/c;->Y:Lq3/a;

    return-void
.end method


# virtual methods
.method public E(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lw0/f;->n()Landroid/view/LayoutInflater;

    move-result-object p1

    const p3, 0x7f0c0035

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0900da

    .line 2
    invoke-static {p1, p2}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/GridView;

    if-eqz p3, :cond_0

    new-instance p2, Landroidx/appcompat/widget/m;

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1, p3}, Landroidx/appcompat/widget/m;-><init>(Landroid/widget/FrameLayout;Landroid/widget/GridView;)V

    .line 3
    iput-object p2, p0, Ll3/c;->a0:Landroidx/appcompat/widget/m;

    .line 4
    new-instance p1, Lb3/b;

    invoke-direct {p1}, Lb3/b;-><init>()V

    iput-object p1, p0, Ll3/c;->Z:Lb3/b;

    invoke-virtual {p0}, Ll3/c;->e0()Landroidx/appcompat/widget/m;

    move-result-object p1

    iget-object p1, p1, Landroidx/appcompat/widget/m;->c:Ljava/lang/Object;

    check-cast p1, Landroid/widget/GridView;

    iget-object p2, p0, Ll3/c;->Z:Lb3/b;

    invoke-virtual {p1, p2}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p0}, Ll3/c;->e0()Landroidx/appcompat/widget/m;

    move-result-object p1

    iget-object p1, p1, Landroidx/appcompat/widget/m;->c:Ljava/lang/Object;

    check-cast p1, Landroid/widget/GridView;

    new-instance p2, Lk3/a;

    invoke-direct {p2, p0}, Lk3/a;-><init>(Ll3/c;)V

    invoke-virtual {p1, p2}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 5
    invoke-virtual {p0}, Ll3/c;->f0()Li3/b;

    move-result-object p1

    .line 6
    iget-object p1, p1, Li3/b;->e:Lz0/k;

    .line 7
    invoke-virtual {p0}, Lw0/f;->v()Lz0/h;

    move-result-object p2

    new-instance p3, Lk3/d;

    invoke-direct {p3, p0}, Lk3/d;-><init>(Ll3/c;)V

    invoke-virtual {p1, p2, p3}, Landroidx/lifecycle/LiveData;->e(Lz0/h;Lz0/l;)V

    invoke-virtual {p0}, Ll3/c;->e0()Landroidx/appcompat/widget/m;

    move-result-object p0

    iget p1, p0, Landroidx/appcompat/widget/m;->a:I

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 8
    :pswitch_0
    iget-object p0, p0, Landroidx/appcompat/widget/m;->b:Ljava/lang/Object;

    check-cast p0, Landroid/widget/FrameLayout;

    goto :goto_1

    .line 9
    :goto_0
    iget-object p0, p0, Landroidx/appcompat/widget/m;->b:Ljava/lang/Object;

    check-cast p0, Landroid/widget/FrameLayout;

    :goto_1
    const-string p1, "binding.root"

    .line 10
    invoke-static {p0, p1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 11
    :cond_0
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

.method public J()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lw0/f;->G:Z

    .line 2
    invoke-virtual {p0}, Ll3/c;->f0()Li3/b;

    move-result-object p0

    invoke-virtual {p0}, Li3/b;->c()V

    return-void
.end method

.method public final e0()Landroidx/appcompat/widget/m;
    .locals 0

    iget-object p0, p0, Ll3/c;->a0:Landroidx/appcompat/widget/m;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "binding"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final f0()Li3/b;
    .locals 0

    iget-object p0, p0, Ll3/c;->Y:Lq3/a;

    invoke-interface {p0}, Lq3/a;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Li3/b;

    return-object p0
.end method
