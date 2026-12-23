.class public final Lb1/b;
.super Landroidx/preference/Preference;
.source ""


# instance fields
.field public P:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;J)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroidx/preference/Preference;",
            ">;J)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const p1, 0x7f0c0034

    .line 2
    iput p1, p0, Landroidx/preference/Preference;->G:I

    const p1, 0x7f080065

    .line 3
    iget-object v1, p0, Landroidx/preference/Preference;->d:Landroid/content/Context;

    invoke-static {v1, p1}, Li/a;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 4
    iget-object v2, p0, Landroidx/preference/Preference;->m:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x0

    if-eq v2, v1, :cond_0

    iput-object v1, p0, Landroidx/preference/Preference;->m:Landroid/graphics/drawable/Drawable;

    iput v3, p0, Landroidx/preference/Preference;->l:I

    invoke-virtual {p0}, Landroidx/preference/Preference;->l()V

    .line 5
    :cond_0
    iput p1, p0, Landroidx/preference/Preference;->l:I

    const p1, 0x7f10005c

    .line 6
    iget-object v1, p0, Landroidx/preference/Preference;->d:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->C(Ljava/lang/CharSequence;)V

    const/16 p1, 0x3e7

    .line 7
    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->A(I)V

    .line 8
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/preference/Preference;

    .line 9
    iget-object v2, v1, Landroidx/preference/Preference;->j:Ljava/lang/CharSequence;

    .line 10
    instance-of v4, v1, Landroidx/preference/PreferenceGroup;

    if-eqz v4, :cond_2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    move-object v5, v1

    check-cast v5, Landroidx/preference/PreferenceGroup;

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    :cond_2
    iget-object v5, v1, Landroidx/preference/Preference;->K:Landroidx/preference/PreferenceGroup;

    .line 12
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    if-eqz v4, :cond_1

    check-cast v1, Landroidx/preference/PreferenceGroup;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    if-nez v0, :cond_4

    move-object v0, v2

    goto :goto_0

    .line 13
    :cond_4
    iget-object v1, p0, Landroidx/preference/Preference;->d:Landroid/content/Context;

    const v4, 0x7f1000d8

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v3

    const/4 v0, 0x1

    aput-object v2, v5, v0

    .line 14
    invoke-virtual {v1, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_5
    invoke-virtual {p0, v0}, Landroidx/preference/Preference;->B(Ljava/lang/CharSequence;)V

    const-wide/32 p1, 0xf4240

    add-long/2addr p3, p1

    .line 15
    iput-wide p3, p0, Lb1/b;->P:J

    return-void
.end method


# virtual methods
.method public c()J
    .locals 2

    iget-wide v0, p0, Lb1/b;->P:J

    return-wide v0
.end method

.method public p(Lb1/g;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/preference/Preference;->p(Lb1/g;)V

    const/4 p0, 0x0

    .line 1
    iput-boolean p0, p1, Lb1/g;->u:Z

    return-void
.end method
