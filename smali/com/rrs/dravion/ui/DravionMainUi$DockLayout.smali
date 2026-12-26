.class public final Lcom/rrs/dravion/ui/DravionMainUi$DockLayout;
.super Ljava/lang/Object;
.source "DravionMainUi.java"
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;

# Fix138: re-measure dock icon centres after layout (first layout,
# label visibility change, rotation, resize, font/locale change).
.field private final ui:Lcom/rrs/dravion/ui/DravionMainUi;

.method public constructor <init>(Lcom/rrs/dravion/ui/DravionMainUi;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$DockLayout;->ui:Lcom/rrs/dravion/ui/DravionMainUi;
    return-void
.end method

.method public run()V
    .locals 1
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi$DockLayout;->ui:Lcom/rrs/dravion/ui/DravionMainUi;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->measureDockCentres()V
    :done
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 1
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionMainUi$DockLayout;->ui:Lcom/rrs/dravion/ui/DravionMainUi;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/rrs/dravion/ui/DravionMainUi;->measureDockCentres()V
    :done
    return-void
.end method
