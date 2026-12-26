.class public final Lcom/rrs/dravion/ui/DravionRateSheet;
.super Ljava/lang/Object;
.source "DravionRateSheet.java"

# Fix106: ONE shared sheet builder for ALL option/confirm popups
# (rate, category, Reset, confirms) - same dr_rate_sheet.xml +
# dr_rate_option_row.xml, no duplicates. Fix65 origin:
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

.method public static surfaceColor(Landroid/content/Context;)I
    .locals 3
    # Fix142: ONE sheet surface for every bottom sheet, blended
    # from the accent itself. Raw ?attr/drSheet was greenish under
    # custom accent (App List rate sheet) and neutral under
    # AMOLED; Categories only looked right by overlay luck.
    # Light pale tint, Dark dark tint, AMOLED near-black tint.
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :not_amoled
    const v1, -0x1000000
    const v2, 0x3dcccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :not_amoled
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :light
    const v1, -0xebebec
    const v2, 0x3e4ccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :light
    const/4 v1, -0x1
    const v2, 0x3dcccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :catch
    move-exception v0
    const v0, -0x1a1a1a
    return v0
.end method

.method public static innerColor(Landroid/content/Context;)I
    .locals 3
    # Fix142: option-card inner surface, same accent-blend family
    # as surfaceColor with stronger tint so rows read as cards.
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :not_amoled
    const v1, -0x1000000
    const v2, 0x3e23d70a
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :not_amoled
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :light
    const v1, -0xebebec
    const v2, 0x3e8f5c29
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    return v0
    :light
    const/4 v1, -0x1
    const v2, 0x3d4ccccd
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAccent;->blend(IIF)I
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return v0
    :catch
    move-exception v0
    const v0, -0x2a2a2a
    return v0
.end method

.method public static inflate(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 6
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const/4 v1, 0x0
    invoke-virtual {v0, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    # Fix142: root surface from surfaceColor (accent match, all
    # sheets identical), 28dp top corners like dr_bottom_sheet_bg.
    :try_bg
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRateSheet;->surfaceColor(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v2, 0x1c
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v2, v2
    const/16 v3, 0x8
    new-array v3, v3, [F
    const/4 v4, 0x0
    aput v2, v3, v4
    const/4 v4, 0x1
    aput v2, v3, v4
    const/4 v4, 0x2
    aput v2, v3, v4
    const/4 v4, 0x3
    aput v2, v3, v4
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_bg_end
    .catchall {:try_bg .. :try_bg_end} :bg_catch
    goto :bg_done
    :bg_catch
    move-exception v1
    :bg_done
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
    # Fix142: row card surface accent-blended, rounded 20dp.
    :try_row_bg
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionRateSheet;->innerColor(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v2, 0x14
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_row_bg_end
    .catchall {:try_row_bg .. :try_row_bg_end} :row_bg_catch
    goto :row_bg_done
    :row_bg_catch
    move-exception v1
    :row_bg_done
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
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v0, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    # Fix112: label/check children forward same click (tap on text
    # must apply, not die on child)
    const v1, 0x7f09021e
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :child_check
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v1, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :child_check
    const v1, 0x7f09021f
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :listener_done
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v1, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :listener_done
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    return-object v0
.end method

.method public static showConfirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 11
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->host211(Landroid/app/Activity;)Landroid/app/Activity;
    move-result-object p0
    # p0 activity p1 title p2 message p3 positive label p4 listener
    # Same ONE sheet XML as rate picker; message row + one option
    # row (radio hidden) + Cancel. Positive forwards which=-1
    # (BUTTON_POSITIVE) exactly like the old AlertDialog.
    new-instance v0, Lcom/google/android/material/bottomsheet/a;
    const/4 v2, 0x0
    invoke-direct {v0, p0, v2}, Lcom/google/android/material/bottomsheet/a;-><init>(Landroid/content/Context;I)V
    const/4 v2, 0x0
    const v3, 0x7f0c0099
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionRateSheet;->inflate(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/view/View;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->title(Landroid/view/View;)Landroid/widget/TextView;
    move-result-object v2
    if-eqz v2, :title_done
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :title_done
    const v2, 0x7f090228
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :message_done
    check-cast v2, Landroid/widget/TextView;
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    :message_done
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->options(Landroid/view/View;)Landroid/widget/LinearLayout;
    move-result-object v3
    new-instance v4, Lcom/rrs/dravion/ui/DravionRatePicker$1;
    const/4 v5, -0x1
    invoke-direct {v4, v0, p4, v5}, Lcom/rrs/dravion/ui/DravionRatePicker$1;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;I)V
    const/4 v5, 0x0
    invoke-static {p0, v3, p3, v5, v4}, Lcom/rrs/dravion/ui/DravionRateSheet;->addOption(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/CharSequence;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    move-result-object v4
    const v5, 0x7f09021f
    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :check_done
    const/16 v5, 0x8
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V
    :check_done
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->cancel(Landroid/view/View;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :cancel_done
    new-instance v4, Lcom/rrs/dravion/ui/DravionRatePicker$1;
    const/4 v5, 0x0
    const/4 v3, -0x2
    invoke-direct {v4, v0, v5, v3}, Lcom/rrs/dravion/ui/DravionRatePicker$1;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;I)V
    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :cancel_done
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -0x1
    const/4 v4, -0x2
    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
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
