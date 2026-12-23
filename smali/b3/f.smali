.class public final Lb3/f;
.super Lj1/a;
.source ""


# instance fields
.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ld3/c;",
            ">;"
        }
    .end annotation
.end field

.field public final c:I

.field public final d:Lz3/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/l<",
            "Ljava/lang/Boolean;",
            "Lq3/e;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lz3/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/a<",
            "Lq3/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;ILz3/l;Lz3/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ld3/c;",
            ">;I",
            "Lz3/l<",
            "-",
            "Ljava/lang/Boolean;",
            "Lq3/e;",
            ">;",
            "Lz3/a<",
            "Lq3/e;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lj1/a;-><init>()V

    iput-object p1, p0, Lb3/f;->b:Ljava/util/List;

    iput p2, p0, Lb3/f;->c:I

    iput-object p3, p0, Lb3/f;->d:Lz3/l;

    iput-object p4, p0, Lb3/f;->e:Lz3/a;

    return-void
.end method


# virtual methods
.method public a(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    const-string p0, "object"

    invoke-static {p3, p0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public c()I
    .locals 0

    iget-object p0, p0, Lb3/f;->b:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public e(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 9

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0098

    const/4 v2, 0x0

    .line 1
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09007a

    .line 2
    invoke-static {v0, v1}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    if-eqz v3, :cond_2

    const v1, 0x7f09007b

    invoke-static {v0, v1}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    if-eqz v4, :cond_2

    const v1, 0x7f0900a0

    invoke-static {v0, v1}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_2

    const v1, 0x7f0900c4

    invoke-static {v0, v1}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/button/MaterialButton;

    if-eqz v6, :cond_2

    const v1, 0x7f0900ec

    invoke-static {v0, v1}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ImageView;

    if-eqz v7, :cond_2

    const v1, 0x7f0901e5

    invoke-static {v0, v1}, Lg/a;->c(Landroid/view/View;I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :cond_2

    check-cast v0, Landroid/widget/ScrollView;

    .line 3
    iget-object v1, p0, Lb3/f;->b:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ld3/c;

    iget v1, p0, Lb3/f;->c:I

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 4
    iget v1, p2, Ld3/c;->c:I

    .line 5
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 6
    iget-object v1, p2, Ld3/c;->a:Ljava/lang/String;

    .line 7
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    iget-object v1, p2, Ld3/c;->b:Ljava/lang/CharSequence;

    .line 9
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    iget-object v1, p2, Ld3/c;->e:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 11
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 12
    iget-object v1, p2, Ld3/c;->e:Ljava/lang/String;

    .line 13
    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Lb3/e;

    invoke-direct {v1, p0}, Lb3/e;-><init>(Lb3/f;)V

    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    new-instance v1, Lb3/d;

    invoke-direct {v1, p0}, Lb3/d;-><init>(Lb3/f;)V

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 14
    :cond_0
    iget-object p0, p2, Ld3/c;->d:Ljava/lang/Integer;

    if-eqz p0, :cond_1

    .line 15
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 16
    iget-object p2, p2, Ld3/c;->d:Ljava/lang/Integer;

    .line 17
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    sget-object v1, Lc0/a;->a:Ljava/lang/Object;

    .line 18
    invoke-static {p0, p2}, Lc0/a$b;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 19
    invoke-virtual {v7, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string p0, "binding.root"

    invoke-static {v0, p0}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 20
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Missing required view with ID: "

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public f(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "o"

    invoke-static {p2, p0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    if-ne p2, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
