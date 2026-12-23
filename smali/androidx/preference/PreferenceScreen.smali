.class public final Landroidx/preference/PreferenceScreen;
.super Landroidx/preference/PreferenceGroup;
.source ""


# instance fields
.field public V:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const v0, 0x7f0402f1

    const v1, 0x101008b

    invoke-static {p1, v0, v1}, Ld0/f;->a(Landroid/content/Context;II)I

    move-result v0

    const/4 v1, 0x0

    .line 1
    invoke-direct {p0, p1, p2, v0, v1}, Landroidx/preference/PreferenceGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x1

    .line 2
    iput-boolean p1, p0, Landroidx/preference/PreferenceScreen;->V:Z

    return-void
.end method


# virtual methods
.method public q()V
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/preference/Preference;->o:Landroid/content/Intent;

    if-nez v0, :cond_1

    .line 2
    iget-object v0, p0, Landroidx/preference/Preference;->p:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 3
    invoke-virtual {p0}, Landroidx/preference/PreferenceGroup;->I()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Landroidx/preference/Preference;->e:Landroidx/preference/e;

    .line 5
    iget-object v0, v0, Landroidx/preference/e;->j:Landroidx/preference/e$b;

    if-eqz v0, :cond_1

    .line 6
    check-cast v0, Landroidx/preference/b;

    .line 7
    invoke-virtual {v0}, Lw0/f;->g()Lw0/i;

    move-result-object v1

    instance-of v1, v1, Landroidx/preference/b$f;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lw0/f;->g()Lw0/i;

    move-result-object v1

    check-cast v1, Landroidx/preference/b$f;

    invoke-interface {v1, v0, p0}, Landroidx/preference/b$f;->a(Landroidx/preference/b;Landroidx/preference/PreferenceScreen;)Z

    :cond_1
    :goto_0
    return-void
.end method
