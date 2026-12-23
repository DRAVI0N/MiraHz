.class public final Lcom/rrs/dravion/shizuku/DravionShizukuProvider;
.super Lrikka/shizuku/ShizukuProvider;
.source "DravionShizukuProvider.java"

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Lrikka/shizuku/ShizukuProvider;-><init>()V
    return-void
.end method

.method public onCreate()Z
    .locals 1
    new-instance v0, Lcom/rrs/dravion/shizuku/DravionProviderBinderListener;
    invoke-direct {v0}, Lcom/rrs/dravion/shizuku/DravionProviderBinderListener;-><init>()V
    invoke-static {v0}, Lrikka/shizuku/Shizuku;->addBinderReceivedListenerSticky(Lrikka/shizuku/Shizuku$OnBinderReceivedListener;)V
    invoke-super {p0}, Lrikka/shizuku/ShizukuProvider;->onCreate()Z
    move-result v0
    return v0
.end method
