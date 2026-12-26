.class public final Lm3/c;
.super Lcom/google/android/material/bottomsheet/b;
.source ""


# instance fields
.field public final o0:I

.field public final p0:I

.field public final q0:Z

.field public r0:Landroid/widget/RadioGroup$OnCheckedChangeListener;

.field public s0:Z


# direct methods
.method public constructor <init>(IIZI)V
    .locals 2

    and-int/lit8 v0, p4, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p2, v1

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move p3, v1

    .line 1
    :cond_1
    invoke-direct {p0}, Lcom/google/android/material/bottomsheet/b;-><init>()V

    iput p1, p0, Lm3/c;->o0:I

    iput p2, p0, Lm3/c;->p0:I

    iput-boolean p3, p0, Lm3/c;->q0:Z

    return-void
.end method


# virtual methods
.method public E(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 9

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    # Fix65: inflate the SAME shared layout as the per-app picker
    # (DravionRatePicker): res/layout/dr_rate_sheet.xml 0x7f0c0099
    # via DravionRateSheet. Old sheet_config.xml is gone.
    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lx/d;->b(Ljava/lang/Object;)V

    const v0, 0x7f0c0099

    invoke-static {p1, p2, v0}, Lcom/rrs/dravion/ui/DravionRateSheet;->inflate(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionRateSheet;->options(Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object p3

    # Cancel row (dismiss only, no save), same shared XML as picker
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionRateSheet;->cancel(Landroid/view/View;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cancel_done

    new-instance v1, Lm3/a;

    invoke-direct {v1, p0}, Lm3/a;-><init>(Lm3/c;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cancel_done
    const/4 v0, 0x0

    .line 3
    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lx/d;->b(Ljava/lang/Object;)V

    .line 4
    sget-object v1, Lh3/c;->b:Lh3/c;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    new-instance v1, Lh3/c;

    invoke-direct {v1, p2, v2}, Lh3/c;-><init>(Landroid/content/Context;Le2/f;)V

    .line 6
    sput-object v1, Lh3/c;->b:Lh3/c;

    .line 7
    :goto_0
    invoke-virtual {v1}, Lh3/c;->b()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroidx/preference/e;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lx/d;->b(Ljava/lang/Object;)V

    const v5, 0x7f1000b4

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "AUTO"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lx/d;->b(Ljava/lang/Object;)V

    invoke-static {v3}, Ls/i;->com$rrs$dravion$models$RefreshOverrides$s$valueOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x1

    if-ne v3, v4, :cond_1

    move v3, v5

    goto :goto_1

    :cond_1
    move v3, v0

    :goto_1
    const-string v4, " Hz"

    # Fix139: always list ALL panel rates (60/90/120). Override
    # mode previously showed only first+last, hiding 90 Hz.
    goto :cond_2

    # Fix65 bug hunt: no detected rates yet; do not crash on first/last.
    if-eqz p2, :cond_3
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z
    move-result v6
    if-nez v6, :cond_3

    invoke-static {p2}, Lr3/g;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Lr3/g;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v6, v7, p3}, Lm3/c;->k0(ILjava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-static {p2}, Lr3/g;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Lr3/g;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v6, v4, p3}, Lm3/c;->k0(ILjava/lang/String;Landroid/widget/LinearLayout;)V

    goto :goto_3

    :cond_2
    if-eqz p2, :cond_3
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z
    move-result v6
    if-nez v6, :cond_3
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v7, v8, p3}, Lm3/c;->k0(ILjava/lang/String;Landroid/widget/LinearLayout;)V

    goto :goto_2

    :cond_3
    :goto_3
    iget-boolean v4, p0, Lm3/c;->q0:Z

    const v6, 0x7fffffff

    if-nez v4, :cond_5

    iget v4, p0, Lm3/c;->p0:I

    if-nez v4, :cond_4

    # Fix139: category off = note under title, NOT a selectable
    # duplicate of Auto. One Auto row below; saved -1/MAX maps
    # to Auto checked (see checked mapping), tap Auto saves 0,
    # both mean auto/default in engine/backup (unchanged).
    const v7, 0x7f090228

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_5

    check-cast v7, Landroid/widget/TextView;

    const v8, 0x7f100047

    invoke-virtual {p0, v8}, Lw0/f;->t(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/view/View;->setVisibility(I)V

    goto :cond_5

    :cond_4
    const v7, 0x7f100041

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Lx/d;->b(Ljava/lang/Object;)V

    invoke-virtual {v1, v4, v8}, Lh3/c;->c(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v0

    .line 8
    invoke-virtual {p0}, Lw0/f;->s()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_4
    const-string v4, "if (categoryRefreshRate \u2026      )\n                }"

    .line 9
    invoke-static {v1, v4}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v6, v1, p3}, Lm3/c;->k0(ILjava/lang/String;Landroid/widget/LinearLayout;)V

    :cond_5
    const v1, 0x7f100029

    invoke-virtual {p0, v1}, Lw0/f;->t(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "getString(R.string.auto_refresh_rate)"

    invoke-static {v1, v4}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1, p3}, Lm3/c;->k0(ILjava/lang/String;Landroid/widget/LinearLayout;)V

    iget v0, p0, Lm3/c;->o0:I

    if-gez v0, :cond_6

    goto :goto_5

    :cond_6
    const/16 v1, 0x41

    if-le v0, v1, :cond_7

    if-eqz v3, :cond_7

    if-eqz p2, :cond_7
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :cond_7

    invoke-static {p2}, Lr3/g;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result v6

    goto :goto_5

    :cond_7
    move v6, v0

    :goto_5
    # Fix139: saved category-default (MAX, stored -1) with no
    # category row (off or hidden) checks the single Auto row.
    iget-boolean v4, p0, Lm3/c;->q0:Z
    if-nez v4, :map_auto
    iget v4, p0, Lm3/c;->p0:I
    if-nez v4, :checked_start
    :map_auto
    const v4, 0x7fffffff
    if-ne v6, v4, :checked_start
    const/4 v6, 0x0
    :checked_start
    # Fix65: checked pass over the shared option rows (row id = value)
    const/4 v0, 0x0

    :checked_loop
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :checked_done

    invoke-virtual {p3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v2

    if-ne v2, v6, :row_off

    const/4 v2, 0x1

    goto :row_state

    :row_off
    const/4 v2, 0x0

    :row_state
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionRateSheet;->setChecked(Landroid/view/View;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :checked_loop

    :checked_done
    iget-object p0, p0, Lm3/c;->r0:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    if-eqz p0, :cond_8

    const-string p0, "binding.root"

    invoke-static {p1, p0}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_8
    const-string p0, "onRadioCheck"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 v2, 0x0

    throw v2

.end method

.method public final k0(ILjava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 3

    # Fix65: shared option row from dr_rate_option_row.xml via
    # DravionRateSheet (same row as per-app picker). Row id = value
    # for the checked pass; click forwards value via m3/d.
    # Options/order/values/save logic unchanged.
    const-string v0, "text"

    invoke-static {p2, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lm3/d;

    invoke-direct {v1, p0, p1}, Lm3/d;-><init>(Lm3/c;I)V

    const/4 v2, 0x0

    invoke-static {v0, p3, p2, v2, v1}, Lcom/rrs/dravion/ui/DravionRateSheet;->addOption(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/CharSequence;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setId(I)V

    return-void
.end method

.method public final l0(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V
    .locals 1

    new-instance v0, Lm3/b;

    invoke-direct {v0, p1}, Lm3/b;-><init>(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    iput-object v0, p0, Lm3/c;->r0:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    return-void
.end method

# Fix47/48: legacy Refresh-mode sheet gets solid surface + dim 0.15.
# L() is DialogFragment.onStart (dialog shown by super), F() onDestroyView.
.method public L()V
    .locals 2
    invoke-super {p0}, Lcom/google/android/material/bottomsheet/b;->L()V
    iget-boolean v0, p0, Lm3/c;->s0:Z
    if-nez v0, :done
    iget-object v0, p0, Lw0/d;->j0:Landroid/app/Dialog;
    if-eqz v0, :done
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->applySheetDim(Landroid/app/Dialog;)V
    iget-object v0, p0, Lw0/d;->j0:Landroid/app/Dialog;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->guardSheet(Landroid/app/Dialog;)V
    iget-object v0, p0, Lw0/d;->j0:Landroid/app/Dialog;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->retintDialog(Landroid/app/Dialog;)V
    iget-object v0, p0, Lw0/d;->j0:Landroid/app/Dialog;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->applyDialog(Landroid/app/Dialog;)V
    const/4 v0, 0x1
    iput-boolean v0, p0, Lm3/c;->s0:Z
    :done
    return-void
.end method

.method public F()V
    .locals 1
    invoke-super {p0}, Lcom/google/android/material/bottomsheet/b;->F()V
    iget-boolean v0, p0, Lm3/c;->s0:Z
    if-eqz v0, :done
    const/4 v0, 0x0
    iput-boolean v0, p0, Lm3/c;->s0:Z
    :done
    return-void
.end method
