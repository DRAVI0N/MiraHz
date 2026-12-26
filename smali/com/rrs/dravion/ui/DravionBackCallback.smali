.class public final Lcom/rrs/dravion/ui/DravionBackCallback;
.super Lc/b;
.source "DravionBackCallback.java"

# Fix24: predictive back (targetSdk 36+) no longer dispatches
# Activity.onBackPressed(), so TabActivity's custom back handling
# (return from Settings/Permissions page to previous page) is
# registered with the OnBackPressedDispatcher instead.
# Lc/b is the obfuscated androidx.activity.OnBackPressedCallback;
# its a() method is handleOnBackPressed() and field a is enabled.


# instance fields
.field private final activity:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lc/b;-><init>(Z)V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionBackCallback;->activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionBackCallback;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmooth;->closeInAppPage(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :smooth_back_done
    return-void
    :smooth_back_done
    invoke-static {}, Lcom/rrs/dravion/ui/DravionMainUi;->handleBack()Z

    move-result v0

    if-eqz v0, :default_back

    return-void

    :default_back
    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/b;->a:Z

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionBackCallback;->activity:Landroid/app/Activity;

    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :done
    return-void
.end method
