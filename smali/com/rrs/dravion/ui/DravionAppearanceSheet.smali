.class public final Lcom/rrs/dravion/ui/DravionAppearanceSheet;
.super Ljava/lang/Object;
.source "DravionAppearanceSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.implements Landroid/content/DialogInterface$OnClickListener;


# static fields
.field private static final ACCENTS:[Ljava/lang/String;

.field private static final ANIMS:[Ljava/lang/String;

.field private static final GRIDS:[Ljava/lang/String;

.field private static final THEMES:[Ljava/lang/String;

.field private static final SHADOWS:[Ljava/lang/String;

.field private static final HAPTICS:[Ljava/lang/String;


# instance fields
.field private accentViews:[Landroid/widget/TextView;

.field private customAccentView:Landroid/widget/TextView;

.field private activity:Landroid/app/Activity;

.field private amoledRow:Landroid/view/View;

.field private amoledSub:Landroid/widget/TextView;

.field private amoledSwitch:Landroid/widget/Switch;

.field private animViews:[Landroid/widget/TextView;

.field private dialog:Landroid/app/Dialog;

.field private dynamicSwitch:Landroid/widget/Switch;

.field private dynamicRow:Landroid/view/View;




.field private gridViews:[Landroid/widget/TextView;

.field private motionRow:Landroid/view/View;

.field private motionSwitch:Landroid/widget/Switch;

.field private shadowViews:[Landroid/widget/TextView;

.field private hapticViews:[Landroid/widget/TextView;

.field private rippleRow:Landroid/view/View;

.field private rippleSwitch:Landroid/widget/Switch;

.field private hapticRow:Landroid/view/View;

.field private hapticSwitch:Landroid/widget/Switch;

.field private languageValue:Landroid/widget/TextView;

.field private languageValues:[Ljava/lang/String;

.field private root:Landroid/view/View;

.field private themeViews:[Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "dark"

    const-string v1, "system"

    const-string v2, "light"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->THEMES:[Ljava/lang/String;

    const-string v0, "default"

    const-string v1, "large"

    const-string v2, "compact"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->GRIDS:[Ljava/lang/String;

    const-string v0, "medium"

    const-string v1, "high"

    const-string v2, "low"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ANIMS:[Ljava/lang/String;

    const-string v0, "lime"    # Fix192 quick pick #ABFF19 (saves custom)
    const-string v1, "blue"
    const-string v2, "teal"
    const-string v3, "purple"
    const-string v4, "pink"
    const-string v5, "orange"
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ACCENTS:[Ljava/lang/String;

    const-string v0, "off"
    const-string v1, "subtle"
    const-string v2, "strong"
    const-string v3, "glow"
    filled-new-array/range {v0 .. v3}, [Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->SHADOWS:[Ljava/lang/String;
    const-string v0, "light"
    const-string v1, "medium"
    const-string v2, "strong"
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->HAPTICS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 2
    if-eqz p0, :end
    const-string v0, "Dravion"
    const-string v1, "Appearance sheet show"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_state_start
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Appearance opened accent="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " dynamic="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " theme="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " dark="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_state_end
    .catchall {:try_state_start .. :try_state_end} :state_catch
    goto :state_done
    :state_catch
    move-exception v0
    :state_done
    new-instance v0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;
    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;-><init>(Landroid/app/Activity;)V
    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->open()V
    :end
    return-void
.end method

.method private bind()V
    .locals 6

    const-string v0, "Dravion"
    const-string v1, "Appearance bind start"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "dr_back"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :after_back

    const-string v2, "Dravion"
    const-string v3, "Appearance bind dr_back"
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :after_back
    const/4 v0, 0x3

    new-array v1, v0, [Landroid/widget/TextView;

    const-string v2, "dr_theme_light"

    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "dr_theme_dark"

    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "dr_theme_system"

    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->themeViews:[Landroid/widget/TextView;

    new-array v1, v0, [Landroid/widget/TextView;

    const-string v2, "dr_grid_compact"

    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "dr_grid_default"

    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v1, v4

    const-string v2, "dr_grid_large"

    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v1, v5

    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->gridViews:[Landroid/widget/TextView;

    new-array v0, v0, [Landroid/widget/TextView;

    const-string v1, "dr_anim_low"

    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "dr_anim_medium"

    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "dr_anim_high"

    invoke-direct {p0, v1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v0, v5

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->animViews:[Landroid/widget/TextView;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->themeViews:[Landroid/widget/TextView;

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->bindSegment([Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->gridViews:[Landroid/widget/TextView;

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->grid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->bindSegment([Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->animViews:[Landroid/widget/TextView;

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->animation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->bindSegment([Landroid/widget/TextView;Ljava/lang/String;)V

    # Fix24: accent color circles
    const/4 v0, 0x6
    new-array v1, v0, [Landroid/widget/TextView;
    sget-object v2, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ACCENTS:[Ljava/lang/String;
    const/4 v3, 0x0
    :accent_bind_loop
    array-length v0, v2
    if-ge v3, v0, :accent_bind_done
    aget-object v0, v2, v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "dr_accent_"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    aput-object v0, v1, v3
    if-eqz v0, :accent_bind_next
    const/4 v4, 0x1
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setClickable(Z)V
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setFocusable(Z)V
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :accent_bind_next
    add-int/lit8 v3, v3, 0x1
    goto :accent_bind_loop
    :accent_bind_done
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->accentViews:[Landroid/widget/TextView;
    const-string v0, "dr_accent_custom"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->customAccentView:Landroid/widget/TextView;
    if-eqz v0, :custom_bind_done
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :custom_bind_done
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->updateAccentSelection()V

    const-string v0, "dr_amoled_row"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->amoledRow:Landroid/view/View;

    const-string v0, "dr_amoled_sub"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->amoledSub:Landroid/widget/TextView;

    const-string v0, "dr_amoled_switch"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->amoledSwitch:Landroid/widget/Switch;

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v0

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->amoledSwitch:Landroid/widget/Switch;

    if-eqz v1, :after_amoled_switch

    if-eqz v0, :amoled_off

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionUi;->amoled(Landroid/content/Context;)Z

    move-result v2

    goto :set_amoled

    :amoled_off
    const/4 v2, 0x0

    :set_amoled
    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setEnabled(Z)V

    const-string v3, "Dravion"
    const-string v4, "Appearance bind dr_amoled_switch"
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    invoke-virtual {v1, p0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :after_amoled_switch
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->amoledRow:Landroid/view/View;

    if-eqz v1, :after_amoled_row

    const/high16 v2, 0x3f000000    # 0.5f

    if-eqz v0, :row_alpha

    const/high16 v2, 0x3f800000    # 1.0f

    :row_alpha
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setClickable(Z)V

    if-eqz v0, :after_amoled_row

    const-string v3, "Dravion"
    const-string v4, "Appearance bind dr_amoled_row"
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :after_amoled_row
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->amoledSub:Landroid/widget/TextView;

    if-eqz v1, :after_amoled_sub

    if-eqz v0, :sub_off

    const-string v2, "dr_amoled_sub"

    const-string v3, "Pure black background"

    goto :sub_text

    :sub_off
    const-string v2, "dr_amoled_sub_disabled"

    const-string v3, "Pure black background (dark mode only)"

    :sub_text
    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v4, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :after_amoled_sub
    const-string v0, "dr_dynamic_switch"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dynamicSwitch:Landroid/widget/Switch;

    if-eqz v0, :after_dynamic

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-ge v1, v2, :dynamic_supported

    const/4 v1, 0x0

    goto :dynamic_support_ready

    :dynamic_supported
    const/4 v1, 0x1

    :dynamic_support_ready
    if-eqz v1, :dynamic_off

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z

    move-result v2

    goto :set_dynamic

    :dynamic_off
    const/4 v2, 0x0

    :set_dynamic
    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setEnabled(Z)V

    if-nez v1, :after_dynamic_alpha

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setAlpha(F)V

    :after_dynamic_alpha
    const-string v3, "Dravion"
    const-string v4, "Appearance bind dr_dynamic_switch"
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    invoke-virtual {v0, p0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :after_dynamic
    # Fix49: motion effects switch
    const-string v0, "dr_motion_row"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->motionRow:Landroid/view/View;
    if-eqz v0, :after_motion_row
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :after_motion_row
    const-string v0, "dr_motion_switch"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Switch;
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->motionSwitch:Landroid/widget/Switch;
    if-eqz v0, :after_motion_switch
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V
    invoke-virtual {v0, p0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    :after_motion_switch

    # Fix51: shadow segment (4), ripple switch, haptic switch+strength
    const/4 v0, 0x4
    new-array v1, v0, [Landroid/widget/TextView;
    const-string v2, "dr_shadow_off"
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    const/4 v3, 0x0
    aput-object v2, v1, v3
    const-string v2, "dr_shadow_subtle"
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    const/4 v3, 0x1
    aput-object v2, v1, v3
    const-string v2, "dr_shadow_strong"
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    const/4 v3, 0x2
    aput-object v2, v1, v3
    const-string v2, "dr_shadow_glow"
    invoke-direct {p0, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    const/4 v3, 0x3
    aput-object v2, v1, v3
    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->shadowViews:[Landroid/widget/TextView;
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v2, "dr_shadow_level"
    const-string v3, "glow"
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-direct {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->bindSegment([Landroid/widget/TextView;Ljava/lang/String;)V
    # Fix130: vibration strength slider, migrated position + value
    const-string v0, "dr_haptic_strength_seek"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :after_haptic_seek
    check-cast v0, Landroid/widget/SeekBar;
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMotion;->hapticStrength(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V
    const-string v3, "dr_haptic_strength_value"
    invoke-direct {p0, v3}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v3
    if-eqz v3, :haptic_listener
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "%"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :haptic_listener
    new-instance v4, Lcom/rrs/dravion/ui/DravionAppearanceSheet$HapticSeek;
    iget-object v5, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-direct {v4, v5, v3}, Lcom/rrs/dravion/ui/DravionAppearanceSheet$HapticSeek;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    # Fix140: same touch lock as picker sliders (page scroll steal)
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->lockSeek(Landroid/widget/SeekBar;)V
    :after_haptic_seek
    const-string v0, "dr_ripple_row"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->rippleRow:Landroid/view/View;
    if-eqz v0, :after_ripple_row
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :after_ripple_row
    const-string v0, "dr_ripple_switch"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Switch;
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->rippleSwitch:Landroid/widget/Switch;
    if-eqz v0, :after_ripple_switch
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMotion;->rippleEnabled(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V
    invoke-virtual {v0, p0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    :after_ripple_switch
    const-string v0, "dr_haptic_row"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticRow:Landroid/view/View;
    if-eqz v0, :after_haptic_row
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :after_haptic_row
    const-string v0, "dr_haptic_switch"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Switch;
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticSwitch:Landroid/widget/Switch;
    if-eqz v0, :after_haptic_switch
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionMotion;->hapticsEnabled(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V
    invoke-virtual {v0, p0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    :after_haptic_switch

    const-string v0, "dr_language_value"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->languageValue:Landroid/widget/TextView;

    const-string v0, "dr_language_row"

    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :after_language

    const-string v1, "Dravion"
    const-string v2, "Appearance bind dr_language_row"
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :after_language
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->updateLanguageLabel()V

    # Fix65 bug hunt: Dynamic card tappable like other switch cards
    const-string v0, "dr_dynamic_row"
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dynamicRow:Landroid/view/View;
    if-eqz v0, :after_dynamic_row
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :after_dynamic_row

    # Fix65 bug hunt: Shadow/Ripple/Haptic depend on Animations &
    # effects; dim + disable them when Motion is off so they do not
    # look like dead toggles.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :dependent_done
    const/high16 v1, 0x3f000000
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->rippleRow:Landroid/view/View;
    if-eqz v0, :dep_ripple_done
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/view/View;->setClickable(Z)V
    :dep_ripple_done
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->rippleSwitch:Landroid/widget/Switch;
    if-eqz v0, :dep_ripple_sw_done
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setEnabled(Z)V
    :dep_ripple_sw_done
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticRow:Landroid/view/View;
    if-eqz v0, :dep_haptic_done
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/view/View;->setClickable(Z)V
    :dep_haptic_done
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticSwitch:Landroid/widget/Switch;
    if-eqz v0, :dep_haptic_sw_done
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setEnabled(Z)V
    :dep_haptic_sw_done
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->shadowViews:[Landroid/widget/TextView;
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dimSegments([Landroid/widget/TextView;)V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticViews:[Landroid/widget/TextView;
    invoke-direct {p0, v0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dimSegments([Landroid/widget/TextView;)V
    :dependent_done

    return-void
.end method

.method private dimSegments([Landroid/widget/TextView;)V
    .locals 4
    if-eqz p1, :done
    const/4 v0, 0x0
    :loop
    array-length v1, p1
    if-ge v0, v1, :done
    aget-object v1, p1, v0
    if-eqz v1, :next
    const/high16 v2, 0x3f000000
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setClickable(Z)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V
    :next
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    return-void
.end method

.method private bindSegment([Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 6

    const-string v0, "Dravion"
    const-string v2, "Appearance bind segment"
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->themeViews:[Landroid/widget/TextView;

    if-ne p1, v0, :not_theme

    sget-object v1, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->THEMES:[Ljava/lang/String;

    goto :values_ready

    :not_theme
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->gridViews:[Landroid/widget/TextView;

    if-ne p1, v0, :not_grid

    sget-object v1, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->GRIDS:[Ljava/lang/String;

    goto :values_ready

    :not_grid
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->shadowViews:[Landroid/widget/TextView;
    if-ne p1, v0, :not_shadow
    sget-object v1, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->SHADOWS:[Ljava/lang/String;
    goto :values_ready
    :not_shadow
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticViews:[Landroid/widget/TextView;
    if-ne p1, v0, :not_haptic_seg
    sget-object v1, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->HAPTICS:[Ljava/lang/String;
    goto :values_ready
    :not_haptic_seg
    sget-object v1, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ANIMS:[Ljava/lang/String;

    :values_ready
    const/4 v0, 0x0

    const/4 v2, 0x0

    :find_loop
    array-length v3, v1

    if-ge v2, v3, :find_done

    aget-object v3, v1, v2

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :find_next

    move v0, v2

    :find_next
    add-int/lit8 v2, v2, 0x1

    goto :find_loop

    :find_done
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionUi;->select([Landroid/widget/TextView;I)V

    const/4 v0, 0x0

    :bind_loop
    array-length v1, p1

    if-ge v0, v1, :bind_done

    aget-object v2, p1, v0

    if-eqz v2, :bind_next

    const-string v3, "Dravion"
    const-string v4, "Appearance bind segment control"
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :bind_next
    add-int/lit8 v0, v0, 0x1

    goto :bind_loop

    :bind_done
    return-void
.end method

.method private chooseLanguage()V
    .locals 8

    sget-object v0, Lcom/rrs/dravion/ui/DravionUi;->LANGUAGE_VALUES:[Ljava/lang/String;

    array-length v1, v0

    new-array v1, v1, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    const-string v4, "dr_system_default"

    const-string v5, "System Default"

    invoke-static {v3, v4, v5}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v3, 0x1

    :label_loop
    array-length v4, v0

    if-ge v3, v4, :label_done

    sget-object v4, Lcom/rrs/dravion/ui/DravionUi;->LANGUAGE_NAMES:[Ljava/lang/String;

    array-length v5, v4

    if-ge v3, v5, :label_next

    aget-object v4, v4, v3

    aput-object v4, v1, v3

    :label_next
    add-int/lit8 v3, v3, 0x1

    goto :label_loop

    :label_done
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionUi;->language(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :selected_loop
    array-length v6, v0

    if-ge v5, v6, :selected_done

    aget-object v6, v0, v5

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :selected_next

    move v4, v5

    :selected_next
    add-int/lit8 v5, v5, 0x1

    goto :selected_loop

    :selected_done
    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->languageValues:[Ljava/lang/String;

    # Fix28: sheet picker instead of AlertDialog single-choice.
    :try_sheet_start
    const-string v6, "dr_language_title"
    const-string v7, "App Language"
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v3, v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-static {v3, v6, v1, v4, p0}, Lcom/rrs/dravion/ui/DravionRatePicker;->show(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)V
    :try_sheet_end
    .catchall {:try_sheet_start .. :try_sheet_end} :sheet_catch
    goto :sheet_done
    :sheet_catch
    move-exception v5
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    const-string v6, "language sheet"
    invoke-static {v3, v6, v5}, Lcom/rrs/dravion/ui/DravionDiag;->logError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    :sheet_done
    return-void
.end method

.method private contains([Landroid/widget/TextView;Landroid/view/View;)Z
    .locals 2

    const/4 v0, 0x0

    :loop
    array-length v1, p1

    if-ge v0, v1, :done

    aget-object v1, p1, v0

    if-eq v1, p2, :found

    add-int/lit8 v0, v0, 0x1

    goto :loop

    :found
    const/4 v0, 0x1

    return v0

    :done
    const/4 v0, 0x0

        return v0
.end method

.method private dismissAndRecreate()V
    .locals 3

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dialog:Landroid/app/Dialog;

    if-eqz v0, :no_dialog

    :try_start_0
    # Fix64: no sheet exit animation overlapping activity recreate
    # (duplicate ghost text). Zero window animations, then dismiss.
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :dismiss_now
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v1
    const/4 v2, 0x0
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v2
    invoke-virtual {v2, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :dismiss_now
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :no_dialog

    :catch_0
    move-exception v0

    :no_dialog
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    if-eqz v0, :end

    :try_start_1
    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :end

    :catch_1
    move-exception v0

    :end
    return-void
.end method

.method private handleSegment(Landroid/view/View;I)V
    .locals 7

    if-nez p2, :not_theme

    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->themeViews:[Landroid/widget/TextView;

    sget-object v4, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->THEMES:[Ljava/lang/String;

    const-string v5, "dr_theme"

    const/4 v6, 0x1

    goto :group_ready

    :not_theme
    const/4 v0, 0x1

    if-ne p2, v0, :not_grid

    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->gridViews:[Landroid/widget/TextView;

    sget-object v4, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->GRIDS:[Ljava/lang/String;

    const-string v5, "dr_grid_density"

    const/4 v6, 0x0

    goto :group_ready

    :not_grid
    const/4 v0, 0x2
    if-ne p2, v0, :not_anim_seg
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->animViews:[Landroid/widget/TextView;
    sget-object v4, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ANIMS:[Ljava/lang/String;
    const-string v5, "dr_animation"
    const/4 v6, 0x0
    goto :group_ready
    :not_anim_seg
    const/4 v0, 0x3
    if-ne p2, v0, :not_shadow_seg
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->shadowViews:[Landroid/widget/TextView;
    sget-object v4, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->SHADOWS:[Ljava/lang/String;
    const-string v5, "dr_shadow_level"
    const/4 v6, 0x1
    goto :group_ready
    :not_shadow_seg
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticViews:[Landroid/widget/TextView;
    sget-object v4, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->HAPTICS:[Ljava/lang/String;
    const-string v5, "dr_haptic_level"
    const/4 v6, 0x0

    :group_ready
    const/4 v0, 0x0

    const/4 v1, -0x1

    :loop
    array-length v2, v3

    if-ge v0, v2, :not_found

    aget-object v2, v3, v0

    if-eq v2, p1, :found

    add-int/lit8 v0, v0, 0x1

    goto :loop

    :found
    move v1, v0

    :not_found
    if-ltz v1, :end

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    aget-object v2, v4, v1

    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    check-cast p1, Landroid/widget/TextView;
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionPillToast;->showLabelApplied(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v3, v1}, Lcom/rrs/dravion/ui/DravionUi;->select([Landroid/widget/TextView;I)V

    if-eqz v6, :no_recreate

    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dismissAndRecreate()V

    return-void

    :no_recreate
    if-nez p2, :check_grid

    return-void

    :check_grid
    const/4 v0, 0x1

    if-ne p2, v0, :check_animation

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAppList;->applyGridColumns(Landroid/app/Activity;)V

    # Fix43: grid density applies live; no dismiss/recreate flash.
    return-void

    :check_animation
    const/4 v0, 0x2
    if-ne p2, v0, :end
    invoke-static {}, Lcom/rrs/dravion/ui/DravionMainUi;->refreshAnimation()V

    # Fix43: animation intensity applies live; no dismiss/recreate.

    :end
    return-void
.end method

.method private open()V
    .locals 10

    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dialog:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "dravion_appearance"

    const-string v3, "layout"

    iget-object v4, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1
    if-eqz v1, :missing_layout

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->root:Landroid/view/View;

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    const-string v4, "dr_no_sheet_bg_fix125"

    invoke-static {v2, v4}, Lcom/rrs/dravion/ui/DravionUi;->drawableId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :no_background

    :try_start_0
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :no_background

    :catch_0
    move-exception v2

    :no_background
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    const v4, 0x3f800000    # Fix125 full page height

    mul-float/2addr v2, v4

    float-to-int v2, v2

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    :try_start_1
    invoke-virtual {v0, v1, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v0, v5}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->bind()V

    # Fix125: Appearance is a full page, not a bottom sheet. The
    # Material library is obfuscated, so guardSheet reflection
    # (getBehavior/setDraggable) never matched and sheet drag kept
    # stealing upward scroll + taps on device (ghost duplication).
    # Plain full-screen Dialog: no behavior, NestedScrollView
    # scrolls both ways, back arrow/system back dismisses.
    :try_page_start
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v2
    if-eqz v2, :page_done
    const/4 v3, -0x1
    invoke-virtual {v2, v3, v3}, Landroid/view/Window;->setLayout(II)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/Window;->setWindowAnimations(I)V
    const/4 v3, 0x0
    int-to-float v3, v3
    invoke-virtual {v2, v3}, Landroid/view/Window;->setDimAmount(F)V
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    const-string v4, "drWindow"
    const/4 v5, 0x0
    const v6, -0xc0a14
    invoke-static {v3, v4, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v3
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct {v4, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual {v2, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :page_done
    :try_page_end
    .catchall {:try_page_start .. :try_page_end} :page_catch
    goto :page_show
    :page_catch
    move-exception v2
    :page_show
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionAccent;->retintDialog(Landroid/app/Dialog;)V
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionMotion;->applyDialog(Landroid/app/Dialog;)V

    goto :end

    :catch_1
    move-exception v0

    const-string v1, "Dravion"
    const-string v2, "Appearance sheet open failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :end

    :missing_layout
    const-string v0, "Dravion"
    const-string v1, "Appearance layout dravion_appearance is missing"
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :end
    return-void
.end method

.method private text(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->view(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :not_text

    check-cast v0, Landroid/widget/TextView;

    return-object v0

    :not_text
    const/4 v0, 0x0

    return-object v0
.end method

.method private updateLanguageLabel()V
    .locals 2

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->languageValue:Landroid/widget/TextView;

    if-eqz v0, :end

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->languageLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :end
    return-void
.end method

.method private view(Ljava/lang/String;)Landroid/view/View;
    .locals 4

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->root:Landroid/view/View;
    if-eqz v0, :null_root

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v0, p1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :null_view

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->root:Landroid/view/View;
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    goto :log_bind

    :null_root
    :null_view
    const/4 v2, 0x0

    :log_bind
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Appearance bind "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " found="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    if-eqz v2, :bind_missing
    const-string v1, "true"
    goto :bind_append
    :bind_missing
    const-string v1, "false"
    :bind_append
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Dravion"
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    move-object v0, v2
    return-object v0
.end method


# virtual methods
.method private handleAccent(Landroid/view/View;)V
    .locals 5

    # Fix49: swatch pop
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v3, p1}, Lcom/rrs/dravion/ui/DravionMotion;->pop(Landroid/content/Context;Landroid/view/View;)V
    # Fix24: persist accent, turn Dynamic Colors off, apply immediately.
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->accentViews:[Landroid/widget/TextView;
    if-eqz v0, :end
    sget-object v1, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ACCENTS:[Ljava/lang/String;
    const/4 v2, 0x0
    :loop
    array-length v3, v0
    if-ge v2, v3, :end
    aget-object v3, v0, v2
    if-ne v3, p1, :next
    # Fix127: log every preset accent tap with its name.
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    if-eqz v3, :tap_log_done
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Accent tap: "
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    sget-object v1, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ACCENTS:[Ljava/lang/String;
    aget-object v1, v1, v2
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    sget-object v1, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ACCENTS:[Ljava/lang/String;
    :tap_log_done
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v3
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    aget-object v4, v1, v2
    # Fix192: first two quick picks save exact custom colours
    # (#ABFF19 / #0042FF), not the old lime/blue presets.
    const/4 v1, 0x1
    if-gt v2, v1, :preset_name
    const-string v4, "custom"
    :preset_name
    const-string v1, "dr_accent"
    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    # Fix192: quick picks save exact #ABFF19 / #0042FF.
    if-nez v2, :check_blue_pick
    const-string v1, "dr_accent_custom"
    const v4, -0x5400e7
    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    goto :not_neon_pick
    :check_blue_pick
    const/4 v1, 0x1
    if-ne v2, v1, :not_neon_pick
    const-string v1, "dr_accent_custom"
    const v4, -0xffbd01
    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    :not_neon_pick
    const-string v1, "dr_dynamic"
    const/4 v4, 0x0
    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    # Fix124: commit (not async apply), drop cached palette, retint
    # the live activity immediately, log to Diagnostics, then the
    # existing dismiss+recreate applies overlays everywhere.
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v3
    invoke-static {}, Lcom/rrs/dravion/ui/DravionAccent;->invalidatePalette()V
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    if-eqz v3, :accent_log_done
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Accent applied: "
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ACCENTS:[Ljava/lang/String;
    aget-object v4, v1, v2
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, " (dynamic off) primary=#"
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v4
    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v3, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionAccent;->retintActivity(Landroid/app/Activity;)V
    :accent_log_done
    # Fix125: show Dynamic OFF in sheet immediately (no listener fire)
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dynamicSwitch:Landroid/widget/Switch;
    if-eqz v3, :dyn_visual_done
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setChecked(Z)V
    :dyn_visual_done
    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    const-string v4, "Accent applied"
    invoke-static {v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->updateAccentSelection()V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dismissAndRecreate()V
    return-void
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :end
    return-void
.end method

.method private updateAccentSelection()V
    .locals 10

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->accentViews:[Landroid/widget/TextView;
    if-eqz v0, :end
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    if-eqz v1, :end
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    # Fix125: Dynamic ON = accent circles dimmed, no check (truthful)
    iget-object v9, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v9}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v9
    sget-object v2, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->ACCENTS:[Ljava/lang/String;
    const/4 v3, 0x0
    :loop
    array-length v4, v0
    if-ge v3, v4, :end
    aget-object v4, v0, v3
    if-eqz v4, :next
    aget-object v5, v2, v3
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    # Fix192: first two circles are exact custom colours; check
    # only when saved custom colour matches that circle.
    const/4 v6, 0x1
    if-gt v3, v6, :sel_done
    const-string v6, "custom"
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :sel_done
    iget-object v6, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v6}, Lcom/rrs/dravion/ui/DravionAccent;->rawCustom(Landroid/content/Context;)I
    move-result v6
    if-nez v3, :exp_blue
    const v7, -0x5400e7
    goto :sel_cmp
    :exp_blue
    const v7, -0xffbd01
    :sel_cmp
    if-eq v6, v7, :sel_yes
    const/4 v5, 0x0
    goto :sel_done
    :sel_yes
    const/4 v5, 0x1
    :sel_done
    # Fix127 (user decision): accent circles are NEVER greyed out.
    # Full colour + clickable even while Dynamic is ON; tapping one
    # turns Dynamic OFF automatically and applies the accent.
    # Check mark only when the accent is really active (Dynamic OFF).
    const/high16 v6, 0x3f800000
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setAlpha(F)V
    if-eqz v9, :dyn_alpha_done
    const/4 v5, 0x0
    :dyn_alpha_done
    if-eqz v5, :unselected
    const-string v6, "✓"
    goto :set_check
    :unselected
    const-string v6, ""
    :set_check
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "dr_accent_"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    aget-object v7, v2, v3
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    if-eqz v5, :name_ready
    const-string v7, "_selected"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    :name_ready
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    iget-object v7, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-virtual {v7}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v7
    const-string v8, "drawable"
    iget-object v5, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-virtual {v5}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v7, v6, v8, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
    if-eqz v5, :next
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackgroundResource(I)V
    :next
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :end
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->updateCustomAccent()V
    return-void
.end method

.method private updateCustomAccent()V
    .locals 6
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->customAccentView:Landroid/widget/TextView;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    if-eqz v1, :done
    # Fix127: custom circle full colour always, never greyed out.
    const/high16 v3, 0x3f800000
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAlpha(F)V
    :try_start
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "custom"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :unselected
    # Fix126: no check while Dynamic ON (saved, not applied)
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :custom_check
    const-string v2, ""
    goto :custom_check_set
    :custom_check
    const-string v2, "\u2713"
    :custom_check_set
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionAccent;->rawCustom(Landroid/content/Context;)I
    move-result v2
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionAccent;->onColor(I)I
    move-result v3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v4, 0x1
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :custom_bg_apply
    const-string v2, "colorOnBackground"
    const/4 v4, 0x0
    const v5, -0xe4e0ea
    invoke-static {v1, v2, v4, v5}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v2
    const/4 v4, 0x3
    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v3, v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    :custom_bg_apply
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    goto :try_end
    :unselected
    const-string v2, "+"
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v2, -0x1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const-string v2, "dr_accent_custom"
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->drawableId(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :try_end
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8

    if-eqz p1, :end
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Appearance tap id="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Dravion"
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    const-string v2, "dr_back"

    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eq v0, v1, :dismiss

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->themeViews:[Landroid/widget/TextView;

    invoke-direct {p0, v2, p1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->contains([Landroid/widget/TextView;Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :not_theme

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->handleSegment(Landroid/view/View;I)V

    return-void

    :not_theme
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->gridViews:[Landroid/widget/TextView;

    invoke-direct {p0, v2, p1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->contains([Landroid/widget/TextView;Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :not_grid

    const/4 v2, 0x1

    invoke-direct {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->handleSegment(Landroid/view/View;I)V

    return-void

    :not_grid
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->animViews:[Landroid/widget/TextView;

    invoke-direct {p0, v2, p1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->contains([Landroid/widget/TextView;Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :not_anim

    const/4 v2, 0x2

    invoke-direct {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->handleSegment(Landroid/view/View;I)V

    return-void

    :not_anim
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->shadowViews:[Landroid/widget/TextView;
    if-eqz v2, :not_shadow_click
    invoke-direct {p0, v2, p1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->contains([Landroid/widget/TextView;Landroid/view/View;)Z
    move-result v2
    if-eqz v2, :not_shadow_click
    const/4 v2, 0x3
    invoke-direct {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->handleSegment(Landroid/view/View;I)V
    return-void
    :not_shadow_click
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticViews:[Landroid/widget/TextView;
    if-eqz v2, :not_haptic_click
    invoke-direct {p0, v2, p1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->contains([Landroid/widget/TextView;Landroid/view/View;)Z
    move-result v2
    if-eqz v2, :not_haptic_click
    const/4 v2, 0x4
    invoke-direct {p0, p1, v2}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->handleSegment(Landroid/view/View;I)V
    return-void
    :not_haptic_click
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->rippleRow:Landroid/view/View;
    if-ne p1, v1, :not_ripple_row
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->rippleSwitch:Landroid/widget/Switch;
    if-eqz v1, :end
    invoke-virtual {v1}, Landroid/widget/Switch;->toggle()V
    return-void
    :not_ripple_row
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticRow:Landroid/view/View;
    if-ne p1, v1, :not_haptic_row
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticSwitch:Landroid/widget/Switch;
    if-eqz v1, :end
    invoke-virtual {v1}, Landroid/widget/Switch;->toggle()V
    return-void
    :not_haptic_row
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->customAccentView:Landroid/widget/TextView;
    if-ne p1, v2, :not_custom_accent
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    const-string v3, "Accent tap: custom"
    invoke-static {v2, v3}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionColorPicker;->show(Landroid/app/Activity;)V
    return-void
    :not_custom_accent
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->accentViews:[Landroid/widget/TextView;
    if-eqz v2, :not_accent
    invoke-direct {p0, v2, p1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->contains([Landroid/widget/TextView;Landroid/view/View;)Z
    move-result v2
    if-eqz v2, :not_accent
    invoke-direct {p0, p1}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->handleAccent(Landroid/view/View;)V
    return-void

    :not_accent
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    const-string v2, "dr_language_row"

    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :not_language

    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->chooseLanguage()V

    return-void

    :not_language
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dynamicRow:Landroid/view/View;
    if-ne p1, v1, :not_dynamic_row
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dynamicSwitch:Landroid/widget/Switch;
    if-eqz v1, :end
    invoke-virtual {v1}, Landroid/widget/Switch;->toggle()V
    return-void
    :not_dynamic_row
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->motionRow:Landroid/view/View;
    if-ne p1, v1, :not_motion_row
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->motionSwitch:Landroid/widget/Switch;
    if-eqz v1, :end
    invoke-virtual {v1}, Landroid/widget/Switch;->toggle()V
    return-void
    :not_motion_row
    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->amoledRow:Landroid/view/View;

    if-ne p1, v1, :end

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->amoledSwitch:Landroid/widget/Switch;

    if-eqz v1, :end

    invoke-virtual {v1}, Landroid/widget/Switch;->toggle()V

    return-void

    :dismiss
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dialog:Landroid/app/Dialog;

    if-eqz v0, :end

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :end
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 5

    if-eqz p1, :end
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Appearance switch tap id="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " checked="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Dravion"
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->motionSwitch:Landroid/widget/Switch;
    if-ne p1, v0, :check_ripple_switch
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_motion_fx"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    const-string v1, "Motion effects"
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dismissAndRecreate()V
    return-void
    :check_ripple_switch
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->rippleSwitch:Landroid/widget/Switch;
    if-ne p1, v0, :check_haptic_switch
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_ripple_fx"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    const-string v1, "Ripple effects"
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dismissAndRecreate()V
    return-void
    :check_haptic_switch
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->hapticSwitch:Landroid/widget/Switch;
    if-ne p1, v0, :check_amoled
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_haptic_fx"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    const-string v1, "Vibration"
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    # Fix65 bug hunt: haptics are read live by Touch; no sheet close /
    # activity recreate needed for this toggle.
    return-void
    :check_amoled
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->amoledSwitch:Landroid/widget/Switch;

    if-ne p1, v0, :check_dynamic

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :dark_ok

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void

    :dark_ok
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dr_amoled"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    const-string v1, "AMOLED"
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dismissAndRecreate()V

    return-void

    :check_dynamic
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dynamicSwitch:Landroid/widget/Switch;

    if-ne p1, v0, :end

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :dynamic_ok

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    const-string v1, "dr_dynamic_unavailable"

    const-string v2, "Dynamic colors need Android 12 or newer. The olive palette stays active."

    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :dynamic_ok
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dr_dynamic"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    # Fix124: commit + palette invalidate + Diagnostics log. Turning
    # Dynamic OFF brings the saved accent back via overlay+retint on
    # recreate; turning it ON overrides the saved accent until off.
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    invoke-static {}, Lcom/rrs/dravion/ui/DravionAccent;->invalidatePalette()V

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    if-eqz v0, :dynamic_log_done

    if-eqz p2, :dynamic_off_log

    const-string v1, "Dynamic colors ON (saved accent overridden)"

    goto :dynamic_log_ready

    :dynamic_off_log
    const-string v1, "Dynamic colors OFF (saved accent restored)"

    :dynamic_log_ready
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    :dynamic_log_done
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;
    const-string v1, "Dynamic colours"
    invoke-static {v0, v1, p2}, Lcom/rrs/dravion/ui/DravionPillToast;->showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dismissAndRecreate()V

    :end
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const-string v0, "Dravion"
    const-string v1, "Appearance language option tapped"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->languageValues:[Ljava/lang/String;

    if-eqz v0, :end

    if-ltz p2, :end

    array-length v1, v0

    if-ge p2, v1, :end

    aget-object v1, v0, p2

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->dialog:Landroid/app/Dialog;

    if-eqz v0, :no_sheet

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :no_sheet
    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionAppearanceSheet;->activity:Landroid/app/Activity;

    invoke-static {v2, v1}, Lcom/rrs/dravion/ui/DravionUi;->setLanguage(Landroid/app/Activity;Ljava/lang/String;)V
    const-string v1, "Language applied"
    invoke-static {v2, v1}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :end
    return-void
.end method
