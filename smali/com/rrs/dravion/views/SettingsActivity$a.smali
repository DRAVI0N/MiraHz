.class public final Lcom/rrs/dravion/views/SettingsActivity$a;
.super Landroidx/preference/b;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/views/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final synthetic g0:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/preference/b;-><init>()V

    return-void
.end method


# virtual methods
.method public e0(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 7

    .line 1
    iget-object p1, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    if-eqz p1, :cond_13

    .line 2
    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 3
    iput-boolean v2, p1, Landroidx/preference/e;->e:Z

    .line 4
    new-instance v3, Lb1/e;

    invoke-direct {v3, v0, p1}, Lb1/e;-><init>(Landroid/content/Context;Landroidx/preference/e;)V

    .line 5
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f130001

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v0

    :try_start_0
    invoke-virtual {v3, v0, v1}, Lb1/e;->c(Lorg/xmlpull/v1/XmlPullParser;Landroidx/preference/PreferenceGroup;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v0}, Landroid/content/res/XmlResourceParser;->close()V

    .line 6
    check-cast v1, Landroidx/preference/PreferenceScreen;

    invoke-virtual {v1, p1}, Landroidx/preference/Preference;->o(Landroidx/preference/e;)V

    .line 7
    iget-object v0, p1, Landroidx/preference/e;->d:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p1, Landroidx/preference/e;->e:Z

    if-eqz p2, :cond_2

    .line 8
    invoke-virtual {v1, p2}, Landroidx/preference/PreferenceGroup;->G(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    instance-of p1, v1, Landroidx/preference/PreferenceScreen;

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Preference object with key "

    const-string v0, " is not a PreferenceScreen"

    invoke-static {p1, p2, v0}, Ls/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    check-cast v1, Landroidx/preference/PreferenceScreen;

    .line 9
    iget-object p1, p0, Landroidx/preference/b;->Z:Landroidx/preference/e;

    .line 10
    iget-object p2, p1, Landroidx/preference/e;->g:Landroidx/preference/PreferenceScreen;

    if-eq v1, p2, :cond_4

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Landroidx/preference/PreferenceGroup;->r()V

    :cond_3
    iput-object v1, p1, Landroidx/preference/e;->g:Landroidx/preference/PreferenceScreen;

    move p1, v2

    goto :goto_1

    :cond_4
    move p1, v0

    :goto_1
    if-eqz p1, :cond_6

    if-eqz v1, :cond_6

    .line 11
    iput-boolean v2, p0, Landroidx/preference/b;->b0:Z

    iget-boolean p1, p0, Landroidx/preference/b;->c0:Z

    if-eqz p1, :cond_6

    .line 12
    iget-object p1, p0, Landroidx/preference/b;->e0:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_2

    :cond_5
    iget-object p1, p0, Landroidx/preference/b;->e0:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_6
    :goto_2
    const p1, 0x7f1000d0

    .line 13
    invoke-virtual {p0, p1}, Lw0/f;->t(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/b;->b(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/PreferenceCategory;

    if-nez p1, :cond_7

    goto :goto_3

    :cond_7
    sget-object p2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;
    const-string v1, "MANUFACTURER"
    invoke-static {p2, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual {p2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p2
    const-string v1, "this as java.lang.String).toLowerCase(Locale.ROOT)"
    invoke-static {p2, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v1, 0x2
    const-string v3, "samsung"
    invoke-static {p2, v3, v0, v1}, Lg4/i;->q(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZI)Z
    move-result p2
    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->D(Z)V

    :goto_3
    const-string v1, "overrideCategory"
    invoke-virtual {p0, v1}, Landroidx/preference/b;->b(Ljava/lang/CharSequence;)Landroidx/preference/Preference;
    move-result-object v1
    check-cast v1, Landroidx/preference/PreferenceCategory;
    if-nez v1, :cond_c
    goto :goto_8

    :cond_c
    invoke-static {}, Lg3/d;->a()Ljava/lang/Integer;
    move-result-object v5
    const/16 v6, 0xb
    if-nez v5, :cond_d
    goto :goto_7

    :cond_d
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I
    move-result v5
    if-eq v5, v6, :cond_e

    :goto_7
    move v0, v2

    :cond_e
    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->D(Z)V

    :goto_8
    return-void

        :catchall_0
    move-exception p0

    .line 24
    invoke-interface {v0}, Landroid/content/res/XmlResourceParser;->close()V

    throw p0

    .line 25
    :cond_13
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "This should be called after super.onCreate."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
