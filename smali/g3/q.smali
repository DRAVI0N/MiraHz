.class public final Lg3/q;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static final a(Landroid/content/Context;)Z
    .locals 3

    sget-object v0, Lc0/a;->a:Ljava/lang/Object;

    .line 1
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v2, v0, v1}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    if-nez p0, :check_shizuku_permission

    const/4 p0, 0x1
    goto :permission_checked

    :check_shizuku_permission
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->hasPermission()Z

    move-result p0

    :permission_checked
    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 2
    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "Permission state: "

    invoke-static {v1, v0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Utils"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public static final b(Landroid/content/Context;)Z
    .locals 8

    invoke-static {}, Lg3/d;->a()Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v3, 0xb

    if-ne v0, v3, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    invoke-static {}, Lg3/d;->d()Z

    move-result v3

    invoke-static {p0}, Lg3/q;->a(Landroid/content/Context;)Z

    move-result v4

    invoke-static {p0}, Lg3/a;->b(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    if-nez v6, :cond_2

    goto :goto_2

    :cond_2
    iget v6, v6, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v7, 0x16

    if-ne v6, v7, :cond_3

    move v6, v1

    goto :goto_3

    :cond_3
    :goto_2
    move v6, v2

    :goto_3
    if-eqz v6, :cond_9

    invoke-static {p0}, Lg3/q;->e(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_4

    return v2

    :cond_4
    if-nez v0, :cond_5

    if-eqz v3, :cond_6

    :cond_5
    if-nez v4, :cond_6

    return v2

    :cond_6
    if-nez v0, :cond_7

    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_7

    return v2

    :cond_7
    if-nez v0, :cond_8

    if-nez v3, :cond_8

    if-nez v5, :cond_8

    return v2

    :cond_8
    return v1

    :cond_9
    if-eqz v4, :cond_a

    invoke-static {p0}, Lg3/q;->e(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_a

    return v1

    :cond_a
    return v2
.end method

.method public static final c(Landroid/app/Activity;Le4/b;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Le4/b<",
            "+",
            "Lh/e;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Landroid/content/Intent;

    .line 1
    check-cast p1, La4/c;

    invoke-interface {p1}, La4/c;->a()Ljava/lang/Class;

    move-result-object p1

    .line 2
    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p1, 0x14000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V

    return-void
.end method



.method public static final e(Landroid/content/Context;)Z
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.os.PowerManager"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
