.class public final Lcom/rrs/dravion/shizuku/DravionProviderBinderListener;
.super Ljava/lang/Object;
.implements Lrikka/shizuku/Shizuku$OnBinderReceivedListener;
.source "DravionProviderBinderListener.java"

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onBinderReceived()V
    .locals 2
    const-string v0, "DravionShizuku"
    const-string v1, "Shizuku Binder received by Dravion provider process"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method
