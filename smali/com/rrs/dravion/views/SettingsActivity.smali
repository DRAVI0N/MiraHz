.class public final Lcom/rrs/dravion/views/SettingsActivity;
.super Lh/e;
.source ""

# Dravion: the Settings screen is now built by DravionSettingsUi.
# The old PreferenceFragment host (SettingsActivity$a) is kept but unused.

# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh/e;-><init>()V

    return-void
.end method



.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionUi;->wrapContext(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p1
    invoke-super {p0, p1}, Lh/e;->attachBaseContext(Landroid/content/Context;)V
    return-void
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 0
    invoke-super {p0, p1}, Lh/e;->startActivity(Landroid/content/Intent;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyForwardTransition(Landroid/app/Activity;)V
    return-void
.end method

.method public finish()V
    .locals 0
    invoke-super {p0}, Lh/e;->finish()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBackTransition(Landroid/app/Activity;)V
    return-void
.end method

# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBeforeCreate(Landroid/app/Activity;)V

    invoke-super {p0, p1}, Lh/e;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyAfterCreate(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->open(Landroid/app/Activity;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    invoke-super {p0}, Lh/e;->onResume()V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->refresh(Landroid/app/Activity;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I
    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :dr_back
    invoke-virtual {p0}, Lcom/rrs/dravion/views/SettingsActivity;->finish()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBackTransition(Landroid/app/Activity;)V
    const/4 v0, 0x1
    return v0

    :dr_back
    invoke-super {p0, p1}, Lh/e;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
    move-result v0
    return v0
.end method
