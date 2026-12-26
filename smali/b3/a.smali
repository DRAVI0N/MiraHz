.class public final Lb3/a;
.super Landroid/widget/ArrayAdapter;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lb3/a$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ld3/a;",
        ">;",
        "Landroid/widget/Filterable;"
    }
.end annotation


# Fix58: one shared row-click listener (stateless), was allocated per bind.
.field private static sRowClick:Lb3/a$c;

# instance fields
.field public d:Z

.field public e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ld3/a;",
            ">;"
        }
    .end annotation
.end field

.field public f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ld3/a;",
            ">;"
        }
    .end annotation
.end field

.field public g:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Landroid/app/Activity;ZI)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    const p3, 0x7f0c0020

    .line 1
    invoke-direct {p0, p1, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iput-boolean p2, p0, Lb3/a;->d:Z

    sget-object p1, Lr3/i;->d:Lr3/i;

    iput-object p1, p0, Lb3/a;->e:Ljava/util/List;

    iput-object p1, p0, Lb3/a;->f:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/CharSequence;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            ")",
            "Ljava/util/List<",
            "Ld3/a;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Lb3/a;->e:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ld3/a;

    .line 1
    iget-object v3, v2, Ld3/a;->a:Ljava/lang/String;

    .line 2
    invoke-static {v3, p1, v1}, Lg4/i;->p(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-static {v0}, Lb3/a;->c(Ljava/util/List;)Ljava/util/List;
    move-result-object v0
    return-object v0

    :cond_4
    :goto_2
    iget-object p0, p0, Lb3/a;->e:Ljava/util/List;
    invoke-static {p0}, Lb3/a;->c(Ljava/util/List;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

# Fix174: one row per package for category lists
.method public static c(Ljava/util/List;)Ljava/util/List;
    .locals 5
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    if-eqz p0, :fix174_cat_done
    new-instance v1, Ljava/util/HashSet;
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
    :fix174_cat_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :fix174_cat_done
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ld3/a;
    iget-object v4, v3, Ld3/a;->b:Ljava/lang/String;
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :fix174_cat_loop
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :fix174_cat_loop
    :fix174_cat_done
    return-object v0
.end method

.method public getCount()I
    .locals 0

    iget-object p0, p0, Lb3/a;->f:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getFilter()Landroid/widget/Filter;
    .locals 1

    new-instance v0, Lb3/a$b;

    invoke-direct {v0, p0}, Lb3/a$b;-><init>(Lb3/a;)V

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lb3/a;->f:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ld3/a;

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public getItemViewType(I)I
    .locals 0
    const/4 p1, 0x0
    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    const-string v0, "parent"

    invoke-static {p3, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p2, :cond_0

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0c0020

    .line 1
    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    invoke-static {p2}, Lc3/d;->a(Landroid/view/View;)Lc3/d;

    move-result-object p2

    .line 2
    new-instance v1, Lb3/a$a;

    .line 3
    iget-object p2, p2, Lc3/d;->a:Landroid/widget/LinearLayout;

    const-string v2, "binding.root"

    .line 4
    invoke-static {p2, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, p2}, Lb3/a$a;-><init>(Landroid/view/View;)V

    .line 5
    iget-object p2, v1, Lb3/a$a;->a:Landroid/view/View;

    .line 6
    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    const-string v1, "null cannot be cast to non-null type com.rrs.dravion.adapters.ApplicationListAdapter.AppItemViewHolder"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v1, p2

    check-cast v1, Lb3/a$a;

    :goto_0
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lx/d;->b(Ljava/lang/Object;)V

    const v3, 0x7f1000b4

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "AUTO"

    invoke-interface {p2, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lx/d;->b(Ljava/lang/Object;)V

    invoke-static {p2}, Ls/i;->com$rrs$dravion$models$RefreshOverrides$s$valueOf(Ljava/lang/String;)I

    move-result p2

    const/4 v2, 0x3

    if-ne p2, v2, :cond_1

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    move p2, v0

    :goto_1
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    sget-object v3, Lh3/c;->b:Lh3/c;

    if-eqz v3, :cond_2

    goto :goto_2

    .line 8
    :cond_2
    new-instance v3, Lh3/c;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, Lh3/c;-><init>(Landroid/content/Context;Le2/f;)V

    .line 9
    sput-object v3, Lh3/c;->b:Lh3/c;

    .line 10
    :goto_2
    iget-object v2, v1, Lb3/a$a;->b:Lc3/d;

    .line 11
    iget-object v4, p0, Lb3/a;->f:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld3/a;

    iget-object v4, v2, Lc3/d;->c:Landroid/widget/TextView;

    .line 12
    iget-object v5, p1, Ld3/a;->a:Ljava/lang/String;

    .line 13
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, v2, Lc3/d;->b:Ljava/lang/Object;

    check-cast v4, Landroid/widget/ImageView;

    .line 14
    iget-object v5, p1, Ld3/a;->c:Landroid/graphics/drawable/Drawable;

    .line 15
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v4, v2, Lc3/d;->e:Ljava/lang/Object;

    check-cast v4, Lcom/google/android/material/chip/Chip;

    const/16 v5, 0x41

    if-eqz p2, :cond_3

    .line 16
    iget v6, p1, Ld3/a;->e:I

    if-le v6, v5, :cond_3

    .line 17
    invoke-virtual {v3}, Lh3/c;->b()Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lr3/g;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    goto :goto_3

    .line 18
    :cond_3
    iget v6, p1, Ld3/a;->e:I

    .line 19
    :goto_3
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v7, "parent.context"

    invoke-static {p3, v7}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v6, p3}, Lh3/c;->c(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v4, p3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-object p3, v2, Lc3/d;->e:Ljava/lang/Object;

    check-cast p3, Lcom/google/android/material/chip/Chip;

    if-eqz p2, :cond_4

    .line 20
    iget p2, p1, Ld3/a;->e:I

    if-le p2, v5, :cond_4

    .line 21
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {v3}, Lh3/c;->b()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lr3/g;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    goto :goto_4

    :cond_4
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 22
    iget v4, p1, Ld3/a;->e:I

    .line 23
    :goto_4
    invoke-virtual {v3, v4}, Lh3/c;->a(I)I

    move-result v3

    sget-object v4, Lc0/a;->a:Ljava/lang/Object;

    .line 24
    invoke-static {p2, v3}, Lc0/a$c;->a(Landroid/content/Context;I)I

    move-result p2

    .line 25
    invoke-virtual {p3, p2}, Landroid/widget/CheckBox;->setTextColor(I)V

    iget v4, p1, Ld3/a;->e:I

    invoke-static {p3, v4}, Lcom/rrs/dravion/ui/DravionPillStyler;->styleRateChip(Lcom/google/android/material/chip/Chip;I)V

    iget-boolean p2, p0, Lb3/a;->d:Z

    const/16 p3, 0x8

    const/4 v3, -0x1

    if-eqz p2, :cond_5

    .line 26
    iget p1, p1, Ld3/a;->f:I

    if-eq p1, v3, :cond_6

    .line 27
    iget-object p1, v2, Lc3/d;->d:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, v2, Lc3/d;->d:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    const p2, 0x7f1000c6

    goto :goto_5

    .line 28
    :cond_5
    iget p2, p1, Ld3/a;->f:I

    if-ne p2, v3, :cond_6

    .line 29
    iget p1, p1, Ld3/a;->g:I

    if-eqz p1, :cond_6

    .line 30
    iget-object p1, v2, Lc3/d;->d:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, v2, Lc3/d;->d:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    const p2, 0x7f1000ea

    :goto_5
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    :cond_6
    iget-object p0, v2, Lc3/d;->d:Landroid/widget/TextView;

    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 31
    :goto_6
    iget-object p0, v1, Lb3/a$a;->a:Landroid/view/View;

    # Fix50: ripple/shadow on this row only
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/rrs/dravion/ui/DravionMotion;->applyLeaf(Landroid/content/Context;Landroid/view/View;)V

    # Fix55: row itself clickable; click forwards to the ListView
    # item click (Refresh mode popup). AdapterView-only click did
    # not popup on device once Touch was installed on the row.
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    sget-object p1, Lb3/a;->sRowClick:Lb3/a$c;

    if-nez p1, :have_row_click

    new-instance p1, Lb3/a$c;

    invoke-direct {p1}, Lb3/a$c;-><init>()V

    sput-object p1, Lb3/a;->sRowClick:Lb3/a$c;

    :have_row_click
    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    # Fix173: clickable rows consume the touch, so the
    # ListView pull-to-refresh listener never saw the pull
    # on category pages. Forward row touches (Motion press
    # chained inside, returns false, click unchanged).
    new-instance p1, Lcom/rrs/dravion/ui/DravionPullRefresh$RowTouch;
    invoke-direct {p1}, Lcom/rrs/dravion/ui/DravionPullRefresh$RowTouch;-><init>()V
    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object p0
.end method
