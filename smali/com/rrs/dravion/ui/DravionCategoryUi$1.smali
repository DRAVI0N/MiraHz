.class public final Lcom/rrs/dravion/ui/DravionCategoryUi$1;
.super Ljava/lang/Object;
.source "DravionCategoryUi.java"
.implements Ljava/lang/Runnable;

.field private final ui:Lcom/rrs/dravion/ui/DravionCategoryUi;

.method public constructor <init>(Lcom/rrs/dravion/ui/DravionCategoryUi;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionCategoryUi$1;->ui:Lcom/rrs/dravion/ui/DravionCategoryUi;
    return-void
.end method

.method public run()V
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionCategoryUi$1;->ui:Lcom/rrs/dravion/ui/DravionCategoryUi;
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionCategoryUi;->measureExpanded()V
    return-void
.end method
