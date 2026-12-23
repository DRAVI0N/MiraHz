.class public final Lcom/rrs/dravion/ui/DravionSettingsFragment;
.super Lw0/f;
.source "DravionSettingsFragment.java"

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lw0/f;-><init>()V
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    # Fix46: obfuscated Fragment has no getActivity(); j() is getContext().
    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :no_activity

    new-instance p1, Landroid/widget/FrameLayout;
    invoke-direct {p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    return-object p1

    :no_activity
    const/4 v0, 0x0
    return-object v0
.end method
