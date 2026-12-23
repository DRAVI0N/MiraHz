.class public abstract Landroidx/preference/b;
.super Lw0/f;
.source ""

# interfaces
.implements Landroidx/preference/e$c;
.implements Landroidx/preference/e$a;
.implements Landroidx/preference/e$b;
.implements Landroidx/preference/DialogPreference$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/preference/b$c;,
        Landroidx/preference/b$d;,
        Landroidx/preference/b$f;,
        Landroidx/preference/b$e;
    }
.end annotation


# instance fields
.field public final Y:Landroidx/preference/b$c;

.field public Z:Landroidx/preference/e;

.field public a0:Landroidx/recyclerview/widget/RecyclerView;

.field public b0:Z

.field public c0:Z

.field public d0:I

.field public e0:Landroid/os/Handler;

.field public final f0:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lw0/f;-><init>()V

    new-instance v0, Landroidx/preference/b$c;

    invoke-direct {v0, p0}, Landroidx/preference/b$c;-><init>(Landroidx/preference/b;)V

    iput-object v0, p0, Landroidx/preference/b;->Y:Landroidx/preference/b$c;

    const v0, 0x7f0c007b

    iput v0, p0, Landroidx/preference/b;->d0:I

    new-instance v0, Landroidx/preference/b$a;

    invoke-direct {v0, p0}, Landroidx/preference/b$a;-><init>(Landroidx/preference/b;)V

    iput-object v0, p0, Landroidx/preference/b;->e0:Landroid/os/Handler;

    new-instance v0, Landroidx/preference/b$b;

    invoke-direct {v0, p0}, Landroidx/preference/b$b;-><init>(Landroidx/preference/b;)V

    iput-object v0, p0, Landroidx/preference/b;->f0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public D(Landroid/os/Bundle;)V
    .locals 4

    invoke-super {p0, p1}, Lw0/f;->D(Landroid/os/Bundle;)V

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Lw0/f;->g()Lw0/i;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x7f0402f3

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    if-nez v0, :cond_0

    const v0, 0x7f110121

    :cond_0
    invoke-virtual {p0}, Lw0/f;->g()Lw0/i;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    new-instance v0, Landroidx/preference/e;

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/preference/e;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    .line 1
    iput-object p0, v0, Landroidx/preference/e;->j:Landroidx/preference/e$b;

    .line 2
    iget-object v0, p0, Lw0/f;->j:Landroid/os/Bundle;

    if-eqz v0, :cond_1

    const-string v1, "androidx.preference.PreferenceFragmentCompat.PREFERENCE_ROOT"

    .line 3
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, p1, v0}, Landroidx/preference/b;->e0(Landroid/os/Bundle;Ljava/lang/String;)V

    return-void
.end method

.method public E(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 8

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object p3

    sget-object v0, Lb1/h;->h:[I

    const/4 v1, 0x0

    const v2, 0x7f0402ed

    const/4 v3, 0x0

    invoke-virtual {p3, v1, v0, v2, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p3

    iget v0, p0, Landroidx/preference/b;->d0:I

    invoke-virtual {p3, v3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Landroidx/preference/b;->d0:I

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v4, -0x1

    invoke-virtual {p3, v2, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    const/4 v5, 0x3

    invoke-virtual {p3, v5, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    invoke-virtual {p3}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iget p3, p0, Landroidx/preference/b;->d0:I

    invoke-virtual {p1, p3, p2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    const p3, 0x102003f

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    instance-of v6, p3, Landroid/view/ViewGroup;

    if-eqz v6, :cond_4

    check-cast p3, Landroid/view/ViewGroup;

    .line 1
    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const-string v7, "android.hardware.type.automotive"

    invoke-virtual {v6, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    const v6, 0x7f090172

    invoke-virtual {p3, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    const v6, 0x7f0c007d

    invoke-virtual {p1, v6, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    .line 3
    invoke-direct {p1, v0, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(IZ)V

    .line 4
    invoke-virtual {v6, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$m;)V

    new-instance p1, Lb1/f;

    invoke-direct {p1, v6}, Lb1/f;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v6, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAccessibilityDelegateCompat(Landroidx/recyclerview/widget/y;)V

    .line 5
    :goto_0
    iput-object v6, p0, Landroidx/preference/b;->a0:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p1, p0, Landroidx/preference/b;->Y:Landroidx/preference/b$c;

    invoke-virtual {v6, p1}, Landroidx/recyclerview/widget/RecyclerView;->g(Landroidx/recyclerview/widget/RecyclerView$l;)V

    .line 6
    iget-object p1, p0, Landroidx/preference/b;->Y:Landroidx/preference/b$c;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v1, :cond_1

    .line 7
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    :cond_1
    iput v3, p1, Landroidx/preference/b$c;->b:I

    iput-object v1, p1, Landroidx/preference/b$c;->a:Landroid/graphics/drawable/Drawable;

    iget-object p1, p1, Landroidx/preference/b$c;->d:Landroidx/preference/b;

    iget-object p1, p1, Landroidx/preference/b;->a0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->O()V

    if-eq v2, v4, :cond_2

    .line 8
    iget-object p1, p0, Landroidx/preference/b;->Y:Landroidx/preference/b$c;

    .line 9
    iput v2, p1, Landroidx/preference/b$c;->b:I

    iget-object p1, p1, Landroidx/preference/b$c;->d:Landroidx/preference/b;

    iget-object p1, p1, Landroidx/preference/b;->a0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->O()V

    .line 10
    :cond_2
    iget-object p1, p0, Landroidx/preference/b;->Y:Landroidx/preference/b$c;

    .line 11
    iput-boolean v5, p1, Landroidx/preference/b$c;->c:Z

    .line 12
    iget-object p1, p0, Landroidx/preference/b;->a0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-nez p1, :cond_3

    iget-object p1, p0, Landroidx/preference/b;->a0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_3
    iget-object p1, p0, Landroidx/preference/b;->e0:Landroid/os/Handler;

    iget-object p0, p0, Landroidx/preference/b;->f0:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object p2

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Content has view with id attribute \'android.R.id.list_container\' that is not a ViewGroup class"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public F()V
    .locals 3

    iget-object v0, p0, Landroidx/preference/b;->e0:Landroid/os/Handler;

    iget-object v1, p0, Landroidx/preference/b;->f0:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Landroidx/preference/b;->e0:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-boolean v0, p0, Landroidx/preference/b;->b0:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 1
    iget-object v0, p0, Landroidx/preference/b;->a0:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$e;)V

    .line 3
    iget-object v0, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    .line 4
    iget-object v0, v0, Landroidx/preference/e;->g:Landroidx/preference/PreferenceScreen;

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {v0}, Landroidx/preference/PreferenceGroup;->r()V

    .line 6
    :cond_0
    iput-object v2, p0, Landroidx/preference/b;->a0:Landroidx/recyclerview/widget/RecyclerView;

    .line 7
    iput-boolean v1, p0, Lw0/f;->G:Z

    return-void
.end method

.method public K(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    iget-object p0, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    .line 2
    iget-object p0, p0, Landroidx/preference/e;->g:Landroidx/preference/PreferenceScreen;

    if-eqz p0, :cond_0

    .line 3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 4
    invoke-virtual {p0, v0}, Landroidx/preference/PreferenceGroup;->b(Landroid/os/Bundle;)V

    const-string p0, "android:preferences"

    .line 5
    invoke-virtual {p1, p0, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public L()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lw0/f;->G:Z

    .line 2
    iget-object v0, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    .line 3
    iput-object p0, v0, Landroidx/preference/e;->h:Landroidx/preference/e$c;

    .line 4
    iput-object p0, v0, Landroidx/preference/e;->i:Landroidx/preference/e$a;

    return-void
.end method

.method public M()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lw0/f;->G:Z

    .line 2
    iget-object p0, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Landroidx/preference/e;->h:Landroidx/preference/e$c;

    .line 4
    iput-object v0, p0, Landroidx/preference/e;->i:Landroidx/preference/e$a;

    return-void
.end method

.method public N(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    if-eqz p2, :cond_0

    const-string p1, "android:preferences"

    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1
    iget-object p2, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    .line 2
    iget-object p2, p2, Landroidx/preference/e;->g:Landroidx/preference/PreferenceScreen;

    if-eqz p2, :cond_0

    .line 3
    invoke-virtual {p2, p1}, Landroidx/preference/PreferenceGroup;->a(Landroid/os/Bundle;)V

    .line 4
    :cond_0
    iget-boolean p1, p0, Landroidx/preference/b;->b0:Z

    if-eqz p1, :cond_1

    .line 5
    iget-object p1, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    .line 6
    iget-object p1, p1, Landroidx/preference/e;->g:Landroidx/preference/PreferenceScreen;

    if-eqz p1, :cond_1

    .line 7
    iget-object p2, p0, Landroidx/preference/b;->a0:Landroidx/recyclerview/widget/RecyclerView;

    .line 8
    new-instance v0, Landroidx/preference/c;

    invoke-direct {v0, p1}, Landroidx/preference/c;-><init>(Landroidx/preference/PreferenceGroup;)V

    .line 9
    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$e;)V

    invoke-virtual {p1}, Landroidx/preference/PreferenceGroup;->n()V

    :cond_1
    const/4 p1, 0x1

    .line 10
    iput-boolean p1, p0, Landroidx/preference/b;->c0:Z

    return-void
.end method

.method public b(Ljava/lang/CharSequence;)Landroidx/preference/Preference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroidx/preference/Preference;",
            ">(",
            "Ljava/lang/CharSequence;",
            ")TT;"
        }
    .end annotation

    iget-object p0, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1
    :cond_0
    iget-object p0, p0, Landroidx/preference/e;->g:Landroidx/preference/PreferenceScreen;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceGroup;->G(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public abstract e0(Landroid/os/Bundle;Ljava/lang/String;)V
.end method
