.class public final Lcom/rrs/dravion/ui/DravionAppearanceSheet$HapticSeek;
.super Ljava/lang/Object;
.source "DravionAppearanceSheet.java"
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private final activity:Landroid/app/Activity;
.field private final value:Landroid/widget/TextView;

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet$HapticSeek;->activity:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet$HapticSeek;->value:Landroid/widget/TextView;
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 5
    if-eqz p3, :done
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet$HapticSeek;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_haptic_strength"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    # keep old level in sync for downgrade/old backup readers
    const-string v1, "light"
    const/16 v2, 0x22
    if-lt p2, v2, :level_ready
    const-string v1, "medium"
    const/16 v2, 0x48
    if-lt p2, v2, :level_ready
    const-string v1, "strong"
    :level_ready
    const-string v2, "dr_haptic_level"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet$HapticSeek;->value:Landroid/widget/TextView;
    if-eqz v0, :done_try
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "%"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3
    if-eqz p1, :done
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet$HapticSeek;->activity:Landroid/app/Activity;
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I
    move-result v1
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionMotion;->previewHaptic(Landroid/content/Context;I)V
    const-string p1, "Vibration strength applied"
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :done
    return-void
.end method
