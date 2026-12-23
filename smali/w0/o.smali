.class public Lw0/o;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/LayoutInflater$Factory2;


# instance fields
.field public final d:Lw0/q;


# direct methods
.method public constructor <init>(Lw0/q;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw0/o;->d:Lw0/q;

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 10

    const-class v0, Lw0/k;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p1, Lw0/k;

    iget-object p0, p0, Lw0/o;->d:Lw0/q;

    invoke-direct {p1, p3, p4, p0}, Lw0/k;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lw0/q;)V

    return-object p1

    :cond_0
    const-string v0, "fragment"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_1

    return-object v1

    :cond_1
    const-string p2, "class"

    invoke-interface {p4, v1, p2}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget-object v2, Lv0/a;->a:[I

    invoke-virtual {p3, p4, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v2

    const/4 v3, 0x0

    if-nez p2, :cond_2

    invoke-virtual {v2, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_2
    const/4 v4, 0x1

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    const/4 v7, 0x2

    invoke-virtual {v2, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz p2, :cond_12

    invoke-virtual {p3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    sget-object v9, Lw0/m;->a:Lr/h;

    .line 1
    :try_start_0
    invoke-static {v2, p2}, Lw0/m;->b(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v9, Lw0/f;

    invoke-virtual {v9, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move v2, v3

    :goto_0
    if-nez v2, :cond_3

    goto/16 :goto_5

    :cond_3
    if-eqz p1, :cond_4

    .line 2
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    goto :goto_1

    :cond_4
    move v2, v3

    :goto_1
    if-ne v2, v5, :cond_6

    if-ne v6, v5, :cond_6

    if-eqz v8, :cond_5

    goto :goto_2

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p4}, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": Must specify unique android:id, android:tag, or have a parent with an id for "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_2
    if-eq v6, v5, :cond_7

    iget-object v1, p0, Lw0/o;->d:Lw0/q;

    invoke-virtual {v1, v6}, Lw0/q;->E(I)Lw0/f;

    move-result-object v1

    :cond_7
    if-nez v1, :cond_8

    if-eqz v8, :cond_8

    iget-object v1, p0, Lw0/o;->d:Lw0/q;

    invoke-virtual {v1, v8}, Lw0/q;->F(Ljava/lang/String;)Lw0/f;

    move-result-object v1

    :cond_8
    if-nez v1, :cond_9

    if-eq v2, v5, :cond_9

    iget-object v1, p0, Lw0/o;->d:Lw0/q;

    invoke-virtual {v1, v2}, Lw0/q;->E(I)Lw0/f;

    move-result-object v1

    :cond_9
    const-string v5, "Fragment "

    const-string v9, "FragmentManager"

    if-nez v1, :cond_b

    iget-object v1, p0, Lw0/o;->d:Lw0/q;

    invoke-virtual {v1}, Lw0/q;->H()Lw0/m;

    move-result-object v1

    invoke-virtual {p3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p3

    invoke-virtual {v1, p3, p2}, Lw0/m;->a(Ljava/lang/ClassLoader;Ljava/lang/String;)Lw0/f;

    move-result-object v1

    iput-boolean v4, v1, Lw0/f;->q:Z

    if-eqz v6, :cond_a

    move p3, v6

    goto :goto_3

    :cond_a
    move p3, v2

    :goto_3
    iput p3, v1, Lw0/f;->z:I

    iput v2, v1, Lw0/f;->A:I

    iput-object v8, v1, Lw0/f;->B:Ljava/lang/String;

    iput-boolean v4, v1, Lw0/f;->r:Z

    iget-object p3, p0, Lw0/o;->d:Lw0/q;

    iput-object p3, v1, Lw0/f;->v:Lw0/q;

    .line 3
    iget-object p3, p3, Lw0/q;->p:Lw0/n;

    .line 4
    iput-object p3, v1, Lw0/f;->w:Lw0/n;

    .line 5
    iget-object p3, p3, Lw0/n;->e:Landroid/content/Context;

    .line 6
    iget-object v2, v1, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v1, p3, p4, v2}, Lw0/f;->I(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/os/Bundle;)V

    iget-object p3, p0, Lw0/o;->d:Lw0/q;

    invoke-virtual {p3, v1}, Lw0/q;->a(Lw0/f;)Landroidx/fragment/app/k;

    move-result-object p3

    invoke-static {v7}, Lw0/q;->K(I)Z

    move-result p4

    if-eqz p4, :cond_c

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " has been inflated via the <fragment> tag: id=0x"

    goto :goto_4

    :cond_b
    iget-boolean p3, v1, Lw0/f;->r:Z

    if-nez p3, :cond_11

    iput-boolean v4, v1, Lw0/f;->r:Z

    iget-object p3, p0, Lw0/o;->d:Lw0/q;

    iput-object p3, v1, Lw0/f;->v:Lw0/q;

    .line 7
    iget-object p3, p3, Lw0/q;->p:Lw0/n;

    .line 8
    iput-object p3, v1, Lw0/f;->w:Lw0/n;

    .line 9
    iget-object p3, p3, Lw0/n;->e:Landroid/content/Context;

    .line 10
    iget-object v2, v1, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v1, p3, p4, v2}, Lw0/f;->I(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/os/Bundle;)V

    iget-object p3, p0, Lw0/o;->d:Lw0/q;

    invoke-virtual {p3, v1}, Lw0/q;->f(Lw0/f;)Landroidx/fragment/app/k;

    move-result-object p3

    invoke-static {v7}, Lw0/q;->K(I)Z

    move-result p4

    if-eqz p4, :cond_c

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Retained Fragment "

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " has been re-attached via the <fragment> tag: id=0x"

    :goto_4
    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {v9, p4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    check-cast p1, Landroid/view/ViewGroup;

    sget-object p4, Lx0/b;->a:Lx0/b;

    .line 11
    invoke-static {v1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p4, Lx0/c;

    invoke-direct {p4, v1, p1, v3}, Lx0/c;-><init>(Lw0/f;Landroid/view/ViewGroup;I)V

    sget-object v0, Lx0/b;->a:Lx0/b;

    invoke-static {p4}, Lx0/b;->c(Lx0/h;)V

    invoke-static {v1}, Lx0/b;->a(Lw0/f;)Lx0/b$c;

    move-result-object v0

    .line 12
    iget-object v2, v0, Lx0/b$c;->a:Ljava/util/Set;

    .line 13
    sget-object v3, Lx0/b$a;->g:Lx0/b$a;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lx0/c;

    invoke-static {v0, v2, v3}, Lx0/b;->f(Lx0/b$c;Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-static {v0, p4}, Lx0/b;->b(Lx0/b$c;Lx0/h;)V

    .line 14
    :cond_d
    iput-object p1, v1, Lw0/f;->H:Landroid/view/ViewGroup;

    invoke-virtual {p3}, Landroidx/fragment/app/k;->k()V

    invoke-virtual {p3}, Landroidx/fragment/app/k;->j()V

    iget-object p1, v1, Lw0/f;->I:Landroid/view/View;

    if-eqz p1, :cond_10

    if-eqz v6, :cond_e

    invoke-virtual {p1, v6}, Landroid/view/View;->setId(I)V

    :cond_e
    iget-object p1, v1, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_f

    iget-object p1, v1, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {p1, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_f
    iget-object p1, v1, Lw0/f;->I:Landroid/view/View;

    new-instance p2, Lw0/o$a;

    invoke-direct {p2, p0, p3}, Lw0/o$a;-><init>(Lw0/o;Landroidx/fragment/app/k;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p0, v1, Lw0/f;->I:Landroid/view/View;

    return-object p0

    :cond_10
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, " did not create a view."

    invoke-static {v5, p2, p1}, Ls/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_11
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p4}, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": Duplicate id 0x"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", tag "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", or parent id 0x"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " with another fragment for "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_12
    :goto_5
    return-object v1
.end method

.method public onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Lw0/o;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method
