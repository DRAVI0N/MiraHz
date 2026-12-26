.class Lcom/rrs/dravion/ui/DravionSettingsUi$10;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionSettingsUi;->chooseList(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$values:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 283
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$values:[Ljava/lang/String;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    .line 286
    if-ltz p2, :cond_23

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$values:[Ljava/lang/String;

    array-length v0, v0

    if-ge p2, v0, :cond_23

    .line 287
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$a:Landroid/app/Activity;

    # invokes: Lcom/rrs/dravion/ui/DravionSettingsUi;->appPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$200(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$values:[Ljava/lang/String;

    aget-object p2, v2, p2
    move-object v3, p2

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 288
    iget-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$a:Landroid/app/Activity;

    # invokes: Lcom/rrs/dravion/ui/DravionSettingsUi;->updateDynamic(Landroid/app/Activity;)V
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$300(Landroid/app/Activity;)V
    # Fix219: chooseList pill info (refresh method / battery threshold)
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$key:Ljava/lang/String;
    const-string v1, "batteryLevel"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$a:Landroid/app/Activity;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    if-eqz v2, :method219
    const-string v2, "Battery threshold: "
    goto :join219
    :method219
    const-string v2, "Refresh method: "
    :join219
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$10;->val$key:Ljava/lang/String;
    const-string p2, "batteryLevel"
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :suffix219
    const-string v2, "% applied"
    goto :suffix_join219
    :suffix219
    const-string v2, " applied"
    :suffix_join219
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v1, v0}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 290
    :cond_23
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 291
    return-void
.end method
