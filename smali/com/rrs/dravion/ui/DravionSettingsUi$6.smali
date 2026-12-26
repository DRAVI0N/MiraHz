.class Lcom/rrs/dravion/ui/DravionSettingsUi$6;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionSettingsUi;->bind(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$6;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 148
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$6;->val$a:Landroid/app/Activity;

    # invokes: Lcom/rrs/dravion/ui/DravionSettingsUi;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$200(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "batteryEnabled"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 149
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$6;->val$a:Landroid/app/Activity;

    # invokes: Lcom/rrs/dravion/ui/DravionSettingsUi;->updateDynamic(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$300(Landroid/app/Activity;)V
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$6;->val$a:Landroid/app/Activity;
    const-string v0, "Battery saver"
    invoke-static {p1, v0, p2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 150
    return-void
.end method
