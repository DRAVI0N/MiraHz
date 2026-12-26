
.class public Lcom/rrs/dravion/ui/DravionAnimScale;
.super Ljava/lang/Object;
.source "DravionAnimScale.java"

.field public static syncing:Z
.field public static applying:Z
.field public static pending216:Z
.field public static pendW216:I
.field public static pendT216:I
.field public static pendA216:I
.field public static pendRestore216:I
.field public static pendAct216:Landroid/app/Activity;
.field public static pendRoot216:Landroid/view/View;
.field public static nextAct216:Landroid/app/Activity;
.field public static nextRoot216:Landroid/view/View;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static clamp(I)I
    .locals 1
    const/4 v0, 0x0
    if-ge p0, v0, :hi
    move p0, v0
    :hi
    const/16 v0, 0xc8
    if-le p0, v0, :ok
    move p0, v0
    :ok
    return p0
.end method

.method public static fmt(I)Ljava/lang/String;
    .locals 4
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAnimScale;->clamp(I)I
    move-result p0
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const/16 v1, 0x64
    div-int v2, p0, v1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "."
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    rem-int v3, p0, v1
    const/16 v1, 0xa
    if-ge v3, v1, :two
    const-string v1, "0"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    :two
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static fmtX(I)Ljava/lang/String;
    .locals 2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v0, "x"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static parse(Ljava/lang/String;)I
    .locals 3
    const/16 v0, 0x64
    if-eqz p0, :done
    :try_start
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v1
    const v2, 0x42c80000
    mul-float/2addr v1, v2
    invoke-static {v1}, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->clamp(I)I
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/16 v0, 0x64
    :done
    return v0
.end method

.method public static id(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "id"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object p0
    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 1
    invoke-static {p0, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public static globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    .locals 3
    const/16 v0, 0x64
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const/high16 v2, 0x3f800000
    invoke-static {v1, p1, v2}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F
    move-result v1
    const v2, 0x42c80000
    mul-float/2addr v1, v2
    invoke-static {v1}, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->clamp(I)I
    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    :done
    return v0
.end method

.method public static prefInt(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method

.method private static setSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    .locals 1
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    check-cast v0, Landroid/widget/SeekBar;
    invoke-virtual {v0, p3}, Landroid/widget/SeekBar;->setProgress(I)V
    :done
    return-void
.end method

.method private static setInput(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    .locals 1
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    check-cast v0, Landroid/widget/EditText;
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object p3
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :done
    return-void
.end method

.method public static setAll(Landroid/app/Activity;Landroid/view/View;I)V
    .locals 2
    const/4 v0, 0x1
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    const-string v0, "dr_anim_seek"
    invoke-static {p0, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_w_seek"
    invoke-static {p0, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_t_seek"
    invoke-static {p0, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_a_seek"
    invoke-static {p0, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_input"
    invoke-static {p0, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setInput(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_w_input"
    invoke-static {p0, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setInput(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_t_input"
    invoke-static {p0, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setInput(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_a_input"
    invoke-static {p0, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setInput(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    return-void
.end method

.method public static refresh(Landroid/app/Activity;Landroid/view/View;)V
    .locals 6
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    const-string v0, "window_animation_scale"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    const-string v1, "dr_anim_current"
    invoke-static {p0, p1, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :badge
    check-cast v1, Landroid/widget/TextView;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmtX(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :badge
    const-string v1, "dr_anim_badge"
    invoke-static {p0, p1, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :mode
    check-cast v1, Landroid/widget/TextView;
    const/16 v2, 0x64
    if-lt v0, v2, :faster
    if-gt v0, v2, :slower
    const-string v2, "Default speed"
    goto :set_badge
    :faster
    const-string v2, "Faster than default"
    goto :set_badge
    :slower
    const-string v2, "Slower than default"
    :set_badge
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :mode
    const-string v0, "dr_anim_mode"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->prefInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v0
    const-string v1, "dr_anim_simple_box"
    invoke-static {p0, p1, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v1
    const-string v2, "dr_anim_adv_box"
    invoke-static {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v0, :simple
    const/16 v3, 0x8
    if-eqz v1, :adv_box
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V
    :adv_box
    const/4 v3, 0x0
    if-eqz v2, :segments
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    goto :segments
    :simple
    const/4 v3, 0x0
    if-eqz v1, :simple_adv
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V
    :simple_adv
    const/16 v3, 0x8
    if-eqz v2, :segments
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    :segments
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "dr_pill_selected"
    const-string v3, "drawable"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    const-string v3, "dr_segment_track_bg"
    const-string v4, "drawable"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v1, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    const-string v1, "dr_anim_mode_simple"
    invoke-static {p0, p1, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :seg_adv
    if-eqz v0, :seg_simple_on
    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundResource(I)V
    goto :seg_simple_retint
    :seg_simple_on
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V
    :seg_simple_retint
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionAccent;->retintTree(Landroid/content/Context;Landroid/view/View;)V
    :seg_adv
    const-string v1, "dr_anim_mode_adv"
    invoke-static {p0, p1, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :try_end
    if-eqz v0, :seg_adv_off
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V
    goto :seg_adv_retint
    :seg_adv_off
    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundResource(I)V
    :seg_adv_retint
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionAccent;->retintTree(Landroid/content/Context;Landroid/view/View;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    .locals 1
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    new-instance p2, Lcom/rrs/dravion/ui/DravionAnimScale$L;
    invoke-direct {p2, p0, p1, p3}, Lcom/rrs/dravion/ui/DravionAnimScale$L;-><init>(Landroid/app/Activity;Landroid/view/View;I)V
    invoke-virtual {v0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :done
    return-void
.end method

.method private static seekBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    .locals 1
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    check-cast v0, Landroid/widget/SeekBar;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->lockSeek(Landroid/widget/SeekBar;)V
    new-instance p2, Lcom/rrs/dravion/ui/DravionAnimScale$L;
    invoke-direct {p2, p0, p1, p3}, Lcom/rrs/dravion/ui/DravionAnimScale$L;-><init>(Landroid/app/Activity;Landroid/view/View;I)V
    invoke-virtual {v0, p2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    :done
    return-void
.end method

.method private static textBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    .locals 1
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    check-cast v0, Landroid/widget/EditText;
    new-instance p2, Lcom/rrs/dravion/ui/DravionAnimScale$L;
    invoke-direct {p2, p0, p1, p3}, Lcom/rrs/dravion/ui/DravionAnimScale$L;-><init>(Landroid/app/Activity;Landroid/view/View;I)V
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
    :done
    return-void
.end method

.method public static bind(Landroid/app/Activity;Landroid/view/View;)V
    .locals 5
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    const-string v0, "dr_anim_card"
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    const-string v0, "dr_anim_w"
    const-string v1, "window_animation_scale"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->prefInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v0
    const-string v1, "dr_anim_t"
    const-string v2, "transition_animation_scale"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->prefInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v1
    const-string v2, "dr_anim_a"
    const-string v3, "animator_duration_scale"
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->prefInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v2
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->setAll(Landroid/app/Activity;Landroid/view/View;I)V
    const/4 v3, 0x1
    sput-boolean v3, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    const-string v3, "dr_anim_w_seek"
    invoke-static {p0, p1, v3, v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->setSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v3, "dr_anim_t_seek"
    invoke-static {p0, p1, v3, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->setSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v3, "dr_anim_a_seek"
    invoke-static {p0, p1, v3, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setSeek(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v3, "dr_anim_w_input"
    invoke-static {p0, p1, v3, v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->setInput(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v3, "dr_anim_t_input"
    invoke-static {p0, p1, v3, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->setInput(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v3, "dr_anim_a_input"
    invoke-static {p0, p1, v3, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->setInput(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const/4 v3, 0x0
    sput-boolean v3, Lcom/rrs/dravion/ui/DravionAnimScale;->syncing:Z
    const-string v0, "dr_anim_mode_simple"
    const/4 v1, 0x0
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_mode_adv"
    const/4 v1, 0x1
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_minus"
    const/4 v1, 0x2
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_plus"
    const/4 v1, 0x3
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_preset_fast"
    const/4 v1, 0x4
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_preset_smooth"
    const/4 v1, 0x5
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_preset_slow"
    const/4 v1, 0x6
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_reset"
    const/4 v1, 0x7
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_apply"
    const/16 v1, 0x8
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_w_minus"
    const/16 v1, 0xa
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_w_plus"
    const/16 v1, 0xb
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_t_minus"
    const/16 v1, 0xc
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_t_plus"
    const/16 v1, 0xd
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_a_minus"
    const/16 v1, 0xe
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_a_plus"
    const/16 v1, 0xf
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->click(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_seek"
    const/16 v1, 0x20
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->seekBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_w_seek"
    const/16 v1, 0x21
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->seekBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_t_seek"
    const/16 v1, 0x22
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->seekBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_a_seek"
    const/16 v1, 0x23
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->seekBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_input"
    const/16 v1, 0x20
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->textBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_w_input"
    const/16 v1, 0x21
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->textBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_t_input"
    const/16 v1, 0x22
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->textBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    const-string v0, "dr_anim_a_input"
    const/16 v1, 0x23
    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->textBind(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionAnimScale;->refresh(Landroid/app/Activity;Landroid/view/View;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static inputCenti(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)I
    .locals 1
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->view(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :def
    check-cast v0, Landroid/widget/EditText;
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    if-eqz v0, :def
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v0
    return v0
    :def
    const/16 v0, 0x64
    return v0
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    :try_start
    const/4 v0, 0x0
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static startApply(Landroid/app/Activity;Landroid/view/View;IIII)V
    .locals 7
    move-object v0, p0
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v4, p3
    move v5, p4
    move v6, p5
    invoke-static/range {v0 .. v6}, Lcom/rrs/dravion/ui/DravionAnimScale;->queueStart216(Landroid/content/Context;Landroid/app/Activity;Landroid/view/View;IIII)V
    return-void
.end method

# Fix216: in-flight guard. Ek Apply chal raha ho to dusra click
# naya thread/shell race nahi karega; latest values pending me
# queue honge, Run loop current ke baad unhe apply karega.
# Same values pending aaye to Run unhe drop kar deta hai.
.method public static claimOrQueue216(Landroid/app/Activity;Landroid/view/View;IIII)Z
    .locals 2
    const-class v0, Lcom/rrs/dravion/ui/DravionAnimScale;
    monitor-enter v0
    sget-boolean v1, Lcom/rrs/dravion/ui/DravionAnimScale;->applying:Z
    if-eqz v1, :claim216
    sput-object p0, Lcom/rrs/dravion/ui/DravionAnimScale;->pendAct216:Landroid/app/Activity;
    sput-object p1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendRoot216:Landroid/view/View;
    sput p2, Lcom/rrs/dravion/ui/DravionAnimScale;->pendW216:I
    sput p3, Lcom/rrs/dravion/ui/DravionAnimScale;->pendT216:I
    sput p4, Lcom/rrs/dravion/ui/DravionAnimScale;->pendA216:I
    sput p5, Lcom/rrs/dravion/ui/DravionAnimScale;->pendRestore216:I
    const/4 v1, 0x1
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pending216:Z
    const/4 v1, 0x0
    monitor-exit v0
    return v1
    :claim216
    const/4 v1, 0x1
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionAnimScale;->applying:Z
    monitor-exit v0
    return v1
.end method

# Pending hai to array[4] me bhar ke true (applying chalu rehta
# hai), nahi hai to applying release karke false.
.method public static takePending216([I)Z
    .locals 3
    const-class v0, Lcom/rrs/dravion/ui/DravionAnimScale;
    monitor-enter v0
    if-eqz p0, :release216
    array-length v1, p0
    const/4 v2, 0x4
    if-lt v1, v2, :release216
    sget-boolean v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pending216:Z
    if-eqz v1, :release216
    sget v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendW216:I
    const/4 v2, 0x0
    aput v1, p0, v2
    sget v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendT216:I
    const/4 v2, 0x1
    aput v1, p0, v2
    sget v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendA216:I
    const/4 v2, 0x2
    aput v1, p0, v2
    sget v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendRestore216:I
    const/4 v2, 0x3
    aput v1, p0, v2
    sget-object v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendAct216:Landroid/app/Activity;
    sput-object v1, Lcom/rrs/dravion/ui/DravionAnimScale;->nextAct216:Landroid/app/Activity;
    sget-object v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendRoot216:Landroid/view/View;
    sput-object v1, Lcom/rrs/dravion/ui/DravionAnimScale;->nextRoot216:Landroid/view/View;
    const/4 v1, 0x0
    sput-object v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendAct216:Landroid/app/Activity;
    sput-object v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendRoot216:Landroid/view/View;
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pending216:Z
    const/4 v1, 0x1
    monitor-exit v0
    return v1
    :release216
    const/4 v1, 0x0
    sput-object v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendAct216:Landroid/app/Activity;
    sput-object v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pendRoot216:Landroid/view/View;
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionAnimScale;->pending216:Z
    sput-boolean v1, Lcom/rrs/dravion/ui/DravionAnimScale;->applying:Z
    monitor-exit v0
    return v1
.end method

.method public static queueStart216(Landroid/content/Context;Landroid/app/Activity;Landroid/view/View;IIII)V
    .locals 9
    if-eqz p0, :done216
    :try216_start
    invoke-static/range {p1 .. p6}, Lcom/rrs/dravion/ui/DravionAnimScale;->claimOrQueue216(Landroid/app/Activity;Landroid/view/View;IIII)Z
    move-result v0
    if-eqz v0, :done216
    new-instance v0, Lcom/rrs/dravion/ui/DravionAnimScale$Run;
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move v4, p3
    move v5, p4
    move v6, p5
    move v7, p6
    invoke-direct/range {v0 .. v7}, Lcom/rrs/dravion/ui/DravionAnimScale$Run;-><init>(Landroid/content/Context;Landroid/app/Activity;Landroid/view/View;IIII)V
    new-instance v1, Ljava/lang/Thread;
    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try216_end
    .catchall {:try216_start .. :try216_end} :catch216
    goto :done216
    :catch216
    move-exception v0
    const/4 v0, 0x0
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAnimScale;->takePending216([I)Z
    :done216
    return-void
.end method

# Fix216: current scale readback (Settings.Global). Teeno values
# target ke barabar hon to true. Shell write se pehle aur shell
# capture fail ke baad dono jagah yahi proof hai.
.method public static currentMatches216(Landroid/content/Context;III)Z
    .locals 2
    const/4 v0, 0x0
    if-eqz p0, :done216
    :try216_start
    const-string v1, "window_animation_scale"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-ne v1, p1, :done216
    const-string v1, "transition_animation_scale"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-ne v1, p2, :done216
    const-string v1, "animator_duration_scale"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-ne v1, p3, :done216
    const/4 v0, 0x1
    :try216_end
    .catchall {:try216_start .. :try216_end} :catch216
    goto :done216
    :catch216
    move-exception v1
    const/4 v0, 0x0
    :done216
    return v0
.end method

# Prefs me applied values/flag save (already-applied aur shell
# success dono ke liye ek hi jagah).
.method public static saveApplied216(Landroid/content/Context;IIII)V
    .locals 3
    if-eqz p0, :done216
    :try216_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_anim_w"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_anim_t"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_anim_a"
    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_anim_applied"
    if-nez p4, :clear216
    const/4 v2, 0x1
    goto :put216
    :clear216
    const/4 v2, 0x0
    :put216
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try216_end
    .catchall {:try216_start .. :try216_end} :catch216
    goto :done216
    :catch216
    move-exception v0
    :done216
    return-void
.end method

# Fix159: after backup restore. Applied flag off = nothing to do.
# Wireless connected/Shizuku permission nahi hai to apply ki koshish bhi nahi, sirf
# log; restored dr_anim_w/t/a values prefs me yaad rehte hain.
.method public static applyRestored(Landroid/content/Context;)V
    .locals 9
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_anim_applied"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :done
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isConnected()Z
    move-result v1
    if-nez v1, :have_perm
    invoke-static {}, Lcom/rrs/dravion/shizuku/ShizukuAccess;->hasPermission()Z
    move-result v1
    if-nez v1, :have_perm
    const-string v1, "Backup restore: animation scale saved, not applied (Wireless not connected, Shizuku permission not granted)"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    goto :done
    :have_perm
    const-string v1, "dr_anim_w"
    const/16 v2, 0x64
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->prefInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v4
    invoke-static {v4}, Lcom/rrs/dravion/ui/DravionAnimScale;->clamp(I)I
    move-result v4
    const-string v1, "dr_anim_t"
    const/16 v2, 0x64
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->prefInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v5
    invoke-static {v5}, Lcom/rrs/dravion/ui/DravionAnimScale;->clamp(I)I
    move-result v5
    const-string v1, "dr_anim_a"
    const/16 v2, 0x64
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->prefInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result v6
    invoke-static {v6}, Lcom/rrs/dravion/ui/DravionAnimScale;->clamp(I)I
    move-result v6
    const/4 v7, 0x0
    move-object v1, p0
    const/4 v2, 0x0
    const/4 v3, 0x0
    invoke-static/range {v1 .. v7}, Lcom/rrs/dravion/ui/DravionAnimScale;->queueStart216(Landroid/content/Context;Landroid/app/Activity;Landroid/view/View;IIII)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static restoreOriginal(Landroid/content/Context;)V
    .locals 9
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_anim_applied"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :done
    const-string v1, "dr_anim_orig_w"
    const-string v2, "1.00"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v1
    const-string v2, "dr_anim_orig_t"
    const-string v3, "1.00"
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v2
    const-string v3, "dr_anim_orig_a"
    const-string v4, "1.00"
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v3
    move v4, v1
    move v5, v2
    move v6, v3
    const/4 v7, 0x1
    move-object v1, p0
    const/4 v2, 0x0
    const/4 v3, 0x0
    invoke-static/range {v1 .. v7}, Lcom/rrs/dravion/ui/DravionAnimScale;->queueStart216(Landroid/content/Context;Landroid/app/Activity;Landroid/view/View;IIII)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

# Fix207: Animation Scale Apply/Reset route. Wireless connected
# ho to pehle Wireless capture, readback validate, fail/mismatch
# pe Shizuku fallback (captureShizukuOnly existing semantics).
# Wireless connected na ho to seedha Shizuku/fallback route.
.method public static captureAnim207(Landroid/content/Context;Ljava/lang/String;III)Ljava/lang/String;
    .locals 6
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isConnected()Z
    move-result v0
    if-eqz v0, :shizuku207
    :try207_start
    const-string v0, "Animation scale: applying via connected Wireless"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1}, Lcom/rrs/dravion/wireless/DravionWireless;->capture(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :wire_fail207
    const-string v1, "\\s+"
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0x4
    if-lt v2, v3, :wire_fail207
    const/4 v2, 0x0
    aget-object v2, v1, v2
    const-string v3, "0"
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :rc_ok209
    const-string v3, "-1"
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :wire_fail207
    # Fix209: plain 5555 exit frame missing rc=-1; readback below is proof
    :rc_ok209
    const/4 v2, 0x1
    aget-object v2, v1, v2
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C
    move-result v3
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z
    move-result v3
    if-eqz v3, :wire_fail207
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v2
    if-ne v2, p2, :wire_fail207
    const/4 v2, 0x2
    aget-object v2, v1, v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v2
    if-ne v2, p3, :wire_fail207
    const/4 v2, 0x3
    aget-object v2, v1, v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v2
    if-ne v2, p4, :wire_fail207
    return-object v0
    :wire_fail207
    const-string v0, "Animation scale: Wireless capture failed/readback mismatch, falling back to Shizuku"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    goto :shizuku207
    :try207_end
    .catchall {:try207_start .. :try207_end} :catch207
    :catch207
    move-exception v0
    const-string v0, "Animation scale: Wireless exception, falling back to Shizuku"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :shizuku207
    invoke-static {p1}, Lcom/rrs/dravion/shizuku/ShizukuShell;->captureShizukuOnly(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static doApply(Landroid/content/Context;IIII)I
    .locals 10
    const/4 v0, 0x3
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    if-nez p4, :precheck216
    const-string v2, "dr_anim_applied"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-nez v2, :precheck216
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "window_animation_scale"
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v3
    const-string v4, "dr_anim_orig_w"
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "transition_animation_scale"
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v3
    const-string v4, "dr_anim_orig_t"
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "animator_duration_scale"
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->globalCenti(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v3
    const-string v4, "dr_anim_orig_a"
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :precheck216
    # Fix216: pehle current scale check. Same hai to shell write
    # skip, prefs save, already-applied result (4), fail nahi.
    invoke-static {p0, p1, p2, p3}, Lcom/rrs/dravion/ui/DravionAnimScale;->currentMatches216(Landroid/content/Context;III)Z
    move-result v2
    if-eqz v2, :shell
    invoke-static {p0, p1, p2, p3, p4}, Lcom/rrs/dravion/ui/DravionAnimScale;->saveApplied216(Landroid/content/Context;IIII)V
    const-string v2, "Animation scale already applied (same value, shell write skipped)"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v0, 0x4
    goto :try_end
    :shell
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "settings put global window_animation_scale "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "; settings put global transition_animation_scale "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "; settings put global animator_duration_scale "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "; settings get global window_animation_scale; settings get global transition_animation_scale; settings get global animator_duration_scale"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {p0, v2, p1, p2, p3}, Lcom/rrs/dravion/ui/DravionAnimScale;->captureAnim207(Landroid/content/Context;Ljava/lang/String;III)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :fail_shizuku
    const-string v3, "\\s+"
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v5
    array-length v3, v5
    const/4 v4, 0x4
    if-lt v3, v4, :fail_shell
    const/4 v3, 0x0
    aget-object v3, v5, v3
    const-string v4, "0"
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :rc_ok209b
    const-string v4, "-1"
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :fail_shell
    :rc_ok209b
    const/4 v3, 0x1
    aget-object v3, v5, v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v3
    if-ne v3, p1, :fail_shell
    const/4 v3, 0x2
    aget-object v3, v5, v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v3
    if-ne v3, p2, :fail_shell
    const/4 v3, 0x3
    aget-object v3, v5, v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAnimScale;->parse(Ljava/lang/String;)I
    move-result v3
    if-ne v3, p3, :fail_shell
    invoke-static {p0, p1, p2, p3, p4}, Lcom/rrs/dravion/ui/DravionAnimScale;->saveApplied216(Landroid/content/Context;IIII)V
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Animation scale applied w="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " t="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " a="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionAnimScale;->fmt(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v0, 0x0
    goto :try_end
    :fail_shizuku
    invoke-static {p0, p1, p2, p3}, Lcom/rrs/dravion/ui/DravionAnimScale;->currentMatches216(Landroid/content/Context;III)Z
    move-result v6
    if-nez v6, :post_ok216
    const/4 v0, 0x1
    const-string v2, "Animation scale failed: Wireless not connected and Shizuku not authorized (capture null)"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    goto :try_end
    :fail_shell
    # Fix216: capture rc/readback garbled ho (plain 5555 rc=-1,
    # race) par write lag gaya ho to readback proof = success.
    invoke-static {p0, p1, p2, p3}, Lcom/rrs/dravion/ui/DravionAnimScale;->currentMatches216(Landroid/content/Context;III)Z
    move-result v6
    if-nez v6, :post_ok216
    const/4 v0, 0x2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Animation scale failed: shell/readback capture="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    goto :try_end
    :post_ok216
    invoke-static {p0, p1, p2, p3, p4}, Lcom/rrs/dravion/ui/DravionAnimScale;->saveApplied216(Landroid/content/Context;IIII)V
    const-string v2, "Animation scale applied (readback confirmed after shell capture failure)"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v0, 0x0
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    invoke-static {p0, p1, p2, p3}, Lcom/rrs/dravion/ui/DravionAnimScale;->currentMatches216(Landroid/content/Context;III)Z
    move-result v6
    if-eqz v6, :catch_fail216
    invoke-static {p0, p1, p2, p3, p4}, Lcom/rrs/dravion/ui/DravionAnimScale;->saveApplied216(Landroid/content/Context;IIII)V
    const-string v2, "Animation scale applied (readback confirmed after exception)"
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v0, 0x0
    goto :done
    :catch_fail216
    const/4 v0, 0x3
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Animation scale failed: exception "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :done
    return v0
.end method
