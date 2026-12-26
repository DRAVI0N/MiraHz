
.class public Lcom/rrs/dravion/ui/DravionAnimScale$L;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Landroid/text/TextWatcher;
.implements Ljava/lang/Runnable;

.field private act:Landroid/app/Activity;
.field private root:Landroid/view/View;
.field private action:I
.field public msg:Ljava/lang/String;

.method public constructor <init>(Landroid/app/Activity;Landroid/view/View;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    iput p3, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->action:I
    return-void
.end method

.method public run()V
    .locals 2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->msg:Ljava/lang/String;
    if-eqz v1, :no_toast
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :no_toast
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->refresh(Landroid/app/Activity;Landroid/view/View;)V
    return-void
.end method

.method private setMode(I)V
    .locals 3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_anim_mode"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    if-nez p1, :adv219
    const-string v1, "Simple mode applied"
    goto :mode_pill219
    :adv219
    const-string v1, "Advanced mode applied"
    :mode_pill219
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-virtual {p0}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->run()V
    return-void
.end method

.method private adjust(Ljava/lang/String;I)V
    .locals 3
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v0, v1, p1}, Lcom/rrs/dravion/ui/DravionAnimScale;->inputCenti(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)I
    move-result v2
    add-int/2addr v2, p2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->clamp(I)I
    move-result v2
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setAll(Landroid/app/Activity;Landroid/view/View;I)V
    return-void
.end method

.method private adjustAdv(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 4
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->inputCenti(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)I
    move-result v2
    add-int/2addr v2, p3
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->clamp(I)I
    move-result v2
    const/4 v3, 0x1
    sput-boolean v3, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v0, v1, p1}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :input
    check-cast v0, Landroid/widget/SeekBar;
    move v3, v2
    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setProgress(I)V
    :input
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    check-cast v0, Landroid/widget/EditText;
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :done
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 7
    iget v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->action:I
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    if-nez v0, :act1
    const/4 v0, 0x0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->setMode(I)V
    return-void
    :act1
    const/4 v3, 0x1
    if-ne v0, v3, :act2
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->setMode(I)V
    return-void
    :act2
    const/4 v3, 0x2
    if-ne v0, v3, :act3
    const-string v3, "dr_anim_input"
    const/4 v4, -0x1
    invoke-direct {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->adjust(Ljava/lang/String;I)V
    return-void
    :act3
    const/4 v3, 0x3
    if-ne v0, v3, :act4
    const-string v3, "dr_anim_input"
    const/4 v4, 0x1
    invoke-direct {p0, v3, v4}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->adjust(Ljava/lang/String;I)V
    return-void
    :act4
    const/4 v3, 0x4
    if-ne v0, v3, :act5
    const/16 v3, 0x19
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->setAll(Landroid/app/Activity;Landroid/view/View;I)V
    const-string v3, "0.25x selected"
    invoke-static {v1, v3}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
    :act5
    const/4 v3, 0x5
    if-ne v0, v3, :act6
    const/16 v3, 0x32
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->setAll(Landroid/app/Activity;Landroid/view/View;I)V
    const-string v3, "0.5x selected"
    invoke-static {v1, v3}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
    :act6
    const/4 v3, 0x6
    if-ne v0, v3, :act7
    const/16 v3, 0x64
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->setAll(Landroid/app/Activity;Landroid/view/View;I)V
    const-string v3, "1.0x selected"
    invoke-static {v1, v3}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
    :act7
    const/4 v3, 0x7
    if-ne v0, v3, :act8
    const/16 v3, 0x64
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->setAll(Landroid/app/Activity;Landroid/view/View;I)V
    move v4, v3
    move v5, v3
    const/4 v6, 0x0
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionAnimScale;->startApply(Landroid/app/Activity;Landroid/view/View;IIII)V
    return-void
    :act8
    const/16 v3, 0x8
    if-ne v0, v3, :act10
    const-string v3, "dr_anim_mode"
    const/4 v4, 0x0
    invoke-static {v1, v3, v4}, Lcom/rrs/dravion/ui/DravionAnimScale;->prefInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v3
    if-nez v3, :adv_apply
    const-string v3, "dr_anim_input"
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->inputCenti(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)I
    move-result v3
    move v4, v3
    move v5, v3
    const/4 v6, 0x0
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionAnimScale;->startApply(Landroid/app/Activity;Landroid/view/View;IIII)V
    return-void
    :adv_apply
    const-string v3, "dr_anim_w_input"
    invoke-static {v1, v2, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->inputCenti(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)I
    move-result v3
    const-string v4, "dr_anim_t_input"
    invoke-static {v1, v2, v4}, Lcom/rrs/dravion/ui/DravionAnimScale;->inputCenti(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)I
    move-result v4
    const-string v5, "dr_anim_a_input"
    invoke-static {v1, v2, v5}, Lcom/rrs/dravion/ui/DravionAnimScale;->inputCenti(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)I
    move-result v5
    const/4 v6, 0x0
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionAnimScale;->startApply(Landroid/app/Activity;Landroid/view/View;IIII)V
    return-void
    :act10
    const/16 v3, 0xa
    if-ne v0, v3, :act11
    const-string v3, "dr_anim_w_seek"
    const-string v4, "dr_anim_w_input"
    const/4 v5, -0x1
    invoke-direct {p0, v3, v4, v5}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->adjustAdv(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
    :act11
    const/16 v3, 0xb
    if-ne v0, v3, :act12
    const-string v3, "dr_anim_w_seek"
    const-string v4, "dr_anim_w_input"
    const/4 v5, 0x1
    invoke-direct {p0, v3, v4, v5}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->adjustAdv(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
    :act12
    const/16 v3, 0xc
    if-ne v0, v3, :act13
    const-string v3, "dr_anim_t_seek"
    const-string v4, "dr_anim_t_input"
    const/4 v5, -0x1
    invoke-direct {p0, v3, v4, v5}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->adjustAdv(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
    :act13
    const/16 v3, 0xd
    if-ne v0, v3, :act14
    const-string v3, "dr_anim_t_seek"
    const-string v4, "dr_anim_t_input"
    const/4 v5, 0x1
    invoke-direct {p0, v3, v4, v5}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->adjustAdv(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
    :act14
    const/16 v3, 0xe
    if-ne v0, v3, :act15
    const-string v3, "dr_anim_a_seek"
    const-string v4, "dr_anim_a_input"
    const/4 v5, -0x1
    invoke-direct {p0, v3, v4, v5}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->adjustAdv(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
    :act15
    const/16 v3, 0xf
    if-ne v0, v3, :done
    const-string v3, "dr_anim_a_seek"
    const-string v4, "dr_anim_a_input"
    const/4 v5, 0x1
    invoke-direct {p0, v3, v4, v5}, Lcom/rrs/dravion/ui/DravionAnimScale$L;->adjustAdv(Ljava/lang/String;Ljava/lang/String;I)V
    :done
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    if-nez v0, :done
    iget v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->action:I
    const/16 v1, 0x20
    if-ne v0, v1, :adv
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setAll(Landroid/app/Activity;Landroid/view/View;I)V
    return-void
    :adv
    const/16 v1, 0x21
    if-ne v0, v1, :t
    const-string v1, "dr_anim_w_input"
    goto :set
    :t
    const/16 v1, 0x22
    if-ne v0, v1, :a
    const-string v1, "dr_anim_t_input"
    goto :set
    :a
    const-string v1, "dr_anim_a_input"
    :set
    const/4 v2, 0x1
    sput-boolean v2, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v2, v3, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :clear
    check-cast v1, Landroid/widget/EditText;
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :clear
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    :done
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 5
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    if-nez v0, :done
    if-eqz p1, :done
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v0
    iget v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->action:I
    const/16 v2, 0x20
    if-ne v1, v2, :adv
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v1, v2, v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->setAll(Landroid/app/Activity;Landroid/view/View;I)V
    return-void
    :adv
    const/16 v2, 0x21
    if-ne v1, v2, :t
    const-string v2, "dr_anim_w_seek"
    goto :set
    :t
    const/16 v2, 0x22
    if-ne v1, v2, :a
    const-string v2, "dr_anim_t_seek"
    goto :set
    :a
    const-string v2, "dr_anim_a_seek"
    :set
    const/4 v3, 0x1
    sput-boolean v3, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->act:Landroid/app/Activity;
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionAnimScale$L;->root:Landroid/view/View;
    invoke-static {v3, v4, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :clear
    check-cast v2, Landroid/widget/SeekBar;
    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setProgress(I)V
    :clear
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    :done
    return-void
.end method
