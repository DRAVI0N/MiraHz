.class public final Lcom/rrs/dravion/ui/DravionRateSheet;
.super Ljava/lang/Object;
.source "DravionRateSheet.java"

# Fix65: ONE shared rate-sheet builder for BOTH sheets so they are
# exactly the same: per-app picker (DravionRatePicker) and category
# Refresh sheet (m3/c) both inflate res/layout/dr_rate_sheet.xml
# (0x7f0c0099, passed in by both callers) and add option rows from
# res/layout/dr_rate_option_row.xml (0x7f0c009a). All styling lives
# in those two XML files; this helper only binds text/check/click.
# Ids are pinned in res/values/public.xml.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# Accent color for check/Cancel. Isolated: any failure in the accent
# resolution path falls back to a fixed readable color (same as the
# old per-app picker).
.method private static accentColor(Landroid/content/Context;)I
    .locals 1
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :catch
    move-exception v0
    const v0, -0x4a4d
    return v0
.end method

.method public static inflate(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 2
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const/4 v1, 0x0
    invoke-virtual {v0, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRateSheet;->styleCancel(Landroid/view/View;)V
    return-object v0
.end method

.method public static title(Landroid/view/View;)Landroid/widget/TextView;
    .locals 1
    const v0, 0x7f09021c
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p0
    check-cast p0, Landroid/widget/TextView;
    return-object p0
.end method

.method public static options(Landroid/view/View;)Landroid/widget/LinearLayout;
    .locals 1
    const v0, 0x7f09021d
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p0
    check-cast p0, Landroid/widget/LinearLayout;
    return-object p0
.end method

.method public static cancel(Landroid/view/View;)Landroid/view/View;
    .locals 1
    const v0, 0x7f090073
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p0
    return-object p0
.end method

.method private static styleCancel(Landroid/view/View;)V
    .locals 2
    if-eqz p0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRateSheet;->cancel(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->accentColor(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    :done
    return-void
.end method

.method public static setChecked(Landroid/view/View;Z)V
    .locals 3
    if-eqz p0, :done
    invoke-virtual {p0, p1}, Landroid/view/View;->setSelected(Z)V
    const v0, 0x7f09021f
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    check-cast v0, Landroid/widget/TextView;
    if-eqz p1, :unchecked
    const-string v1, "\u25cf"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->accentColor(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    goto :done
    :unchecked
    const-string v1, "\u25cb"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v1, -0x757576
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    :done
    return-void
.end method

.method public static addOption(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/CharSequence;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .registers 8
    # p0 context, p1 options container, p2 label, p3 checked, p4 listener
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const v1, 0x7f0c009a
    const/4 v2, 0x0
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    const v1, 0x7f09021e
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :label_done
    check-cast v1, Landroid/widget/TextView;
    if-nez p2, :label_ok
    const-string p2, "Auto"
    :label_ok
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :label_done
    invoke-static {v0, p3}, Lcom/rrs/dravion/ui/DravionRateSheet;->setChecked(Landroid/view/View;Z)V
    if-eqz p4, :listener_done
    invoke-virtual {v0, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :listener_done
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    return-object v0
.end method
