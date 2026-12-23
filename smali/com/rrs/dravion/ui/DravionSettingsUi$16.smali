.class Lcom/rrs/dravion/ui/DravionSettingsUi$16;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"
.implements Landroid/view/View$OnClickListener;
.field final synthetic val$a:Landroid/app/Activity;
.field final synthetic val$mode:Ljava/lang/String;
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$16;->val$a:Landroid/app/Activity;
    const-string p1, "diagnostics"
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$16;->val$mode:Ljava/lang/String;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$16;->val$a:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$16;->val$mode:Ljava/lang/String;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .registers 6
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$16;->val$a:Landroid/app/Activity;
    if-eqz v0, :done
    :try_start
    new-instance v1, Landroid/content/Intent;
    const-class v2, Lcom/rrs/dravion/views/DiagnosticsActivity;
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v2, "dr_page_mode"
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$16;->val$mode:Ljava/lang/String;
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v1
    const-string v2, "open diagnostics"
    invoke-static {v0, v2, v1}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_toast_start
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "Diagnostics failed to open"
    const/4 v1, 0x0
    invoke-static {v2, v3, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_toast_end
    .catchall {:try_toast_start .. :try_toast_end} :toast_catch
    goto :done
    :toast_catch
    move-exception v1
    :done
    return-void
.end method
