.class public final Lcom/rrs/dravion/ui/DravionFilterSheet;
.super Ljava/lang/Object;
.source "DravionFilterSheet.java"

# Fix163: filter chips dead on device. Drag OFF like every
# working sheet (draggable=true + NestedScrollView could eat
# chip taps); swipe-down discard moved to handle/title/message
# + sheet root non-chip area. Motion Touch/elevation/clip are
# cleared from chips after applyDialog; chips keep their own
# bounded ripple. Every tap/apply/discard is diagnostics-logged;
# Done/Reset always dismiss + apply, failures toast + logError.
# Fix160: App List filter sheet. Chips for Show (All, Configured,
# Auto, 60, 90, 120 Hz) and Sort (A to Z, Z to A, Configured
# first); one selection each, both apply together on Done.
# Reset applies All + A to Z immediately. Swipe down / outside
# tap discards pending chip choices (nothing applied until Done).
# Reuses the one shared sheet layout dr_rate_sheet (Cancel hidden,
# replaced by Reset + Done inside the options container).

.field private final activity:Landroid/app/Activity;
.field private dialog:Landroid/app/Dialog;
.field private pendingShow:I
.field private pendingSort:I
.field private showChips:[Landroid/widget/TextView;
.field private sortChips:[Landroid/widget/TextView;
.field private actionChips:[Landroid/widget/TextView;

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .registers 6
    if-eqz p0, :done
    :try_start
    new-instance v0, Lcom/rrs/dravion/ui/DravionFilterSheet;
    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionFilterSheet;-><init>(Landroid/app/Activity;)V
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->build()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "Filter sheet failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    const-string v1, "Could not open filter."
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :done
    return-void
.end method

.method public onChip(II)V
    .registers 8
    :try_start
    invoke-direct {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionFilterSheet;->logTap(II)V
    if-nez p1, :check_sort
    iput p2, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingShow:I
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->refreshChips()V
    return-void
    :check_sort
    const/4 v0, 0x1
    if-ne p1, v0, :check_reset
    iput p2, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingSort:I
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->refreshChips()V
    return-void
    :check_reset
    const/4 v0, 0x2
    if-ne p1, v0, :done_action
    const/4 v0, 0x0
    invoke-direct {p0, v0, v0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->applyAndDismiss(II)V
    return-void
    :done_action
    iget v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingShow:I
    iget v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingSort:I
    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionFilterSheet;->applyAndDismiss(II)V
    return-void
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    const-string v2, "Filter chip failed"
    invoke-static {v1, v2, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    const-string v2, "Could not apply filter."
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v1, 0x2
    if-lt p1, v1, :catch_done
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->dismiss()V
    :catch_done
    return-void
.end method

.method private logTap(II)V
    .registers 12
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    if-eqz v2, :done
    :try_start
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Filter tap kind="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " index="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " pendingShow="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingShow:I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " pendingSort="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingSort:I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v2, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "filter tap log failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :done
    return-void
.end method

# Done/Reset: log, dismiss first, then apply. An apply failure
# can never leave the sheet stuck open or fail silently.
.method private applyAndDismiss(II)V
    .registers 10
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    :try_log
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Filter apply show="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " sort="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v3, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_log_end
    .catchall {:try_log .. :try_log_end} :log_catch
    goto :do_dismiss
    :log_catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "filter apply log failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :do_dismiss
    :try_d
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->dismiss()V
    :try_d_end
    .catchall {:try_d .. :try_d_end} :d_catch
    goto :do_apply
    :d_catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "filter dismiss failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :do_apply
    :try_a
    invoke-static {p1, p2}, Lcom/rrs/dravion/ui/DravionMainUi;->applyFilterSort(II)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    if-nez p1, :filter_applied219
    if-nez p2, :filter_applied219
    const-string v2, "Filter reset"
    goto :filter_pill219
    :filter_applied219
    const-string v2, "Filter applied"
    :filter_pill219
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_a_end
    .catchall {:try_a .. :try_a_end} :a_catch
    return-void
    :a_catch
    move-exception v0
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    const-string v2, "Filter apply failed"
    invoke-static {v1, v2, v0}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    const-string v2, "Could not apply filter."
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method public discard()V
    .registers 6
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    const-string v1, "Filter discarded by swipe"
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :do_dismiss
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "filter discard log failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :do_dismiss
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->dismiss()V
    return-void
.end method

# Fix163: Motion applyDialog installs its Touch listener +
# elevation + clipToOutline on every clickable chip. Clear all
# three from filter chips afterwards so nothing sits between
# the finger and the chip click listener; the chip's own
# bounded foreground ripple (styleChip) is re-applied.
.method private clearRow([Landroid/widget/TextView;)V
    .registers 8
    if-eqz p1, :done
    const/4 v0, 0x0
    :loop
    array-length v1, p1
    if-ge v0, v1, :done
    aget-object v2, p1, v0
    if-eqz v2, :next
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setClickable(Z)V
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setFocusable(Z)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setClipToOutline(Z)V
    int-to-float v3, v3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setElevation(F)V
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTranslationZ(F)V
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    return-void
.end method

.method private fixChipsAfterMotion()V
    .registers 6
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->showChips:[Landroid/widget/TextView;
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->clearRow([Landroid/widget/TextView;)V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->sortChips:[Landroid/widget/TextView;
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->clearRow([Landroid/widget/TextView;)V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->actionChips:[Landroid/widget/TextView;
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->clearRow([Landroid/widget/TextView;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionFilterSheet;->refreshChips()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->actionChips:[Landroid/widget/TextView;
    if-eqz v0, :done
    array-length v1, v0
    const/4 v2, 0x2
    if-lt v1, v2, :done
    const/4 v1, 0x0
    aget-object v1, v0, v1
    if-eqz v1, :done_chip
    const/4 v2, 0x0
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionFilterSheet;->styleChip(Landroid/widget/TextView;Z)V
    :done_chip
    const/4 v1, 0x1
    aget-object v1, v0, v1
    if-eqz v1, :done
    const/4 v2, 0x1
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionFilterSheet;->styleChip(Landroid/widget/TextView;Z)V
    :done
    return-void
.end method

# Fix163: swipe-down discard without BottomSheet drag. The
# listener sits on the sheet root (non-chip area only: child
# chips/scroll view consume their own touches first) plus the
# handle, title and message views (root children 0, 1, 2).
.method private installSwipe(Landroid/view/View;)V
    .registers 10
    if-eqz p1, :done
    new-instance v0, Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;
    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionFilterSheet$Swipe;-><init>(Lcom/rrs/dravion/ui/DravionFilterSheet;)V
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    instance-of v2, p1, Landroid/view/ViewGroup;
    if-eqz v2, :done
    move-object v1, p1
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
    const/4 v3, 0x3
    if-le v2, v3, :count_ok
    move v2, v3
    :count_ok
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :done
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :next
    invoke-virtual {v4, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :next
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done
    return-void
.end method

.method private dismiss()V
    .registers 3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->dialog:Landroid/app/Dialog;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z
    move-result v1
    if-eqz v1, :done
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :done
    return-void
.end method

.method private refreshChips()V
    .registers 10
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->showChips:[Landroid/widget/TextView;
    iget v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingShow:I
    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionFilterSheet;->refreshRow([Landroid/widget/TextView;I)V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->sortChips:[Landroid/widget/TextView;
    iget v1, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingSort:I
    invoke-direct {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionFilterSheet;->refreshRow([Landroid/widget/TextView;I)V
    return-void
.end method

.method private refreshRow([Landroid/widget/TextView;I)V
    .registers 10
    if-eqz p1, :done
    const/4 v0, 0x0
    :loop
    array-length v1, p1
    if-ge v0, v1, :done
    aget-object v2, p1, v0
    if-eqz v2, :next
    if-ne v0, p2, :unselected
    const/4 v3, 0x1
    goto :style
    :unselected
    const/4 v3, 0x0
    :style
    invoke-direct {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionFilterSheet;->styleChip(Landroid/widget/TextView;Z)V
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    return-void
.end method

.method private styleChip(Landroid/widget/TextView;Z)V
    .registers 10
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    const/16 v2, 0x18
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    if-eqz p2, :unselected
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    goto :bg_done
    :unselected
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionRateSheet;->innerColor(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :text_light
    const v3, -0x111112
    goto :text_set
    :text_light
    const v3, -0xeeeeef
    :text_set
    const-string v4, "colorOnBackground"
    const/4 v5, 0x0
    invoke-static {v0, v4, v5, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v2
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    :bg_done
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    # Ripple inside the chip only (rounded mask, accent ripple).
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v2, 0x0
    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    const/16 v2, 0x18
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v2, -0x1
    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v2
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v4
    new-instance v5, Landroid/graphics/drawable/RippleDrawable;
    const/4 v2, 0x0
    invoke-direct {v5, v4, v2, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setForeground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSelected(Z)V
    return-void
.end method

.method private makeLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v2, 0x2
    const/high16 v3, 0x41500000
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V
    const/4 v2, 0x0
    const/4 v3, 0x1
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    const-string v2, "drMuted"
    const/4 v3, 0x0
    const v4, -0x6b6b6b
    invoke-static {v0, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v2, 0x4
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    const/16 v3, 0xe
    invoke-static {v0, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    const/4 v4, 0x4
    invoke-static {v0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    const/4 v5, 0x6
    invoke-static {v0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V
    return-object v1
.end method

.method private makeRow()Landroid/widget/LinearLayout;
    .registers 6
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x10
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V
    return-object v1
.end method

.method private makeChip(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 14
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V
    const/16 v2, 0x11
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V
    const/4 v2, 0x2
    const/high16 v3, 0x41600000
    const/4 v4, 0x1
    if-ne p2, v4, :size_set
    const/4 v4, 0x2
    if-ne p3, v4, :size_set
    const/high16 v3, 0x41500000
    :size_set
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V
    const/4 v2, 0x0
    const/4 v3, 0x1
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    const/16 v2, 0x30
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinHeight(I)V
    const/4 v2, 0x2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    const/16 v2, 0xc
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    const/4 v3, 0x6
    invoke-static {v0, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setClickable(Z)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setFocusable(Z)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0x0
    const/4 v4, -0x2
    const/high16 v5, 0x3f800000
    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/4 v3, 0x4
    invoke-static {v0, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v2, Lcom/rrs/dravion/ui/DravionFilterSheet$Chip;
    invoke-direct {v2, p0, p2, p3}, Lcom/rrs/dravion/ui/DravionFilterSheet$Chip;-><init>(Lcom/rrs/dravion/ui/DravionFilterSheet;II)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v1
.end method

.method private addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    .registers 14
    # p3 packed kind*10+index (non-range invoke max 5 registers)
    div-int/lit8 v1, p3, 0xa
    rem-int/lit8 v2, p3, 0xa
    invoke-direct {p0, p4, v1, v2}, Lcom/rrs/dravion/ui/DravionFilterSheet;->makeChip(Ljava/lang/String;II)Landroid/widget/TextView;
    move-result-object v0
    if-eqz p2, :add_only
    aput-object v0, p2, v2
    :add_only
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

# build registers: v0 dialog, v1 root, v2 options, v3 row,
# v4 index int, v5 temp ref, v6 label String, v7 showChips,
# v8 sortChips, v9 this, v10 activity, v11 kind int, p0=v15.
.method private build()V
    .registers 16
    move-object v9, p0
    iget-object v10, v9, Lcom/rrs/dravion/ui/DravionFilterSheet;->activity:Landroid/app/Activity;
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getExtraFilter()I
    move-result v4
    iput v4, v9, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingShow:I
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAppList;->getSortFilter()I
    move-result v4
    iput v4, v9, Lcom/rrs/dravion/ui/DravionFilterSheet;->pendingSort:I
    new-instance v0, Lcom/google/android/material/bottomsheet/a;
    const/4 v4, 0x0
    invoke-direct {v0, v10, v4}, Lcom/google/android/material/bottomsheet/a;-><init>(Landroid/content/Context;I)V
    iput-object v0, v9, Lcom/rrs/dravion/ui/DravionFilterSheet;->dialog:Landroid/app/Dialog;
    const-string v5, "layout"
    const-string v6, "dr_rate_sheet"
    invoke-static {v10, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    const/4 v5, 0x0
    invoke-static {v10, v5, v4}, Lcom/rrs/dravion/ui/DravionRateSheet;->inflate(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/view/View;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->title(Landroid/view/View;)Landroid/widget/TextView;
    move-result-object v5
    if-eqz v5, :title_done
    const-string v6, "Filter apps"
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :title_done
    const-string v5, "dr_sheet_message"
    invoke-static {v10, v5}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v4
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v5
    instance-of v4, v5, Landroid/widget/TextView;
    if-eqz v4, :message_done
    check-cast v5, Landroid/widget/TextView;
    const-string v6, "Show and sort apply together. Swipe down from the top to discard."
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v4, 0x2
    const/high16 v6, 0x41500000
    invoke-virtual {v5, v4, v6}, Landroid/widget/TextView;->setTextSize(IF)V
    const/4 v4, 0x0
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setVisibility(I)V
    :message_done
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->options(Landroid/view/View;)Landroid/widget/LinearLayout;
    move-result-object v2
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->cancel(Landroid/view/View;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :cancel_done
    const/16 v4, 0x8
    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V
    :cancel_done
    const/4 v4, 0x6
    new-array v7, v4, [Landroid/widget/TextView;
    iput-object v7, v9, Lcom/rrs/dravion/ui/DravionFilterSheet;->showChips:[Landroid/widget/TextView;
    const/4 v4, 0x3
    new-array v8, v4, [Landroid/widget/TextView;
    iput-object v8, v9, Lcom/rrs/dravion/ui/DravionFilterSheet;->sortChips:[Landroid/widget/TextView;
    const-string v6, "SHOW"
    invoke-direct {v9, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->makeLabel(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v5
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-direct {v9}, Lcom/rrs/dravion/ui/DravionFilterSheet;->makeRow()Landroid/widget/LinearLayout;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const/4 v4, 0x0
    const-string v6, "All"
    invoke-direct {v9, v3, v7, v4, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    const/4 v4, 0x1
    const-string v6, "Configured"
    invoke-direct {v9, v3, v7, v4, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    const/4 v4, 0x2
    const-string v6, "Auto"
    invoke-direct {v9, v3, v7, v4, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    invoke-direct {v9}, Lcom/rrs/dravion/ui/DravionFilterSheet;->makeRow()Landroid/widget/LinearLayout;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const/4 v4, 0x3
    const-string v6, "60 Hz"
    invoke-direct {v9, v3, v7, v4, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    const/4 v4, 0x4
    const-string v6, "90 Hz"
    invoke-direct {v9, v3, v7, v4, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    const/4 v4, 0x5
    const-string v6, "120 Hz"
    invoke-direct {v9, v3, v7, v4, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    const-string v6, "SORT"
    invoke-direct {v9, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->makeLabel(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v5
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-direct {v9}, Lcom/rrs/dravion/ui/DravionFilterSheet;->makeRow()Landroid/widget/LinearLayout;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const/16 v4, 0xa
    const-string v6, "A to Z"
    invoke-direct {v9, v3, v8, v4, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    const/16 v4, 0xb
    const-string v6, "Z to A"
    invoke-direct {v9, v3, v8, v4, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    const/16 v4, 0xc
    const-string v6, "Configured first"
    invoke-direct {v9, v3, v8, v4, v6}, Lcom/rrs/dravion/ui/DravionFilterSheet;->addChip(Landroid/widget/LinearLayout;[Landroid/widget/TextView;ILjava/lang/String;)V
    invoke-direct {v9}, Lcom/rrs/dravion/ui/DravionFilterSheet;->makeRow()Landroid/widget/LinearLayout;
    move-result-object v3
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v11, -0x2
    invoke-direct {v5, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v4, 0x10
    invoke-static {v10, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    iput v4, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const/4 v4, 0x2
    new-array v5, v4, [Landroid/widget/TextView;
    iput-object v5, v9, Lcom/rrs/dravion/ui/DravionFilterSheet;->actionChips:[Landroid/widget/TextView;
    const/4 v11, 0x2
    const/4 v4, 0x0
    const-string v6, "Reset"
    invoke-direct {v9, v6, v11, v4}, Lcom/rrs/dravion/ui/DravionFilterSheet;->makeChip(Ljava/lang/String;II)Landroid/widget/TextView;
    move-result-object v5
    const/16 v4, 0x34
    invoke-static {v10, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setMinHeight(I)V
    const/4 v4, 0x0
    invoke-direct {v9, v5, v4}, Lcom/rrs/dravion/ui/DravionFilterSheet;->styleChip(Landroid/widget/TextView;Z)V
    iget-object v11, v9, Lcom/rrs/dravion/ui/DravionFilterSheet;->actionChips:[Landroid/widget/TextView;
    const/4 v4, 0x0
    aput-object v5, v11, v4
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const/4 v11, 0x3
    const/4 v4, 0x0
    const-string v6, "Done"
    invoke-direct {v9, v6, v11, v4}, Lcom/rrs/dravion/ui/DravionFilterSheet;->makeChip(Ljava/lang/String;II)Landroid/widget/TextView;
    move-result-object v5
    const/16 v4, 0x34
    invoke-static {v10, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setMinHeight(I)V
    const/4 v4, 0x1
    invoke-direct {v9, v5, v4}, Lcom/rrs/dravion/ui/DravionFilterSheet;->styleChip(Landroid/widget/TextView;Z)V
    iget-object v11, v9, Lcom/rrs/dravion/ui/DravionFilterSheet;->actionChips:[Landroid/widget/TextView;
    const/4 v4, 0x1
    aput-object v5, v11, v4
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-direct {v9}, Lcom/rrs/dravion/ui/DravionFilterSheet;->refreshChips()V
    # No retintTree here: chip colours are already accent-resolved;
    # the shared sheet root surface comes from RateSheet.inflate.
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v11, -0x2
    invoke-direct {v5, v4, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v1, v5}, Lcom/google/android/material/bottomsheet/a;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v4, 0x1
    invoke-virtual {v0, v4}, Landroid/app/Dialog;->setCancelable(Z)V
    invoke-virtual {v0, v4}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V
    # Fix163: drag OFF, exactly like the working rate/category/
    # confirm sheets. Swipe discard = installSwipe below.
    const/4 v4, 0x0
    invoke-static {v0, v4}, Lcom/rrs/dravion/ui/DravionUi;->guardSheet(Landroid/app/Dialog;Z)V
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->applyDialog(Landroid/app/Dialog;)V
    invoke-direct {v9}, Lcom/rrs/dravion/ui/DravionFilterSheet;->fixChipsAfterMotion()V
    invoke-direct {v9, v1}, Lcom/rrs/dravion/ui/DravionFilterSheet;->installSwipe(Landroid/view/View;)V
    return-void
.end method
