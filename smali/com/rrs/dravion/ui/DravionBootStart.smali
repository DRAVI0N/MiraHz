.class public final Lcom/rrs/dravion/ui/DravionBootStart;
.super Ljava/lang/Object;
.source "DravionBootStart.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rrs/dravion/ui/DravionBootStart$Recheck;,
        Lcom/rrs/dravion/ui/DravionBootStart$ServiceRecheck;
    }
.end annotation


# static fields
.field public static final KEY:Ljava/lang/String; = "dr_boot_autostart"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindSettings(Landroid/app/Activity;Landroid/view/View;)V
    .registers 4

    .line 186
    if-eqz p0, :cond_43

    if-nez p1, :cond_5

    goto :goto_43

    .line 187
    :cond_5
    :try_start_5
    const-string v0, "dr_boot_autostart_switch"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 188
    if-nez v0, :cond_e

    return-void

    .line 189
    :cond_e
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 190
    instance-of v1, v0, Landroid/widget/Switch;

    if-nez v1, :cond_17

    return-void

    .line 191
    :cond_17
    check-cast v0, Landroid/widget/Switch;

    .line 192
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBootStart;->enabled(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 193
    new-instance v1, Lcom/rrs/dravion/ui/DravionBootStart$1;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/ui/DravionBootStart$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 199
    const-string v1, "dr_boot_autostart_row"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    .line 200
    if-eqz p0, :cond_41

    .line 201
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 202
    if-eqz p0, :cond_41

    .line 203
    nop

    .line 204
    new-instance p1, Lcom/rrs/dravion/ui/DravionBootStart$2;

    invoke-direct {p1, v0}, Lcom/rrs/dravion/ui/DravionBootStart$2;-><init>(Landroid/widget/Switch;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_3f
    .catchall {:try_start_5 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 211
    :catchall_40
    move-exception p0

    :cond_41
    :goto_41
    nop

    .line 212
    return-void

    .line 186
    :cond_43
    :goto_43
    return-void
.end method

.method static bootSelfCheck(Landroid/content/Context;I)V
    .registers 5

    .line 110
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBootStart;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c5

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_c5

    .line 111
    :cond_e
    const-string v0, "accessibility"

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 112
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Boot self-check: Usage engine, monitor "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 113
    sget-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->running:Z

    if-eqz v0, :cond_2c

    const-string v0, "running"

    goto :goto_2e

    :cond_2c
    const-string v0, "waiting"

    :goto_2e
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 112
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 114
    return-void

    .line 116
    :cond_3a
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityRunning()Z

    move-result v0

    .line 117
    invoke-static {}, Lcom/rrs/dravion/ui/DravionBootStart;->eventAgeSec()I

    move-result v1

    .line 118
    if-eqz v0, :cond_6d

    if-ltz v1, :cond_6d

    const/16 v2, 0x5a

    if-ge v1, v2, :cond_6d

    .line 119
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSelfCheck;->clearFallbackFromBoot(Landroid/content/Context;)V

    .line 120
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    .line 121
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Boot self-check: Accessibility working (event "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "s ago)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 123
    return-void

    .line 126
    :cond_6d
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->keepAliveBypass(Landroid/content/Context;)V
    # Fix183: boot/package path bypasses 45s throttle (capped)

    .line 127
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    .line 128
    const/4 v1, 0x2

    if-ge p1, v1, :cond_9a

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Boot self-check: Accessibility not proven yet (running="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), retrying"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 131
    add-int/lit8 p1, p1, 0x1

    # Fix183: retry delays 10s then 30s (was 30s/30s)
    const/4 v0, 0x1
    if-ne p1, v0, :fix183_retry30
    const-wide/16 v0, 0x2710
    goto :fix183_retry_done
    :fix183_retry30
    const-wide/16 v0, 0x7530
    :fix183_retry_done

    invoke-static {p0, p1, v0, v1}, Lcom/rrs/dravion/ui/DravionBootStart;->scheduleSelfCheck(Landroid/content/Context;IJ)V

    .line 132
    return-void

    .line 134
    :cond_9a
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSelfCheck;->markFallbackFromBoot()V

    .line 135
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    .line 136
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result p1

    .line 137
    if-eqz p1, :cond_a9

    .line 138
    const-string p1, "Accessibility is not working. MiraHz is running on Usage Access after restart."

    goto :goto_ab

    .line 139
    :cond_a9
    const-string p1, "Accessibility is not working, and Usage Access is also unavailable. Open MiraHz to fix permissions."

    .line 140
    :goto_ab
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Boot self-check failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V

    .line 141
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionBootStart;->notifyBoot(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_c4
    .catchall {:try_start_0 .. :try_end_c4} :catchall_c6

    .line 146
    goto :goto_e0

    .line 110
    :cond_c5
    :goto_c5
    return-void

    .line 142
    :catchall_c6
    move-exception p1

    .line 144
    :try_start_c7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Boot self-check error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_dd
    .catchall {:try_start_c7 .. :try_end_dd} :catchall_de

    goto :goto_df

    .line 145
    :catchall_de
    move-exception p0

    :goto_df
    nop

    .line 147
    :goto_e0
    return-void
.end method

.method public static enabled(Landroid/content/Context;)Z
    .registers 3

    .line 33
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 35
    :cond_4
    :try_start_4
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "dr_boot_autostart"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_f

    return p0

    .line 36
    :catchall_f
    move-exception p0

    .line 37
    return v0
.end method

.method private static eventAgeSec()I
    .registers 7

    .line 150
    sget-wide v0, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastEventAtMs:J

    .line 151
    const/4 v2, -0x1

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_a

    return v2

    .line 152
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v0

    .line 153
    cmp-long v0, v5, v3

    if-gez v0, :cond_14

    return v2

    .line 154
    :cond_14
    const-wide/16 v0, 0x3e8

    div-long/2addr v5, v0

    long-to-int v0, v5

    return v0
.end method

.method private static notifyBoot(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7

    .line 159
    const-string v0, "mirahz_selfcheck"

    :try_start_2
    const-string v1, "notification"

    .line 160
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 161
    if-nez v1, :cond_d

    return-void

    .line 162
    :cond_d
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_5e

    const-string v3, "MiraHz self-check"

    if-nez v2, :cond_23

    .line 163
    :try_start_15
    new-instance v2, Landroid/app/NotificationChannel;

    const/4 v4, 0x3

    invoke-direct {v2, v0, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 166
    const-string v4, "Tells you when MiraHz could not apply the refresh rate on an app"

    invoke-virtual {v2, v4}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 167
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 169
    :cond_23
    const-string v2, "drawable"

    const-string v4, "dr_ic_leaf"

    invoke-static {p0, v2, v4}, Lcom/rrs/dravion/ui/DravionUi;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 170
    if-nez v2, :cond_30

    const v2, 0x108009b

    .line 171
    :cond_30
    new-instance v4, Landroid/app/Notification$Builder;

    invoke-direct {v4, p0, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 172
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 173
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 174
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v0, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v0}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 175
    invoke-virtual {v0, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 176
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 177
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    .line 178
    const p1, 0xb001

    invoke-virtual {v1, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_5d
    .catchall {:try_start_15 .. :try_end_5d} :catchall_5e

    goto :goto_5f

    .line 179
    :catchall_5e
    move-exception p0

    :goto_5f
    nop

    .line 180
    return-void
.end method

.method public static onBoot(Landroid/content/Context;)V
    .registers 5

    .line 49
    if-nez p0, :cond_3

    return-void

    .line 51
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 52
    if-eqz v0, :cond_a

    move-object p0, v0

    .line 53
    :cond_a
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionBootStart;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 54
    const-string v0, "Boot: auto-start off in Settings, not starting"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 55
    return-void

    .line 57
    :cond_16
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 58
    const-string v0, "Boot: Service OFF, auto-start skipped"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 59
    return-void

    .line 61
    :cond_22
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->init(Landroid/content/Context;)V

    .line 62
    const/4 v0, 0x1

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->bootWindow:Z
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_66

    .line 64
    const/4 v0, 0x0

    :try_start_29
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    .line 65
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->detectorMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 66
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Boot auto-start: engine mode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 67
    const-string v2, "usage"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    const-string v2, "accessibility"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    .line 72
    invoke-static {p0}, Lcom/rrs/dravion/usage/UsageAccess;->startBootWait(Landroid/content/Context;)Z
    :try_end_59
    .catchall {:try_start_29 .. :try_end_59} :catchall_62

    .line 75
    :cond_59
    :try_start_59
    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->bootWindow:Z

    .line 76
    nop

    .line 77
    const-wide/16 v1, 0xbb8
    # Fix183: first boot/package self-check 3s (was 20s)

    invoke-static {p0, v0, v1, v2}, Lcom/rrs/dravion/ui/DravionBootStart;->scheduleSelfCheck(Landroid/content/Context;IJ)V

    .line 82
    goto :goto_80

    .line 75
    :catchall_62
    move-exception v1

    sput-boolean v0, Lcom/rrs/dravion/usage/UsageAccess;->bootWindow:Z

    .line 76
    throw v1
    :try_end_66
    .catchall {:try_start_59 .. :try_end_66} :catchall_66

    .line 78
    :catchall_66
    move-exception v0

    .line 80
    :try_start_67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Boot auto-start failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionEventLog;->error(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_7d
    .catchall {:try_start_67 .. :try_end_7d} :catchall_7e

    goto :goto_7f

    .line 81
    :catchall_7e
    move-exception p0

    :goto_7f
    nop

    .line 83
    :goto_80
    return-void
.end method

.method private static scheduleSelfCheck(Landroid/content/Context;IJ)V
    .registers 6

    .line 87
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/rrs/dravion/ui/DravionBootStart$Recheck;

    invoke-direct {v1, p0, p1}, Lcom/rrs/dravion/ui/DravionBootStart$Recheck;-><init>(Landroid/content/Context;I)V

    .line 88
    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    goto :goto_13

    .line 89
    :catchall_12
    move-exception p0

    :goto_13
    nop

    .line 90
    return-void
.end method

.method public static setEnabled(Landroid/content/Context;Z)V
    .registers 3

    .line 43
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "dr_boot_autostart"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    goto :goto_13

    .line 44
    :catchall_12
    move-exception p0

    :goto_13
    nop

    .line 45
    return-void
.end method
