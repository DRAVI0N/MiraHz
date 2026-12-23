.class public Lapp/morphe/extension/all/versioncode/DisablePlayStoreUpdatesPatch;
.super Ljava/lang/Object;
.source "DisablePlayStoreUpdatesPatch.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getVersionCode(Landroid/content/pm/PackageInfo;)I
    .locals 1

    .line 43
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    const v0, 0x7fffffff

    if-ne p0, v0, :cond_0

    .line 46
    invoke-static {}, Lapp/morphe/extension/all/versioncode/DisablePlayStoreUpdatesPatch;->originalVersionCode()I

    move-result p0

    :cond_0
    return p0
.end method

.method public static getVersionCodeLong(Landroid/content/pm/PackageInfo;)J
    .locals 8
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x1c
    .end annotation

    .line 56
    invoke-static {p0}, Lapp/morphe/extension/all/versioncode/DisablePlayStoreUpdatesPatch$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/pm/PackageInfo;)J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long v4, v0, v2

    const-wide/32 v6, 0x7fffffff

    cmp-long p0, v4, v6

    if-nez p0, :cond_0

    const-wide v4, -0x100000000L

    and-long/2addr v0, v4

    .line 63
    invoke-static {}, Lapp/morphe/extension/all/versioncode/DisablePlayStoreUpdatesPatch;->originalVersionCode()I

    move-result p0

    int-to-long v4, p0

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    :cond_0
    return-wide v0
.end method

.method private static originalVersionCode()I
    .locals 1

    const v0, 0x2c

    return v0

    .line 0
    const/4 v0, 0x0

    return v0
.end method
