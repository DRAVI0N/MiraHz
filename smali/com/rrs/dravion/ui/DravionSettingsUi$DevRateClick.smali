.class final Lcom/rrs/dravion/ui/DravionSettingsUi$DevRateClick;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.field private final activity:Landroid/app/Activity;
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$DevRateClick;->activity:Landroid/app/Activity;
    return-void
.end method
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 5
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$DevRateClick;->activity:Landroid/app/Activity;
    check-cast p1, Landroid/widget/Switch;
    invoke-static {v0, p1, p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->setDevShowRate(Landroid/app/Activity;Landroid/widget/Switch;Z)V
    return-void
.end method
