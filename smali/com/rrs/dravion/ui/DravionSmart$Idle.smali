.class public Lcom/rrs/dravion/ui/DravionSmart$Idle;
.super Ljava/lang/Object;
.source "DravionSmart"
.implements Ljava/lang/Runnable;
.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public run()V
    .registers 1
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSmart;->idleFire()V
    return-void
.end method
