.class public final Lcom/rrs/dravion/ui/DravionDiag221;
.super Ljava/lang/Object;
.source "DravionDiag221.java"

# Fix221 Diagnostics redesign helper: vector icon buttons, toolbar,
# delete confirm bottom card, grouped log rows (xN, tap expand).
# Display only: copy/export (DravionDiagLog.currentText) unchanged,
# every entry chronological.

.field public static expanded221:Ljava/lang/String;
.field private static lastSig221:Ljava/lang/String;

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static iconBtn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;I)Landroid/widget/ImageButton;
    .locals 8
    new-instance v0, Landroid/widget/ImageButton;
    invoke-direct {v0, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    if-nez p5, :tint_given
    # Fix223: theme accent tint (black old icons hatao)
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result p5
    :tint_given
    invoke-virtual {v0, p5}, Landroid/widget/ImageButton;->setColorFilter(I)V
    invoke-virtual {v0, p2}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V
    if-eqz p4, :no_listener
    invoke-virtual {v0, p4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :no_listener
    const-string v1, "dr_sage_circle_bg"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v1, 0xc
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v1
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/ImageButton;->setPadding(IIII)V
    const/16 v1, 0x30
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v3, 0x6
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    const/4 v4, 0x0
    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method public static toolbar(Landroid/app/Activity;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    .locals 8
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V
    move-object v1, p0
    const-string v2, "dr_ic_refresh"
    const-string v3, "Refresh"
    const/4 v4, 0x1
    move-object v5, p1
    const/4 v6, 0x0
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionDiag221;->iconBtn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;I)Landroid/widget/ImageButton;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    move-object v1, p0
    const-string v2, "dr_ic_copy"
    const-string v3, "Copy log"
    const/4 v4, 0x6
    move-object v5, p1
    const/4 v6, 0x0
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionDiag221;->iconBtn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;I)Landroid/widget/ImageButton;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    move-object v1, p0
    const-string v2, "dr_ic_export"
    const-string v3, "Export log"
    const/4 v4, 0x7
    move-object v5, p1
    const/4 v6, 0x0
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionDiag221;->iconBtn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;I)Landroid/widget/ImageButton;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    move-object v1, p0
    const-string v2, "dr_ic_delete"
    const-string v3, "Delete log"
    const/16 v4, 0x15
    move-object v5, p1
    const v6, -0x2cd0d1
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionDiag221;->iconBtn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;I)Landroid/widget/ImageButton;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-object v0
.end method

.method public static confirmDelete(Landroid/app/Activity;Landroid/view/View$OnClickListener;)V
    .locals 6
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v1, "Delete event log?"
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    const-string v1, "All diagnostic log entries will be deleted. This cannot be undone."
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    new-instance v1, Lcom/rrs/dravion/ui/DravionDiag221$Delete221;
    invoke-direct {v1, p0, p1}, Lcom/rrs/dravion/ui/DravionDiag221$Delete221;-><init>(Landroid/app/Activity;Landroid/view/View$OnClickListener;)V
    const-string v2, "Delete"
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v2, "Cancel"
    const/4 v3, 0x0
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    return-void
.end method

.method private static levelIcon(Ljava/lang/String;I)Ljava/lang/String;
    .locals 4
    const/4 v0, 0x4
    if-lt p1, v0, :not_error
    const-string v0, "dr_ic_error"
    return-object v0
    :not_error
    const/4 v0, 0x3
    if-ne p1, v0, :not_warn
    const-string v0, "dr_ic_warning"
    return-object v0
    :not_warn
    if-eqz p0, :info
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "applied"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :success
    const-string v0, "connected"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :success
    const-string v0, "granted"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :success
    const-string v0, "paired"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :success
    const-string v0, "verified"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :success
    goto :info
    :success
    const-string v0, "dr_ic_success"
    return-object v0
    :info
    const-string v0, "dr_ic_info"
    return-object v0
.end method

.method private static levelColor(Ljava/lang/String;I)I
    .locals 3
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionDiag221;->levelIcon(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "dr_ic_error"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_error
    const v0, -0x2cd0d1
    return v0
    :not_error
    const-string v0, "dr_ic_warning"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :not_warn
    const v0, -0x6580b
    return v0
    :not_warn
    const-string v0, "dr_ic_success"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :info
    const v0, -0xd17d2e
    return v0
    :info
    const v0, -0xa47e6b
    return v0
.end method

.method private static makeRow(Landroid/app/Activity;Lcom/rrs/dravion/ui/DravionDiagLog$Row;IZ)Landroid/view/View;
    .locals 14
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move/from16 v2, p2
    move/from16 v3, p3
    new-instance v4, Landroid/widget/LinearLayout;
    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v5, 0x0
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/4 v5, 0x4
    invoke-static {v0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    const/4 v6, 0x6
    invoke-static {v0, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v6
    invoke-virtual {v4, v5, v6, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    iget-object v5, v1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->msg:Ljava/lang/String;
    iget v6, v1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->level:I
    new-instance v7, Landroid/widget/ImageView;
    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    invoke-static {v5, v6}, Lcom/rrs/dravion/ui/DravionDiag221;->levelIcon(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v8
    invoke-static {v0, v8}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v8
    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    invoke-static {v5, v6}, Lcom/rrs/dravion/ui/DravionDiag221;->levelColor(Ljava/lang/String;I)I
    move-result v8
    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setColorFilter(I)V
    const/16 v8, 0x14
    invoke-static {v0, v8}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v8
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v9, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v8, 0x8
    invoke-static {v0, v8}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v8
    const/4 v10, 0x0
    const/4 v11, 0x2
    invoke-static {v0, v11}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v11
    invoke-virtual {v9, v10, v11, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v7, v9}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v7, Landroid/widget/LinearLayout;
    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v8, 0x1
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v10, 0x0
    const/4 v11, -0x2
    const/high16 v12, 0x3f800000
    invoke-direct {v9, v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const/4 v9, 0x1
    if-le v2, v9, :plain_msg
    new-instance v9, Ljava/lang/StringBuilder;
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v10, "  \u00d7"
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :msg_done
    :plain_msg
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :msg_done
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/high16 v9, 0x41500000
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V
    const-string v9, "colorOnBackground"
    const/high16 v10, -0x1000000
    const/4 v11, 0x0
    invoke-static {v0, v9, v11, v10}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v9
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    new-instance v9, Ljava/lang/StringBuilder;
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
    iget-object v10, v1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->tag:Ljava/lang/String;
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v10, " \u00b7 "
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    iget-object v10, v1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->time:Ljava/lang/String;
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v9, 0x41400000
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V
    const-string v9, "drMuted"
    const v10, -0x888888
    const/4 v11, 0x0
    invoke-static {v0, v9, v11, v10}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v9
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const/4 v8, 0x1
    if-le v2, v8, :row_done
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setClickable(Z)V
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setFocusable(Z)V
    if-eqz v3, :desc_expand
    const-string v8, "Collapse repeated log entries"
    goto :desc_done
    :desc_expand
    const-string v8, "Expand repeated log entries"
    :desc_done
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V
    new-instance v8, Lcom/rrs/dravion/ui/DravionDiag221$Expand221;
    invoke-direct {v8, v5}, Lcom/rrs/dravion/ui/DravionDiag221$Expand221;-><init>(Ljava/lang/String;)V
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :row_done
    return-object v4
.end method

.method public static renderGrouped(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 16
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    if-eqz v0, :done
    if-eqz v1, :done
    if-eqz v2, :done
    invoke-interface {v2}, Ljava/util/List;->size()I
    move-result v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "|"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    if-lez v3, :sig_exp
    add-int/lit8 v5, v3, -0x1
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;
    iget-object v5, v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->raw:Ljava/lang/String;
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    :sig_exp
    const-string v5, "|"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    sget-object v5, Lcom/rrs/dravion/ui/DravionDiag221;->expanded221:Ljava/lang/String;
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "colorOnBackground"
    const/high16 v6, -0x1000000
    const/4 v7, 0x0
    invoke-static {v0, v5, v7, v6}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    sget-object v5, Lcom/rrs/dravion/ui/DravionDiag221;->lastSig221:Ljava/lang/String;
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :render_now
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v5
    if-gtz v5, :done
    :render_now
    sput-object v4, Lcom/rrs/dravion/ui/DravionDiag221;->lastSig221:Ljava/lang/String;
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V
    const/4 v4, 0x0
    add-int/lit8 v5, v3, -0x1
    :group_loop
    if-ltz v5, :done
    const/16 v6, 0x12c
    if-ge v4, v6, :done
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/rrs/dravion/ui/DravionDiagLog$Row;
    iget-object v7, v6, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->msg:Ljava/lang/String;
    const/4 v8, 0x1
    add-int/lit8 v9, v5, -0x1
    :count_loop
    if-ltz v9, :count_done
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Lcom/rrs/dravion/ui/DravionDiagLog$Row;
    iget-object v10, v10, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->msg:Ljava/lang/String;
    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :count_done
    add-int/lit8 v8, v8, 0x1
    add-int/lit8 v9, v9, -0x1
    goto :count_loop
    :count_done
    sget-object v10, Lcom/rrs/dravion/ui/DravionDiag221;->expanded221:Ljava/lang/String;
    const/4 v11, 0x0
    if-eqz v10, :expanded_done
    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    :expanded_done
    invoke-static {v0, v6, v8, v11}, Lcom/rrs/dravion/ui/DravionDiag221;->makeRow(Landroid/app/Activity;Lcom/rrs/dravion/ui/DravionDiagLog$Row;IZ)Landroid/view/View;
    move-result-object v12
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    if-eqz v11, :advance
    const/4 v12, 0x1
    if-le v8, v12, :advance
    add-int/lit8 v12, v5, -0x1
    :expand_loop
    if-le v12, v9, :advance
    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v13
    check-cast v13, Lcom/rrs/dravion/ui/DravionDiagLog$Row;
    const/4 v14, 0x1
    const/4 v15, 0x0
    invoke-static {v0, v13, v14, v15}, Lcom/rrs/dravion/ui/DravionDiag221;->makeRow(Landroid/app/Activity;Lcom/rrs/dravion/ui/DravionDiagLog$Row;IZ)Landroid/view/View;
    move-result-object v13
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    add-int/lit8 v12, v12, -0x1
    goto :expand_loop
    :advance
    add-int/2addr v4, v8
    sub-int/2addr v5, v8
    goto :group_loop
    :done
    return-void
.end method
