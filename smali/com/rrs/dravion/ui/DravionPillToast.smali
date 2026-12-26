.class public Lcom/rrs/dravion/ui/DravionPillToast;
.super Ljava/lang/Object;
.source "DravionPillToast.java"

# Fix216: ek shared toast helper, saare app toast pull-refresh
# waveform pill style me. Surface drCard accent-mapped (WavePill
# refreshColors jaisa), 20dp fully-rounded, accent waveform left,
# colorOnBackground 13sp semibold text, Light me soft 2dp
# elevation (Motion shadows on ho to), Dark/AMOLED elevation 0.
# AMOLED surface #0C0C0C / text #EDEDED. Non-Activity context
# (service/app) pe theme defaults (dr_card/dr_text base) taaki
# dark me light pill na aaye. Plain makeText sirf yahi fallback
# hai agar pill view banane me exception aaye.
# Fix217: duplicate nahi - same message 2.5s ke andar dobara
# post nahi hota (pehla wala hi dikhta hai), alag message aaye
# to purana toast cancel karke naya replace karta hai. Wave
# pull-refresh loading jaisi animated hai, inset ke saath taaki
# upar se kata na dikhe.
# Fix218: wave 30x18dp chhota, clip on, andar fit; slow
# ek baar draw phir hold, repeat nahi.

.field private static current217:Landroid/widget/Toast;
.field private static lastMsg217:Ljava/lang/String;
.field private static lastAt217:J

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 12
    if-eqz p0, :done
    if-eqz p1, :done
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    if-eq v0, v1, :main
    new-instance v0, Landroid/os/Handler;
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v1, Lcom/rrs/dravion/ui/DravionPillToast$Run;
    invoke-direct {v1, p0, p1, p2}, Lcom/rrs/dravion/ui/DravionPillToast$Run;-><init>(Landroid/content/Context;Ljava/lang/String;I)V
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
    :main
    # Fix217 dedupe/replace (main thread only, post hoke aata hai)
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v9
    sget-object v8, Lcom/rrs/dravion/ui/DravionPillToast;->lastMsg217:Ljava/lang/String;
    if-eqz v8, :not_dup217
    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :not_dup217
    sget-wide v7, Lcom/rrs/dravion/ui/DravionPillToast;->lastAt217:J
    sub-long v7, v9, v7
    const-wide/16 v9, 0x9c4
    cmp-long v8, v7, v9
    if-gez v8, :not_dup217
    # same message abhi dikh raha hai, dobara post nahi
    return-void
    :not_dup217
    sget-object v8, Lcom/rrs/dravion/ui/DravionPillToast;->current217:Landroid/widget/Toast;
    if-eqz v8, :no_prev217
    :try_cancel217
    invoke-virtual {v8}, Landroid/widget/Toast;->cancel()V
    :try_cancel217_end
    .catchall {:try_cancel217 .. :try_cancel217_end} :catch_cancel217
    goto :no_prev217
    :catch_cancel217
    move-exception v8
    :no_prev217
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v9
    sput-wide v9, Lcom/rrs/dravion/ui/DravionPillToast;->lastAt217:J
    sput-object p1, Lcom/rrs/dravion/ui/DravionPillToast;->lastMsg217:Ljava/lang/String;
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v1
    # v2 = surface, v3 = text colour
    if-eqz v1, :not_amoled
    const v2, -15987700
    const v3, -1184275
    goto :colours_done
    :not_amoled
    if-eqz v0, :light_defaults
    const v2, -14472675
    const v3, -1445920
    goto :maybe_attr
    :light_defaults
    const v2, -1577509
    const v3, -15262703
    :maybe_attr
    instance-of v4, p0, Landroid/app/Activity;
    if-eqz v4, :map_surface
    const-string v4, "drCard"
    const/4 v5, 0x0
    invoke-static {p0, v4, v5, v2}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v2
    const-string v4, "colorOnBackground"
    const/4 v5, 0x0
    invoke-static {p0, v4, v5, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v3
    :map_surface
    const/4 v4, 0x0
    invoke-static {p0, v2, v4}, Lcom/rrs/dravion/ui/DravionAccent;->mapColor(Landroid/content/Context;II)I
    move-result v2
    :colours_done
    # root pill
    new-instance v4, Landroid/widget/LinearLayout;
    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v5, 0x0
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v5, 0x10
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->setClipChildren(Z)V
    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->setClipToPadding(Z)V
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v6, 0x0
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v6
    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v6
    iget v6, v6, Landroid/util/DisplayMetrics;->density:F
    const/high16 v7, 0x41a00000
    mul-float v7, v7, v6
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v5, 0xe
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    const/16 v6, 0xa
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v6
    const/16 v7, 0x10
    invoke-static {p0, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v7
    invoke-virtual {v4, v5, v6, v7, v6}, Landroid/view/View;->setPadding(IIII)V
    invoke-virtual {v4, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Landroid/view/View;->setAccessibilityLiveRegion(I)V
    # elevation: Light + Motion shadows only, WavePill jaisa
    const/4 v5, 0x0
    int-to-float v5, v5
    if-nez v0, :elev_apply
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->enabled(Landroid/content/Context;)Z
    move-result v6
    if-eqz v6, :elev_apply
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionMotion;->shadowLevel(Landroid/content/Context;)I
    move-result v6
    if-eqz v6, :elev_apply
    const/4 v6, 0x2
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v6
    int-to-float v5, v6
    :elev_apply
    invoke-virtual {v4, v5}, Landroid/view/View;->setElevation(F)V
    # waveform left
    new-instance v5, Lcom/rrs/dravion/ui/DravionPillToast$Wave;
    invoke-direct {v5, p0}, Lcom/rrs/dravion/ui/DravionPillToast$Wave;-><init>(Landroid/content/Context;)V
    const/16 v6, 0x1e
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v6
    const/16 v7, 0x12
    invoke-static {p0, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v7
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v6, 0x8
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v6
    iput v6, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    invoke-virtual {v4, v5, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # message text
    new-instance v5, Landroid/widget/TextView;
    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v6, 0x41500000
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V
    const/4 v6, 0x0
    const/16 v7, 0x258
    invoke-static {p0, v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->font(Landroid/content/Context;ZI)Landroid/graphics/Typeface;
    move-result-object v6
    if-eqz v6, :font_done
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :font_done
    const/16 v6, 0x12c
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v6
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxWidth(I)V
    const/4 v6, -0x2
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v4, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # toast window
    new-instance v5, Landroid/widget/Toast;
    invoke-direct {v5, p0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V
    invoke-virtual {v5, v4}, Landroid/widget/Toast;->setView(Landroid/view/View;)V
    invoke-virtual {v5, p2}, Landroid/widget/Toast;->setDuration(I)V
    const/16 v6, 0x51
    const/4 v7, 0x0
    const/16 v8, 0x48
    invoke-static {p0, v8}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v8
    invoke-virtual {v5, v6, v7, v8}, Landroid/widget/Toast;->setGravity(III)V
    sput-object v5, Lcom/rrs/dravion/ui/DravionPillToast;->current217:Landroid/widget/Toast;
    invoke-virtual {v5}, Landroid/widget/Toast;->show()V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :try_fb
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    sput-object v0, Lcom/rrs/dravion/ui/DravionPillToast;->current217:Landroid/widget/Toast;
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_fb_end
    .catchall {:try_fb .. :try_fb_end} :catch_fb
    goto :done
    :catch_fb
    move-exception v0
    :done
    return-void
.end method

# Fix219: har perform/action ke baad same pill, applied info ke
# saath. Rate: 60Hz applied / 90Hz applied / 120Hz applied /
# Auto applied (0 ya -1), category-default MAX alag label.
# Manual action only - auto foreground dispatch pe pill nahi
# (spam hota), dedupe/replace Fix217 wala hi.
.method public static showRate(Landroid/content/Context;I)V
    .locals 3
    if-eqz p0, :done219
    const v0, 0x7fffffff
    if-ne p1, v0, :not_cat219
    const-string v0, "Category rate applied"
    goto :show219
    :not_cat219
    if-gtz p1, :hz219
    const-string v0, "Auto applied"
    goto :show219
    :hz219
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "Hz applied"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    :show219
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    :done219
    return-void
.end method

.method public static showOnOff(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 3
    if-eqz p0, :done219
    if-eqz p1, :done219
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    if-eqz p2, :off219
    const-string v1, " ON"
    goto :join219
    :off219
    const-string v1, " OFF"
    :join219
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    :done219
    return-void
.end method

.method public static showLabelApplied(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    if-eqz p0, :done219
    if-eqz p1, :done219
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " applied"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V
    :done219
    return-void
.end method
