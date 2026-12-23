.class public final Lb3/a$c;
.super Ljava/lang/Object;
.source ""

# Fix55: explicit row click for category-detail / app rows.
# The row root is a non-clickable LinearLayout inside a ListView
# (CoordinatorLayout + AppBarLayout). Relying on AdapterView item
# click alone did not popup the Refresh mode sheet on device after
# the DravionMotion Touch listener was installed on the row
# (Fix54). This listener makes the row itself clickable and
# forwards to AdapterView.performItemClick with the live position
# (getPositionForView), so recycling stays correct and the
# existing OnItemClickListener (k3/a -> m3/c sheet) still runs.
# Touch listener returns false, so ripple/press/haptic still work
# and this click fires on UP; press scale pops back on UP/CANCEL.

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    if-eqz p1, :done

    :try_start
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/AdapterView;

    if-eqz v1, :done_try

    check-cast v0, Landroid/widget/AdapterView;

    invoke-virtual {v0, p1}, Landroid/widget/AdapterView;->getPositionForView(Landroid/view/View;)I

    move-result v1

    if-ltz v1, :done_try

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v2

    if-eqz v2, :done_try

    invoke-interface {v2, v1}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v2

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/widget/AdapterView;->performItemClick(Landroid/view/View;IJ)Z

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    :done
    return-void
.end method
