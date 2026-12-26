.class public final Lcom/rrs/dravion/ui/DravionRatePicker;
.super Ljava/lang/Object;
.source "DravionRatePicker.java"

# Fix65: per-app rate picker inflates the SAME shared layout as the
# category Refresh sheet (m3/c): res/layout/dr_rate_sheet.xml
# (0x7f0c0099) via DravionRateSheet, rows from dr_rate_option_row.xml.
# No styling is built in smali here any more.
# Fix28 note: Material BottomSheetDialog with its own content view
# (same construction as the working Appearance sheet), instead of a
# framework AlertDialog with single-choice items (throws after the
# window is added on James's ColorOS/Android 17 device). Throws
# propagate to the caller, which logs diagnostics and opens a plain
# fallback.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)V
    .registers 12
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->host211(Landroid/app/Activity;)Landroid/app/Activity;
    move-result-object p0

    # p0 activity, p1 title, p2 labels, p3 checked index, p4 listener
    # v0 dialog, v1 root, v2 temp/checked-flag, v3 options, v4 index

    if-eqz p2, :fallback
    array-length v2, p2
    if-nez v2, :labels_ok
    :fallback
    const/4 v2, 0x4
    new-array p2, v2, [Ljava/lang/CharSequence;
    const/4 v2, 0x0
    const-string v5, "Auto (use category value)"
    aput-object v5, p2, v2
    const/4 v2, 0x1
    const-string v5, "60 Hz"
    aput-object v5, p2, v2
    const/4 v2, 0x2
    const-string v5, "90 Hz"
    aput-object v5, p2, v2
    const/4 v2, 0x3
    const-string v5, "120 Hz"
    aput-object v5, p2, v2
    const/4 p3, 0x0
    :labels_ok
    # Fix106: checked=-1 means none selected (Reset values rows
    # all show empty radio); existing callers pass >=0 unchanged.
    const/4 v2, -0x1
    if-ge p3, v2, :checked_lo
    const/4 p3, -0x1
    :checked_lo
    array-length v2, p2
    if-lt p3, v2, :checked_ok
    const/4 p3, -0x1
    :checked_ok

    new-instance v0, Lcom/google/android/material/bottomsheet/a;
    const/4 v2, 0x0
    invoke-direct {v0, p0, v2}, Lcom/google/android/material/bottomsheet/a;-><init>(Landroid/content/Context;I)V

    # Shared sheet XML (same file/id as category sheet m3/c)
    const/4 v2, 0x0
    const v5, 0x7f0c0099
    invoke-static {p0, v2, v5}, Lcom/rrs/dravion/ui/DravionRateSheet;->inflate(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/view/View;
    move-result-object v1

    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->title(Landroid/view/View;)Landroid/widget/TextView;
    move-result-object v2
    if-eqz v2, :title_done
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :title_done

    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->options(Landroid/view/View;)Landroid/widget/LinearLayout;
    move-result-object v3

    const/4 v4, 0x0
    :loop
    array-length v2, p2
    if-ge v4, v2, :loop_done
    aget-object v5, p2, v4
    if-ne v4, p3, :row_unchecked
    const/4 v2, 0x1
    goto :row_checked_ready
    :row_unchecked
    const/4 v2, 0x0
    :row_checked_ready
    new-instance v6, Lcom/rrs/dravion/ui/DravionRatePicker$1;
    invoke-direct {v6, v0, p4, v4}, Lcom/rrs/dravion/ui/DravionRatePicker$1;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;I)V
    invoke-static {p0, v3, v5, v2, v6}, Lcom/rrs/dravion/ui/DravionRateSheet;->addOption(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/CharSequence;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    add-int/lit8 v4, v4, 0x1
    goto :loop
    :loop_done

    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->cancel(Landroid/view/View;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :cancel_done
    new-instance v5, Lcom/rrs/dravion/ui/DravionRatePicker$1;
    const/4 v6, 0x0
    const/4 v7, -0x2
    invoke-direct {v5, v0, v6, v7}, Lcom/rrs/dravion/ui/DravionRatePicker$1;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;I)V
    invoke-virtual {v2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :cancel_done

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v5, -0x1
    const/4 v6, -0x2
    invoke-direct {v2, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/bottomsheet/a;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v2, 0x1
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCancelable(Z)V
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->applySheetDim(Landroid/app/Dialog;)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->guardSheet(Landroid/app/Dialog;)V
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->applyDialog(Landroid/app/Dialog;)V
    return-void
.end method
