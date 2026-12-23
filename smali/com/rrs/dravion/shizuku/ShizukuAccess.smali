.class public final Lcom/rrs/dravion/shizuku/ShizukuAccess;
.super Ljava/lang/Object;
.source "ShizukuAccess.java"

# Single shared permission request code used by the UI and the result listener.
.field public static final REQUEST_CODE:I = 0x1006

.method public static isBinderReady()Z
    .locals 1
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z
    move-result v0
    return v0
.end method

.method public static hasPermission()Z
    .locals 1
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z
    move-result v0
    if-eqz v0, :denied
    invoke-static {}, Lrikka/shizuku/Shizuku;->checkSelfPermission()I
    move-result v0
    if-nez v0, :denied
    const/4 v0, 0x1
    return v0
  :denied
    const/4 v0, 0x0
    return v0
.end method

.method public static requestPermission(I)V
    .locals 0
    invoke-static {p0}, Lrikka/shizuku/Shizuku;->requestPermission(I)V
    return-void
.end method

.method public static getShizukuUid()I
    .locals 1
    invoke-static {}, Lrikka/shizuku/Shizuku;->getUid()I
    move-result v0
    return v0
.end method
