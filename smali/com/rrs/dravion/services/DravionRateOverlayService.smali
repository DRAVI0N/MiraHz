.class public Lcom/rrs/dravion/services/DravionRateOverlayService;
.super Landroid/app/Service;
.source "DravionRateOverlayService.java"

# Fix90: own refresh-rate overlay fallback when SurfaceFlinger transact
# 1034 is denied to shell (Operation not permitted on ColorOS).
# Small top-left, non-touchable, non-focusable.
# Fix91: Display.getRefreshRate() only reports the display MODE rate
# (e.g. 90/120), not the panel's actual LTPO rate, which can drop to
# 1Hz when idle. So measure real frame intervals with Choreographer in
# short bursts (~250ms sample, then a scheduled 700-950ms rest with
# no frame callback posted), smooth, snap to common rates, and decay
# toward 1Hz when frames stop arriving. Round 2: the old 500ms ticker
# restarted a 400ms burst after only ~100ms rest (~80% duty), which
# could keep the LTPO panel awake; nextSampleWall now gates restarts.
# Fix92: user reports minimum now 60Hz. Posting frame callbacks is a
# content vote that can hold render rate at 60, and averaging a burst
# dilutes the first long idle interval. Rest is now 2.2-2.45s, the
# first/longest interval can win for low rates, timeout is 1.6s so
# 1-10Hz can deliver a real interval, and a throttled Shizuku
# dumpsys-display probe (only while shown <=60Hz, 8s apart) can
# supply a below-60 render rate when ColorOS exposes one. Overlay
# follows theme/accent and is draggable; position persists as
# permille of screen size (rotation/resize safe, backup included).
# Fix94: size (8..32sp) + colour hue (-1 theme) sliders in Settings;
# theme key includes both so the 250ms tick applies them live, auto
# shadow by text luminance. Font/transparent/drag unchanged.
# Fix93: user font (assets/dravion_bold.ttf), transparent label
# (no background, no rim/stroke; theme text colour + soft shadow
# for readability), wider dumpsys render-rate field probe.
# Round 2 (verifier FAIL): a fresh below-60 dumpsys value could
# override a real 90/120 frame sample for up to 8s (no probe runs
# while shown >60 to clear it), and the saved drag position was
# only applied in onCreate, so rotation / backup-restore while the
# overlay was running never reapplied it (tick only clamped). Now
# any >60 sample clears the dumpsys value and is never overridden
# (only the ambiguous exactly-60 sample can be), a dumpsys result
# arriving while shown >60 is discarded, and tick reapplies the
# saved permille whenever it or the screen size changes.

.field public static running:Z

.field private wm:Landroid/view/WindowManager;

.field private label:Landroid/widget/TextView;

.field public handler:Landroid/os/Handler;

.field private ticker:Ljava/lang/Runnable;

.field private lastText:Ljava/lang/String;

.field public choreographer:Landroid/view/Choreographer;

.field public frameCb:Landroid/view/Choreographer$FrameCallback;

.field public sampling:Z

.field public sampleFirstNs:J

.field public sampleLastNs:J

.field public sampleFrames:I

.field public sampleStartWall:J

.field public nextSampleWall:J

.field public smoothedFps:F

.field public displayedHz:I

.field public params:Landroid/view/WindowManager$LayoutParams;

.field public lastThemeKey:Ljava/lang/String;

.field public firstIntervalNs:J

.field public longestIntervalNs:J

.field public downRawX:F

.field public downRawY:F

.field public startX:I

.field public startY:I

.field public dragging:Z

# Fix116 overlay engine state
.field public panelBusy:Z
.field public nextPanelWall:J
.field public panelHz:I
.field public activeEngine:Ljava/lang/String;
.field public lastPanelLog:Ljava/lang/String;
.field public dumpBusy:Z

.field public nextDumpWall:J

.field public dumpHz:I

.field public dumpWall:J

.field public lastPosPermilleX:I

.field public lastPosPermilleY:I

.field public lastScreenW:I

.field public lastScreenH:I

# Fix155 overlay options + panel retry state
.field public panelFails:I
.field public panelToastShown:Z
.field public lastChangeWall:J

# Fix204: theme-key rebuild throttle (tick is 100ms now)
.field public lastThemeCheckWall:J

.field public lastAlpha:F
.field public baseTextColor:I

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Landroid/app/Service;-><init>()V
    return-void
.end method

.method public static canDraw(Landroid/content/Context;)Z
    .registers 3
    const/4 v0, 0x0
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z
    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/4 v0, 0x0
    :done
    return v0
.end method

.method public static start(Landroid/content/Context;)Z
    .registers 4
    const/4 v0, 0x0
    if-eqz p0, :done
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->canDraw(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :done
    :try_start
    new-instance v1, Landroid/content/Intent;
    const-class v2, Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    const/4 v0, 0x1
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/4 v0, 0x0
    :done
    return v0
.end method

.method public static stop(Landroid/content/Context;)V
    .registers 3
    if-eqz p0, :done
    :try_start
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/rrs/dravion/services/DravionRateOverlayService;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static sync(Landroid/content/Context;)V
    .registers 4
    # Restore/stop the own overlay from the persisted choice. Called from
    # engine sync (app open, boot via engine, accessibility ticks).
    if-eqz p0, :done
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_show_refresh_rate"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :off
    # Fix122: overlay hidden while Service is OFF.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :off
    sget-boolean v1, Lcom/rrs/dravion/services/DravionRateOverlayService;->running:Z
    if-nez v1, :done
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->start(Landroid/content/Context;)Z
    goto :done
    :off
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->stop(Landroid/content/Context;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public onCreate()V
    .registers 12
    invoke-super {p0}, Landroid/app/Service;->onCreate()V
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->canDraw(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :build
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V
    return-void
    :build
    const-string v0, "window"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->wm:Landroid/view/WindowManager;
    if-nez v0, :label
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V
    return-void
    :label
    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    const-string v2, "-- Hz"
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v2, 0x41400000    # 12.0f
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V
    const/16 v2, 0x11
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V
    # Fix93: bundled user font; fall back to default typeface if the
    # asset cannot be parsed (never crash the overlay for a font).
    :font_try_start
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v2
    const-string v3, "dravion_bold.ttf"
    invoke-static {v2, v3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
    move-result-object v2
    if-eqz v2, :font_done
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :font_done
    :font_try_end
    .catch Ljava/lang/Throwable; {:font_try_start .. :font_try_end} :font_catch
    goto :font_after
    :font_catch
    move-exception v2
    :font_after
    # Fix93: fully transparent, no background colour, no rim.
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V
    const/16 v2, 0x30
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinHeight(I)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinWidth(I)V
    const/16 v2, 0xc
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v2
    const/4 v3, 0x4
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    # LayoutParams(wrap, wrap, TYPE_APPLICATION_OVERLAY=2038,
    # NOT_FOCUSABLE|LAYOUT_IN_SCREEN=0x108, TRANSLUCENT=-3).
    # Fix92: NOT_TOUCHABLE removed so the label itself can be
    # dragged; only the small label area consumes touches.
    new-instance v4, Landroid/view/WindowManager$LayoutParams;
    const/4 v5, -0x2
    const/4 v6, -0x2
    const/16 v7, 0x7f6
    const/16 v8, 0x108
    const/4 v9, -0x3
    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
    const/16 v5, 0x33
    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->gravity:I
    const/16 v5, 0x8
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->x:I
    const/16 v5, 0x30
    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v5
    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->y:I
    iput-object v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->params:Landroid/view/WindowManager$LayoutParams;
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->restorePosition()V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyTheme()V
    new-instance v2, Lcom/rrs/dravion/services/DravionRateOverlayService$Drag;
    invoke-direct {v2, p0}, Lcom/rrs/dravion/services/DravionRateOverlayService$Drag;-><init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->wm:Landroid/view/WindowManager;
    invoke-interface {v0, v1, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v0, 0x1
    sput-boolean v0, Lcom/rrs/dravion/services/DravionRateOverlayService;->running:Z
    new-instance v0, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->handler:Landroid/os/Handler;
    new-instance v1, Lcom/rrs/dravion/services/DravionRateOverlayService$Ticker;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/services/DravionRateOverlayService$Ticker;-><init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    iput-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->ticker:Ljava/lang/Runnable;
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const-string v1, "Dravion"
    const-string v2, "Rate overlay start failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->cleanup()V
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V
    :done
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 4
    const/4 v0, 0x1
    return v0
.end method

.method public onDestroy()V
    .registers 1
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->cleanup()V
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V
    return-void
.end method

.method public cleanup()V
    .registers 4
    const/4 v0, 0x0
    sput-boolean v0, Lcom/rrs/dravion/services/DravionRateOverlayService;->running:Z
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->choreographer:Landroid/view/Choreographer;
    if-eqz v0, :handler
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->frameCb:Landroid/view/Choreographer$FrameCallback;
    if-eqz v1, :handler
    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :handler
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->handler:Landroid/os/Handler;
    if-eqz v0, :view
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->ticker:Ljava/lang/Runnable;
    if-eqz v1, :view
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :view
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->wm:Landroid/view/WindowManager;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v1, :done
    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->wm:Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->handler:Landroid/os/Handler;
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->ticker:Ljava/lang/Runnable;
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->choreographer:Landroid/view/Choreographer;
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->frameCb:Landroid/view/Choreographer$FrameCallback;
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->params:Landroid/view/WindowManager$LayoutParams;
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dragging:Z
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dumpBusy:Z
    return-void
.end method

.method public scheduleNextSample()V
    .registers 5
    # Fix92: earliest next burst = now + 2200ms (ticker starts it
    # 2.2-2.45s after finish/timeout). The longer callback-free rest
    # lets LTPO fall below 60; frequent callbacks held it at 60.
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    const-wide/16 v2, 0x2bc
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->nextSampleWall:J
    return-void
.end method

.method public tick()V
    .registers 10
    # Fix116: every 250ms. Only screen on + overlay enabled (service
    # only runs enabled; sync stops it). Panel: 1s latency poll, no
    # Choreographer. Live: Choreographer estimate. Auto: Panel,
    # fallback Live on failure, retry Panel.
    :try_start
    iget-object v5, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v5, :done
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->screenOn()Z
    move-result v6
    if-nez v6, :screen_on
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->stopSampling()V
    const/16 v6, 0x8
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V
    goto :done
    :screen_on
    const/4 v6, 0x0
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyTheme()V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyAlpha()V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applySavedPositionIfChanged()V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->clampPosition()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayEngine(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v5
    const-string v6, "live"
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :check_panel
    const-string v6, "live"
    invoke-virtual {p0, v6}, Lcom/rrs/dravion/services/DravionRateOverlayService;->setActiveEngine(Ljava/lang/String;)V
    goto :live_flow
    :check_panel
    const-string v6, "panel"
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :auto_flow
    const-string v6, "panel"
    invoke-virtual {p0, v6}, Lcom/rrs/dravion/services/DravionRateOverlayService;->setActiveEngine(Ljava/lang/String;)V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->stopSampling()V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->maybePanel()V
    goto :panel_label
    :auto_flow
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->maybePanel()V
    iget-object v6, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->activeEngine:Ljava/lang/String;
    const-string v7, "live"
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :live_flow
    # Fix204: Auto with no panel value yet (first probe pending or
    # failing) shows Live estimate immediately instead of stale
    # -- Hz; a panel success switches back via panelResult.
    iget v6, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelHz:I
    if-lez v6, :live_flow
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->stopSampling()V
    :panel_label
    iget v6, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelHz:I
    if-lez v6, :panel_none
    invoke-virtual {p0, v6}, Lcom/rrs/dravion/services/DravionRateOverlayService;->updateLabel(I)V
    goto :done
    :panel_none
    const-string v6, "-- Hz"
    invoke-virtual {p0, v6}, Lcom/rrs/dravion/services/DravionRateOverlayService;->showText(Ljava/lang/String;)V
    goto :done
    :live_flow
    iget-boolean v5, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    if-eqz v5, :maybe_start
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleStartWall:J
    sub-long v0, v0, v2
    const-wide/16 v2, 0x640
    cmp-long v4, v0, v2
    if-lez v4, :done
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleTimeout()V
    goto :done
    :maybe_start
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->nextSampleWall:J
    cmp-long v4, v0, v2
    if-ltz v4, :done
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->startSampling()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v6
    :done
    return-void
.end method

.method public startSampling()V
    .registers 6
    :try_start
    sget-boolean v0, Lcom/rrs/dravion/services/DravionRateOverlayService;->running:Z
    if-eqz v0, :done
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    if-nez v0, :done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->choreographer:Landroid/view/Choreographer;
    if-nez v0, :cb
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;
    move-result-object v0
    iput-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->choreographer:Landroid/view/Choreographer;
    :cb
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->frameCb:Landroid/view/Choreographer$FrameCallback;
    if-nez v1, :reset
    new-instance v1, Lcom/rrs/dravion/services/DravionRateOverlayService$Frame;
    invoke-direct {v1, p0}, Lcom/rrs/dravion/services/DravionRateOverlayService$Frame;-><init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    iput-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->frameCb:Landroid/view/Choreographer$FrameCallback;
    :reset
    const-wide/16 v2, 0x0
    iput-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFirstNs:J
    iput-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleLastNs:J
    iput-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->firstIntervalNs:J
    iput-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->longestIntervalNs:J
    const/4 v2, 0x0
    iput v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFrames:I
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleStartWall:J
    const/4 v2, 0x1
    iput-boolean v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->scheduleNextSample()V
    :done
    return-void
.end method

.method public onFrame(J)V
    .registers 10
    :try_start
    sget-boolean v0, Lcom/rrs/dravion/services/DravionRateOverlayService;->running:Z
    if-nez v0, :alive
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    return-void
    :alive
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    if-eqz v0, :done
    iget-wide v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFirstNs:J
    const-wide/16 v2, 0x0
    cmp-long v4, v0, v2
    if-nez v4, :count
    iput-wide p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFirstNs:J
    iput-wide p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleLastNs:J
    goto :repost
    :count
    iget-wide v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleLastNs:J
    sub-long v5, p1, v0
    iget-wide v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->firstIntervalNs:J
    const-wide/16 v2, 0x0
    cmp-long v3, v0, v2
    if-nez v3, :not_first_interval
    iput-wide v5, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->firstIntervalNs:J
    :not_first_interval
    iget-wide v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->longestIntervalNs:J
    cmp-long v3, v5, v0
    if-lez v3, :not_longest_interval
    iput-wide v5, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->longestIntervalNs:J
    :not_longest_interval
    iget v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFrames:I
    add-int/lit8 v4, v4, 0x1
    iput v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFrames:I
    iput-wide p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleLastNs:J
    # Finish after ~250ms of frames, or 40 intervals, whichever first.
    iget-wide v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFirstNs:J
    sub-long v0, p1, v0
    const-wide v2, 0x7270e00
    cmp-long v5, v0, v2
    if-gez v5, :finish
    const/16 v5, 0x18
    if-ge v4, v5, :finish
    :repost
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->choreographer:Landroid/view/Choreographer;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->frameCb:Landroid/view/Choreographer$FrameCallback;
    if-eqz v1, :done
    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    goto :done
    :finish
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->finishSample()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->scheduleNextSample()V
    :done
    return-void
.end method

.method public finishSample()V
    .registers 11
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->scheduleNextSample()V
    :try_start
    iget v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFrames:I
    const/4 v1, 0x1
    if-ge v0, v1, :calc
    return-void
    :calc
    iget-wide v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleLastNs:J
    iget-wide v3, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFirstNs:J
    sub-long v1, v1, v3
    const-wide/16 v3, 0x0
    cmp-long v5, v1, v3
    if-gtz v5, :fps
    return-void
    :fps
    int-to-float v0, v0
    const v5, 0x4e6e6b28
    mul-float v0, v0, v5
    long-to-float v1, v1
    div-float/2addr v0, v1
    # Fix92 low-rate: a first interval >=20ms (<=50Hz) after the long
    # rest is the panel's idle rate before callbacks ramp it up; use
    # it directly instead of the diluted burst average / EMA.
    iget-wide v6, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->firstIntervalNs:J
    const-wide v2, 0x1312d00
    cmp-long v8, v6, v2
    if-ltz v8, :check_longest
    const v0, 0x4e6e6b28
    long-to-float v9, v6
    div-float/2addr v0, v9
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->smoothedFps:F
    goto :snap
    :check_longest
    # Jank guard: one long frame in a fast burst must not fake a low
    # rate; a real low-rate burst has few intervals in 250ms.
    iget v3, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampleFrames:I
    const/16 v2, 0x8
    if-gt v3, v2, :ema_path
    iget-wide v6, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->longestIntervalNs:J
    const-wide v2, 0x1f78a40
    cmp-long v8, v6, v2
    if-ltz v8, :ema_path
    const v8, 0x4e6e6b28
    long-to-float v9, v6
    div-float/2addr v8, v9
    const v2, 0x3f000000
    mul-float v2, v0, v2
    cmpl-float v1, v8, v2
    if-gez v1, :ema_path
    move v0, v8
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->smoothedFps:F
    goto :snap
    :ema_path
    # EMA smoothing: smoothed = 0.35*old + 0.65*new (seed with first),
    # responsive enough for one sample roughly every 950ms.
    iget v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->smoothedFps:F
    const/4 v2, 0x0
    cmpl-float v3, v1, v2
    if-gtz v3, :ema
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->smoothedFps:F
    goto :snap
    :ema
    const v2, 0x3e4ccccd
    mul-float/2addr v1, v2
    const v2, 0x3f4ccccd
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->smoothedFps:F
    :snap
    invoke-static {v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->snapHz(F)I
    move-result v0
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->displayedHz:I
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->updateLabel(I)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public sampleTimeout()V
    .registers 8
    # Fix116: frames stopped: stop sampling, schedule rest, show
    # idle (no divide-by-4 decay, not 1Hz).
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->scheduleNextSample()V
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->choreographer:Landroid/view/Choreographer;
    if-eqz v0, :decay
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->frameCb:Landroid/view/Choreographer$FrameCallback;
    if-eqz v1, :decay
    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :decay
    # Fix116 Live: no divide-by-4 decay. No frames = idle, not 1Hz.
    const/4 v0, 0x0
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->smoothedFps:F
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->showIdle()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public static snapHz(F)I
    .registers 3
    # Snap measured fps to the nearest common panel rate by range.
    const v0, 0x40b00000
    cmpl-float v1, p0, v0
    if-gez v1, :r10
    const/4 v0, 0x1
    return v0
    :r10
    const v0, 0x41880000
    cmpl-float v1, p0, v0
    if-gez v1, :r24
    const/16 v0, 0xa
    return v0
    :r24
    const v0, 0x41d80000
    cmpl-float v1, p0, v0
    if-gez v1, :r30
    const/16 v0, 0x18
    return v0
    :r30
    const v0, 0x421c0000
    cmpl-float v1, p0, v0
    if-gez v1, :r48
    const/16 v0, 0x1e
    return v0
    :r48
    const v0, 0x42580000
    cmpl-float v1, p0, v0
    if-gez v1, :r60
    const/16 v0, 0x30
    return v0
    :r60
    const v0, 0x42840000
    cmpl-float v1, p0, v0
    if-gez v1, :r72
    const/16 v0, 0x3c
    return v0
    :r72
    const v0, 0x42a20000
    cmpl-float v1, p0, v0
    if-gez v1, :r90
    const/16 v0, 0x48
    return v0
    :r90
    const v0, 0x42d20000
    cmpl-float v1, p0, v0
    if-gez v1, :r120
    const/16 v0, 0x5a
    return v0
    :r120
    const v0, 0x43040000
    cmpl-float v1, p0, v0
    if-gez v1, :r144
    const/16 v0, 0x78
    return v0
    :r144
    const v0, 0x431a0000
    cmpl-float v1, p0, v0
    if-gez v1, :r165
    const/16 v0, 0x90
    return v0
    :r165
    const v0, 0x434a0000
    cmpl-float v1, p0, v0
    if-gez v1, :round
    const/16 v0, 0xa5
    return v0
    :round
    invoke-static {p0}, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public updateLabel(I)V
    .registers 12
    :try_start
    # Fix116: value comes from active engine; Live shows ~ prefix.
    :label_ok
    iput p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->displayedHz:I
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v0, :done
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->activeEngine:Ljava/lang/String;
    const-string v3, "live"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :no_tilde
    const-string v2, "~"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    :no_tilde
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " Hz"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastText:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :done
    iput-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastText:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastChangeWall:J
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyHzColor()V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyAlpha()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public themeKey()Ljava/lang/String;
    .registers 6
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->theme(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->rawCustom(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlaySize(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayHue(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayAccent(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayPill(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayOpacity(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayHzColor(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayIdleDim(Landroid/content/Context;)Z
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public applyOverlayStyle(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6
    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "style"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :done
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v1
    const/4 v2, 0x1
    invoke-virtual {v1, v0, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public applyTheme()V
    .registers 12
    # Rebuild themed colors only when the theme key changes; tick
    # calls this every 250ms so Light/Dark/AMOLED/System, accent,
    # custom and Dynamic changes reach the overlay live.
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v0, :done
    # Fix204: tick is 100ms; themeKey() reads many prefs and builds
    # a long string, so rebuild it at most every 500ms (first
    # apply with no key always runs). Value path stays instant.
    iget-object v9, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastThemeKey:Ljava/lang/String;
    if-eqz v9, :theme_check
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v9
    iget-wide v7, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastThemeCheckWall:J
    sub-long/2addr v9, v7
    const-wide/16 v7, 0x1f4
    cmp-long v9, v9, v7
    if-ltz v9, :done
    :theme_check
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v9
    iput-wide v9, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastThemeCheckWall:J
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->themeKey()Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastThemeKey:Ljava/lang/String;
    if-eqz v2, :apply
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :done
    :apply
    iput-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastThemeKey:Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "Theme.Dravion"
    const-string v3, "style"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    new-instance v2, Landroid/view/ContextThemeWrapper;
    invoke-direct {v2, p0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :light_overlay
    const-string v3, "ThemeOverlay.Dravion.Dark"
    goto :dark_light_done
    :light_overlay
    const-string v3, "ThemeOverlay.Dravion.Light"
    :dark_light_done
    invoke-virtual {p0, v2, v3}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyOverlayStyle(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :after_dynamic
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :dynamic_light
    const-string v3, "ThemeOverlay.Dravion.DynamicDark"
    goto :dynamic_done
    :dynamic_light
    const-string v3, "ThemeOverlay.Dravion.Dynamic"
    :dynamic_done
    invoke-virtual {p0, v2, v3}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyOverlayStyle(Landroid/content/Context;Ljava/lang/String;)V
    :after_dynamic
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->amoledActive(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :after_amoled
    const-string v3, "ThemeOverlay.Dravion.Amoled"
    invoke-virtual {p0, v2, v3}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyOverlayStyle(Landroid/content/Context;Ljava/lang/String;)V
    :after_amoled
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->dynamic(Landroid/content/Context;)Z
    move-result v3
    if-nez v3, :colors
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->accent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionUi;->capitalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z
    move-result v5
    if-eqz v5, :accent_light
    const-string v5, "ThemeOverlay.Dravion.AccentDark."
    goto :accent_prefix_done
    :accent_light
    const-string v5, "ThemeOverlay.Dravion.Accent."
    :accent_prefix_done
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {p0, v2, v3}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyOverlayStyle(Landroid/content/Context;Ljava/lang/String;)V
    :colors
    # Fix93: no background, no rim/stroke. Text follows theme
    # (colorOnSurface); a soft opposite shadow keeps it readable
    # over any app without a pill behind it.
    const-string v4, "colorOnSurface"
    const/4 v5, 0x0
    const/4 v6, -0x1
    invoke-static {v2, v4, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v4
    # Fix94: hue slider overrides theme colour unless set to Theme
    # (-1); shadow auto by luminance for readability either way.
    # Fix96: pass themed wrapper v2 so accent primary resolves
    # preset/custom/Dynamic exactly as in activities.
    invoke-static {v2, v4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayTextColor(Landroid/content/Context;I)I
    move-result v4
    invoke-static {v4}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayShadowColor(I)I
    move-result v5
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v0, :done
    iput v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->baseTextColor:I
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V
    # Fix155: optional rounded pill behind the rate, accent-blend
    # inner surface (Light/Dark/AMOLED/custom/Dynamic via themed
    # wrapper v2), slightly translucent so it stays light.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayPill(Landroid/content/Context;)Z
    move-result v7
    if-eqz v7, :no_pill
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v8, 0x0
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionRateSheet;->innerColor(Landroid/content/Context;)I
    move-result v8
    const v6, 0xffffff
    and-int/2addr v8, v6
    const v6, -0x26000000
    or-int/2addr v8, v6
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v8, 0x64
    invoke-static {p0, v8}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v8
    int-to-float v8, v8
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v7, 0xe
    invoke-static {p0, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v7
    const/4 v8, 0x6
    invoke-static {p0, v8}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v8
    invoke-virtual {v0, v7, v8, v7, v8}, Landroid/view/View;->setPadding(IIII)V
    goto :pill_done
    :no_pill
    const/4 v6, 0x0
    invoke-virtual {v0, v6}, Landroid/view/View;->setBackgroundColor(I)V
    const/16 v7, 0xc
    invoke-static {p0, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v7
    const/4 v8, 0x4
    invoke-static {p0, v8}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v8
    invoke-virtual {v0, v7, v8, v7, v8}, Landroid/view/View;->setPadding(IIII)V
    :pill_done
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyHzColor()V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyAlpha()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlaySize(Landroid/content/Context;)I
    move-result v6
    int-to-float v6, v6
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextSize(F)V
    const/high16 v6, 0x40400000
    const/4 v7, 0x0
    const/high16 v8, 0x3f800000
    invoke-virtual {v0, v6, v7, v8, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    const/4 v1, 0x0
    iput-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastThemeKey:Ljava/lang/String;
    :done
    return-void
.end method

.method public restorePosition()V
    .registers 8
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->params:Landroid/view/WindowManager$LayoutParams;
    if-eqz v0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "dr_overlay_x"
    const/4 v3, -0x1
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    const-string v3, "dr_overlay_y"
    const/4 v4, -0x1
    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    # Round 2: remember what was applied (and at what screen size)
    # so tick can tell rotation / backup-restore changes apart.
    iput v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPosPermilleX:I
    iput v3, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPosPermilleY:I
    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    iput v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastScreenW:I
    iget v4, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    iput v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastScreenH:I
    if-ltz v2, :done
    if-ltz v3, :done
    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    mul-int/2addr v2, v4
    const/16 v4, 0x3e8
    div-int/2addr v2, v4
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I
    iget v4, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    mul-int/2addr v3, v4
    const/16 v4, 0x3e8
    div-int/2addr v3, v4
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public savePosition()V
    .registers 8
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->params:Landroid/view/WindowManager$LayoutParams;
    if-eqz v0, :done
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I
    const/16 v3, 0x3e8
    mul-int/2addr v2, v3
    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    if-lez v3, :done
    div-int/2addr v2, v3
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    const/16 v4, 0x3e8
    mul-int/2addr v3, v4
    iget v4, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    if-lez v4, :done
    div-int/2addr v3, v4
    const/4 v4, 0x0
    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I
    move-result v2
    const/16 v4, 0x3e8
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I
    move-result v2
    const/4 v4, 0x0
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I
    move-result v3
    const/16 v4, 0x3e8
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I
    move-result v3
    # Round 2: this drag is the new applied position; record it so
    # the tick change-check does not reapply (and shift) it.
    iput v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPosPermilleX:I
    iput v3, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPosPermilleY:I
    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    iput v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastScreenW:I
    iget v4, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    iput v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastScreenH:I
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v4, "dr_overlay_x"
    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v4, "dr_overlay_y"
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public applySavedPositionIfChanged()V
    .registers 10
    # Round 2: reapply the saved permille position when it changes
    # (backup restore while running) or the screen size changes
    # (rotation/resize), instead of only in onCreate. Tick calls
    # this every 250ms before clampPosition; unchanged state is a
    # cheap no-op, dragging is never fought, and clamp afterwards
    # keeps the whole label on screen without overwriting the
    # saved permille (rotating back reapplies it exactly).
    :try_start
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dragging:Z
    if-nez v0, :done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->params:Landroid/view/WindowManager$LayoutParams;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v1, :done
    iget-object v6, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->wm:Landroid/view/WindowManager;
    if-eqz v6, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v7
    const-string v2, "dr_overlay_x"
    const/4 v3, -0x1
    invoke-interface {v7, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    const-string v3, "dr_overlay_y"
    const/4 v4, -0x1
    invoke-interface {v7, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v7
    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v7
    iget v4, v7, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v5, v7, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v7, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPosPermilleX:I
    if-ne v2, v7, :changed
    iget v7, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPosPermilleY:I
    if-ne v3, v7, :changed
    iget v7, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastScreenW:I
    if-ne v4, v7, :changed
    iget v7, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastScreenH:I
    if-eq v5, v7, :done
    :changed
    if-ltz v2, :remember_only
    if-ltz v3, :remember_only
    if-lez v4, :remember_only
    if-lez v5, :remember_only
    mul-int v7, v2, v4
    const/16 v2, 0x3e8
    div-int/2addr v7, v2
    iput v7, v0, Landroid/view/WindowManager$LayoutParams;->x:I
    mul-int v7, v3, v5
    const/16 v3, 0x3e8
    div-int/2addr v7, v3
    iput v7, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    invoke-interface {v6, v1, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Remember only after a successful apply (or a definite
    # no-position state), so a failed update retries next tick.
    # v2/v3 were reused as the 1000 divisor; re-read saved values.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v7
    const-string v2, "dr_overlay_x"
    const/4 v3, -0x1
    invoke-interface {v7, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v2
    const-string v3, "dr_overlay_y"
    const/4 v1, -0x1
    invoke-interface {v7, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v3
    :remember_only
    iput v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPosPermilleX:I
    iput v3, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPosPermilleY:I
    iput v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastScreenW:I
    iput v5, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastScreenH:I
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public clampPosition()V
    .registers 10
    # Keep the whole label on screen after rotation/resize or a
    # restored position from a larger display. Visual only: the
    # saved permille is untouched, so rotating back restores it.
    :try_start
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dragging:Z
    if-nez v0, :done
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->params:Landroid/view/WindowManager$LayoutParams;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v1, :done
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I
    move-result v4
    if-gtz v4, :width_ok
    const/16 v4, 0x5a
    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    :width_ok
    sub-int/2addr v3, v4
    const/4 v4, 0x0
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I
    move-result v3
    iget v5, v2, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I
    move-result v4
    if-gtz v4, :height_ok
    const/16 v4, 0x30
    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    :height_ok
    sub-int/2addr v5, v4
    const/4 v4, 0x0
    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I
    move-result v5
    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->x:I
    iget v7, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    const/4 v4, 0x0
    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I
    move-result v6
    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I
    move-result v6
    const/4 v4, 0x0
    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I
    move-result v7
    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I
    move-result v7
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I
    if-ne v6, v3, :changed
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    if-eq v7, v3, :done
    :changed
    iput v6, v0, Landroid/view/WindowManager$LayoutParams;->x:I
    iput v7, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    iget-object v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->wm:Landroid/view/WindowManager;
    if-eqz v2, :done
    invoke-interface {v2, v1, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public onDrag(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 12
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->params:Landroid/view/WindowManager$LayoutParams;
    if-eqz v0, :handled
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    if-nez v1, :not_down
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    iput v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->downRawX:F
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    iput v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->downRawY:F
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I
    iput v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->startX:I
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    iput v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->startY:I
    const/4 v2, 0x0
    iput-boolean v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dragging:Z
    goto :handled
    :not_down
    const/4 v2, 0x2
    if-ne v1, v2, :not_move
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    iget v3, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->downRawX:F
    sub-float/2addr v2, v3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    iget v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->downRawY:F
    sub-float/2addr v3, v4
    iget-boolean v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dragging:Z
    if-nez v4, :move_now
    const/16 v4, 0xc
    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    int-to-float v4, v4
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpl-float v6, v5, v4
    if-gtz v6, :start_drag
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpl-float v6, v5, v4
    if-lez v6, :handled
    :start_drag
    const/4 v4, 0x1
    iput-boolean v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dragging:Z
    :move_now
    float-to-int v2, v2
    iget v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->startX:I
    add-int/2addr v2, v4
    float-to-int v3, v3
    iget v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->startY:I
    add-int/2addr v3, v4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v4
    iget v5, v4, Landroid/util/DisplayMetrics;->widthPixels:I
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I
    move-result v6
    sub-int/2addr v5, v6
    const/4 v6, 0x0
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I
    move-result v5
    iget v6, v4, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I
    move-result v7
    sub-int/2addr v6, v7
    const/4 v7, 0x0
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I
    move-result v6
    const/4 v7, 0x0
    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I
    move-result v2
    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I
    move-result v2
    const/4 v5, 0x0
    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I
    move-result v3
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->y:I
    iget-object v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->wm:Landroid/view/WindowManager;
    if-eqz v2, :handled
    invoke-interface {v2, p1, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :handled
    :not_move
    const/4 v2, 0x1
    if-eq v1, v2, :up_cancel
    const/4 v2, 0x3
    if-ne v1, v2, :handled
    :up_cancel
    iget-boolean v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dragging:Z
    if-eqz v2, :tap_done
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->savePosition()V
    :tap_done
    const/4 v2, 0x0
    iput-boolean v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dragging:Z
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :handled
    :catch
    move-exception v0
    :handled
    const/4 v0, 0x1
    return v0
.end method

# Fix116 overlay engines: Panel (SurfaceFlinger --latency first
# line = refresh period ns, Hz = 1000000000/value; 16666667->60,
# 11111111->90, 8333333->120), Live (Choreographer, ~, idle),
# Auto (Panel, fallback Live, retry Panel every 5s). No SF 1034.
.method public screenOn()Z
    .registers 4
    const/4 v0, 0x1
    :try_start
    const-string v1, "power"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    instance-of v2, v1, Landroid/os/PowerManager;
    if-eqz v2, :done
    check-cast v1, Landroid/os/PowerManager;
    invoke-virtual {v1}, Landroid/os/PowerManager;->isInteractive()Z
    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/4 v0, 0x1
    :done
    return v0
.end method

.method public stopSampling()V
    .registers 3
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    if-eqz v0, :done
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->sampling:Z
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->choreographer:Landroid/view/Choreographer;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->frameCb:Landroid/view/Choreographer$FrameCallback;
    if-eqz v1, :done
    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public showText(Ljava/lang/String;)V
    .registers 6
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastText:Ljava/lang/String;
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done
    iput-object p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastText:Ljava/lang/String;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastChangeWall:J
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyHzColor()V
    invoke-virtual {p0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->applyAlpha()V
    :done
    return-void
.end method

.method public showIdle()V
    .registers 2
    const/4 v0, 0x0
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->displayedHz:I
    const-string v0, "idle"
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->showText(Ljava/lang/String;)V
    return-void
.end method

.method public setActiveEngine(Ljava/lang/String;)V
    .registers 5
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->activeEngine:Ljava/lang/String;
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :done
    iput-object p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->activeEngine:Ljava/lang/String;
    :try_start
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "dr_overlay_active"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public maybePanel()V
    .registers 8
    :try_start
    iget-boolean v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelBusy:Z
    if-nez v4, :done
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->nextPanelWall:J
    cmp-long v4, v0, v2
    if-ltz v4, :done
    const-wide/16 v2, 0x1f4
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->nextPanelWall:J
    const/4 v4, 0x1
    iput-boolean v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelBusy:Z
    new-instance v4, Lcom/rrs/dravion/services/DravionRateOverlayService$Panel;
    invoke-direct {v4, p0}, Lcom/rrs/dravion/services/DravionRateOverlayService$Panel;-><init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    invoke-static {v4}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runOverlayTask(Ljava/lang/Runnable;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v5
    const/4 v4, 0x0
    iput-boolean v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelBusy:Z
    :done
    return-void
.end method

.method public logPanel(Ljava/lang/String;)V
    .registers 4
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPanelLog:Ljava/lang/String;
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :done
    iput-object p1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastPanelLog:Ljava/lang/String;
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :done
    return-void
.end method

.method public panelResult(Ljava/lang/String;)V
    .registers 16
    # Worker thread. Capture format: rc\nstdout\nstderr. First
    # stdout line = refresh period ns. Log raw/errors to
    # Diagnostics, deduped so 1s polling cannot spam the log.
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelBusy:Z
    const/4 v8, 0x0
    :try_start
    if-eqz p1, :fail
    const-string v0, "\n"
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v1
    if-ltz v1, :fail
    const/4 v2, 0x0
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
    if-nez v2, :fail
    add-int/lit8 v1, v1, 0x1
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    const-string v0, "\n"
    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v1
    if-ltz v1, :whole
    const/4 v2, 0x0
    invoke-virtual {v3, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    :whole
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v4
    const-wide/16 v6, 0x0
    cmp-long v2, v4, v6
    if-lez v2, :fail
    long-to-double v9, v4
    const-wide v6, 0x41cdcd6500000000L
    div-double/2addr v6, v9
    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J
    move-result-wide v4
    long-to-int v8, v4
    const/4 v2, 0x1
    if-lt v8, v2, :fail
    const/16 v2, 0x12c
    if-gt v8, v2, :fail
    int-to-float v2, v8
    invoke-static {v2}, Lcom/rrs/dravion/services/DravionRateOverlayService;->snapHz(F)I
    move-result v8
    iput v8, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelHz:I
    const/4 v2, 0x0
    iput v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelFails:I
    iput-boolean v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelToastShown:Z
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "overlay panel raw="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " hz="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->logPanel(Ljava/lang/String;)V
    const-string v0, "panel"
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->setActiveEngine(Ljava/lang/String;)V
    goto :post
    :fail
    const/4 v0, 0x0
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelHz:I
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "overlay panel error raw="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    if-eqz p1, :null_raw
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v1
    const/16 v2, 0x78
    if-le v1, v2, :raw_ok
    const/4 v2, 0x0
    const/16 v1, 0x78
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    :raw_ok
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    goto :log_fail
    :null_raw
    const-string v1, "null (Shizuku not authorized)"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    :log_fail
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->logPanel(Ljava/lang/String;)V
    # Fix155: exact raw error already logged above (deduped).
    # Back off retries 5s -> 10s -> 30s instead of hammering
    # dumpsys every 1s when ColorOS/Shizuku denies it; success
    # resets. Permission denial toasts once per failure episode.
    iget v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelFails:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelFails:I
    const/16 v1, 0x1388
    const/4 v2, 0x1
    if-eq v0, v2, :backoff_set
    const/16 v1, 0x2710
    const/4 v2, 0x2
    if-eq v0, v2, :backoff_set
    const v1, 0x7530
    :backoff_set
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v9
    int-to-long v12, v1
    add-long/2addr v9, v12
    iput-wide v9, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->nextPanelWall:J
    iget-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelToastShown:Z
    if-nez v0, :toast_done
    if-eqz p1, :toast_shizuku
    const-string v0, "not permitted"
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :toast_denied
    const-string v0, "ermission"
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :toast_denied
    const-string v0, "denied"
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :toast_done
    :toast_denied
    const-string v11, "Panel rate denied by system. See Diagnostics"
    goto :toast_post
    :toast_shizuku
    const-string v11, "Panel rate needs Shizuku or Wireless debugging"
    :toast_post
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->panelToastShown:Z
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->handler:Landroid/os/Handler;
    if-eqz v0, :toast_done
    new-instance v1, Lcom/rrs/dravion/services/DravionRateOverlayService$Toast;
    invoke-direct {v1, p0, v11}, Lcom/rrs/dravion/services/DravionRateOverlayService$Toast;-><init>(Lcom/rrs/dravion/services/DravionRateOverlayService;Ljava/lang/String;)V
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :toast_done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayEngine(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "auto"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :post
    const-string v0, "live"
    invoke-virtual {p0, v0}, Lcom/rrs/dravion/services/DravionRateOverlayService;->setActiveEngine(Ljava/lang/String;)V
    :post
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->handler:Landroid/os/Handler;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->ticker:Ljava/lang/Runnable;
    if-eqz v1, :done
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public maybeDump()V
    .registers 8
    # Throttled passive probe: only while shown <=60Hz, at most
    # every 8s, on the Shizuku worker (never su, never main thread).
    :try_start
    iget v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->displayedHz:I
    const/16 v5, 0x3c
    if-gt v4, v5, :done
    if-lez v4, :done
    iget-boolean v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dumpBusy:Z
    if-nez v4, :done
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->nextDumpWall:J
    cmp-long v4, v0, v2
    if-ltz v4, :done
    const-wide/16 v2, 0x1f40
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->nextDumpWall:J
    const/4 v4, 0x1
    iput-boolean v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dumpBusy:Z
    new-instance v4, Lcom/rrs/dravion/services/DravionRateOverlayService$Dump;
    invoke-direct {v4, p0}, Lcom/rrs/dravion/services/DravionRateOverlayService$Dump;-><init>(Lcom/rrs/dravion/services/DravionRateOverlayService;)V
    invoke-static {v4}, Lcom/rrs/dravion/shizuku/ShizukuShell;->runOverlayTask(Ljava/lang/Runnable;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v5
    const/4 v4, 0x0
    iput-boolean v4, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dumpBusy:Z
    :done
    return-void
.end method

.method public extractAfter(Ljava/lang/String;Ljava/lang/String;)I
    .registers 10
    const/4 v0, 0x0
    if-eqz p1, :done
    if-eqz p2, :done
    :try_start
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v1
    if-ltz v1, :done
    invoke-virtual {p2}, Ljava/lang/String;->length()I
    move-result v2
    add-int/2addr v1, v2
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v3, v1, 0x18
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I
    move-result v2
    :skip_loop
    if-ge v1, v2, :done
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C
    move-result v3
    const/16 v4, 0x30
    if-lt v3, v4, :skip_next
    const/16 v4, 0x39
    if-le v3, v4, :found_digit
    :skip_next
    add-int/lit8 v1, v1, 0x1
    goto :skip_loop
    :found_digit
    move v3, v1
    :scan_loop
    if-ge v3, v2, :parse
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C
    move-result v4
    const/16 v5, 0x30
    if-lt v4, v5, :check_dot
    const/16 v5, 0x39
    if-le v4, v5, :scan_next
    :check_dot
    const/16 v5, 0x2e
    if-ne v4, v5, :parse
    :scan_next
    add-int/lit8 v3, v3, 0x1
    goto :scan_loop
    :parse
    if-le v3, v1, :done
    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v1
    const v2, 0x3f000000
    cmpl-float v3, v1, v2
    if-ltz v3, :done
    const v2, 0x43700000
    cmpl-float v3, v1, v2
    if-gtz v3, :done
    invoke-static {v1}, Lcom/rrs/dravion/services/DravionRateOverlayService;->snapHz(F)I
    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v1
    const/4 v0, 0x0
    :done
    return v0
.end method

.method public parseDump(Ljava/lang/String;)I
    .registers 6
    const/4 v0, 0x0
    if-eqz p1, :done
    const-string v1, "mActiveRenderFrameRate"
    invoke-virtual {p0, p1, v1}, Lcom/rrs/dravion/services/DravionRateOverlayService;->extractAfter(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-gtz v0, :done
    const-string v1, "mCurrentRefreshRate"
    invoke-virtual {p0, p1, v1}, Lcom/rrs/dravion/services/DravionRateOverlayService;->extractAfter(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-gtz v0, :done
    const-string v1, "currentRefreshRate"
    invoke-virtual {p0, p1, v1}, Lcom/rrs/dravion/services/DravionRateOverlayService;->extractAfter(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-gtz v0, :done
    const-string v1, "activeRenderFrameRate"
    invoke-virtual {p0, p1, v1}, Lcom/rrs/dravion/services/DravionRateOverlayService;->extractAfter(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-gtz v0, :done
    const-string v1, "mRenderFrameRate"
    invoke-virtual {p0, p1, v1}, Lcom/rrs/dravion/services/DravionRateOverlayService;->extractAfter(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-gtz v0, :done
    const-string v1, "renderFrameRate"
    invoke-virtual {p0, p1, v1}, Lcom/rrs/dravion/services/DravionRateOverlayService;->extractAfter(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-gtz v0, :done
    const-string v1, "mRefreshRate"
    invoke-virtual {p0, p1, v1}, Lcom/rrs/dravion/services/DravionRateOverlayService;->extractAfter(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    :done
    return v0
.end method

.method public dumpResult(Ljava/lang/String;)V
    .registers 8
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dumpBusy:Z
    :try_start
    invoke-virtual {p0, p1}, Lcom/rrs/dravion/services/DravionRateOverlayService;->parseDump(Ljava/lang/String;)I
    move-result v0
    # Round 2: probe started while idle but the user is now at
    # 72/90/120: this result is already stale, discard it instead
    # of storing a below-60 value that would override activity.
    iget v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->displayedHz:I
    const/16 v2, 0x3c
    if-gt v1, v2, :clear
    const/4 v1, 0x1
    if-lt v0, v1, :clear
    const/16 v1, 0x3b
    if-gt v0, v1, :clear
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dumpHz:I
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dumpWall:J
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->handler:Landroid/os/Handler;
    if-eqz v0, :done
    iget-object v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->ticker:Ljava/lang/Runnable;
    if-eqz v1, :done
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    goto :done
    :clear
    const/4 v0, 0x0
    iput v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dumpHz:I
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public applyHzColor()V
    .registers 5
    # Fix155: optional colour by rate. Number stays, so colour is
    # never the only signal. Off = themed/accent/hue base colour.
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayHzColor(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :by_hz
    iget v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->baseTextColor:I
    if-eqz v1, :done
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    goto :done
    :by_hz
    iget v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->displayedHz:I
    const v2, -0x616162
    if-lez v1, :set_color
    const v2, -0xbd5a0b
    const/16 v3, 0x3c
    if-lt v1, v3, :set_color
    const v2, -0xa61f5
    const/16 v3, 0x5a
    if-lt v1, v3, :set_color
    const v2, -0xeb475a
    const/16 v3, 0x78
    if-lt v1, v3, :set_color
    const v2, -0xdd3aa2
    :set_color
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method public applyAlpha()V
    .registers 9
    # Fix155: opacity pref, dimmed to 35% of it when idle-dim is
    # on and the rate has not changed for 4s (or idle). Dragging
    # always shows full opacity so the label is easy to place.
    :try_start
    iget-object v0, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->label:Landroid/widget/TextView;
    if-eqz v0, :done
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayOpacity(Landroid/content/Context;)I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x42c80000
    div-float/2addr v1, v2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSettingsUi;->overlayIdleDim(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :apply
    iget-boolean v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->dragging:Z
    if-nez v2, :apply
    iget v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->displayedHz:I
    if-lez v2, :dim
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v3
    iget-wide v5, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastChangeWall:J
    sub-long/2addr v3, v5
    const-wide/16 v5, 0xfa0
    cmp-long v2, v3, v5
    if-ltz v2, :apply
    :dim
    const v2, 0x3eb33333
    mul-float/2addr v1, v2
    :apply
    iget v2, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastAlpha:F
    sub-float v2, v1, v2
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F
    move-result v2
    const v3, 0x3c23d70a
    cmpl-float v2, v2, v3
    if-lez v2, :done
    iput v1, p0, Lcom/rrs/dravion/services/DravionRateOverlayService;->lastAlpha:F
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method
