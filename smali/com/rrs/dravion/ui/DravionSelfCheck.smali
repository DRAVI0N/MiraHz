.class public final Lcom/rrs/dravion/ui/DravionSelfCheck;
.super Ljava/lang/Object;
.source "DravionSelfCheck.java"


# static fields
.field private static volatile fallback:Z

.field private static handler:Landroid/os/Handler;

.field private static volatile lastActual:I

.field private static volatile lastDesired:I

.field private static volatile lastResult:Ljava/lang/String;

.field private static volatile notified:Z

.field private static pendingAt:J

.field private static pendingCheck:Ljava/lang/Runnable;

.field private static pendingPkg:Ljava/lang/String;

.field private static pendingRate:I

.field private static resumeStamp:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 43
    const-string v0, "Not checked yet"

    sput-object v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastResult:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 1

    .line 38
    sput-object p0, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingCheck:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/content/Context;)V
    .registers 2

    .line 38
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSelfCheck;->check(Landroid/app/Activity;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 3

    .line 38
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionSelfCheck;->verifyDispatch(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method private static actualHz(Landroid/content/Context;)I
    .registers 2

    .line 81
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    .line 82
    if-nez p0, :cond_8

    return v0

    .line 83
    :cond_8
    invoke-virtual {p0}, Landroid/view/Display;->getRefreshRate()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_11

    return p0

    .line 84
    :catchall_11
    move-exception p0

    .line 85
    return v0
.end method

.method private static appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 313
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 314
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 315
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 316
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 317
    if-eqz p0, :cond_1e

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1e

    .line 318
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1f

    return-object p0

    .line 322
    :cond_1e
    goto :goto_20

    .line 320
    :catchall_1f
    move-exception p0

    .line 323
    :goto_20
    return-object p1
.end method

.method private static check(Landroid/app/Activity;Landroid/content/Context;)V
    .registers 14

    .line 141
    :try_start_0
    const-string v0, "accessibility"

    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_125

    .line 142
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_125

    .line 145
    :cond_14
    const-string v0, "req"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    .line 146
    sget v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    const v2, 0x7fffffff

    if-ne v0, v2, :cond_26

    sput v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    .line 147
    :cond_26
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionSelfCheck;->actualHz(Landroid/content/Context;)I

    move-result v0

    sput v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastActual:I

    .line 148
    sget v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    const/16 v2, 0x5a

    const/4 v3, 0x1

    if-lt v0, v2, :cond_41

    sget v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastActual:I

    if-lez v0, :cond_41

    sget v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastActual:I

    sget v2, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    add-int/lit8 v2, v2, -0xa

    if-ge v0, v2, :cond_41

    move v0, v3

    goto :goto_42

    :cond_41
    move v0, v1

    .line 150
    :goto_42
    sget-wide v4, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastEventAtMs:J

    .line 151
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v2

    const-wide/16 v6, 0x0

    if-eqz v2, :cond_61

    .line 152
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityRunning()Z

    move-result v2

    if-eqz v2, :cond_61

    cmp-long v2, v4, v6

    if-lez v2, :cond_61

    sget-wide v8, Lcom/rrs/dravion/ui/DravionSelfCheck;->resumeStamp:J

    const-wide/16 v10, 0x7d0

    sub-long/2addr v8, v10

    cmp-long v2, v4, v8

    if-ltz v2, :cond_61

    move v1, v3

    goto :goto_62

    :cond_61
    nop

    .line 155
    :goto_62
    if-eqz v1, :cond_a4

    .line 156
    sget-boolean p0, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    if-eqz p0, :cond_6e

    .line 157
    const-string p0, "event proof on app open"

    invoke-static {p1, p0}, Lcom/rrs/dravion/ui/DravionSelfCheck;->clearFallback(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_a3

    .line 159
    :cond_6e
    if-eqz v0, :cond_73

    .line 160
    const-string p0, "OK - Accessibility working, Hz mismatch noted"

    goto :goto_75

    .line 161
    :cond_73
    const-string p0, "OK - Accessibility working"

    :goto_75
    sput-object p0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastResult:Ljava/lang/String;

    .line 162
    if-eqz v0, :cond_a3

    .line 163
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Self-check: desired "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " Hz, actual "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastActual:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " Hz, Accessibility event proof OK - no fallback (mismatch alone is not an engine fault)"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 171
    :cond_a3
    :goto_a3
    return-void

    .line 173
    :cond_a4
    sget-boolean v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    .line 174
    sput-boolean v3, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    .line 175
    const-string v2, "Accessibility not working - fallback Usage Access"

    sput-object v2, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastResult:Ljava/lang/String;

    .line 176
    if-nez v1, :cond_10a

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Self-check: Accessibility not working on app open (enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 179
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " running="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 180
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityRunning()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " lastEventAgeMs="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 181
    cmp-long v2, v4, v6

    if-lez v2, :cond_df

    .line 182
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v4

    goto :goto_e1

    :cond_df
    const-wide/16 v6, -0x1

    :goto_e1
    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " desired="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " actual="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastActual:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") - temporary fallback to Usage Access"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 177
    invoke-static {p1, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 189
    :cond_10a
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    .line 190
    sget-boolean v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->notified:Z

    if-nez v1, :cond_124

    if-eqz p0, :cond_124

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_124

    .line 191
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_124

    .line 192
    sput-boolean v3, Lcom/rrs/dravion/ui/DravionSelfCheck;->notified:Z

    .line 193
    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionSelfCheck;->showPopup(Landroid/app/Activity;Landroid/content/Context;Z)V
    :try_end_124
    .catchall {:try_start_0 .. :try_end_124} :catchall_126

    .line 197
    :cond_124
    goto :goto_127

    .line 143
    :cond_125
    :goto_125
    return-void

    .line 195
    :catchall_126
    move-exception p0

    .line 198
    :goto_127
    return-void
.end method

.method private static claimNotifySlot(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 12

    .line 327
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 328
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 329
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sc_last_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v4, 0x0

    invoke-interface {p0, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 330
    sub-long v4, v0, v4

    const-wide/32 v6, 0x1499700

    cmp-long v2, v4, v6

    const/4 v4, 0x0

    if-gez v2, :cond_2c

    return v4

    .line 331
    :cond_2c
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 332
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Ljava/util/Calendar;->get(I)I

    move-result v6

    mul-int/lit16 v6, v6, 0x3e8

    .line 333
    const/4 v7, 0x6

    invoke-virtual {v2, v7}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v6, v2

    .line 334
    const-string v2, "sc_day"

    invoke-interface {p0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 335
    const-string v8, "sc_count"

    invoke-interface {p0, v8, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 336
    if-eq v7, v6, :cond_4e

    .line 337
    nop

    .line 338
    move v9, v4

    goto :goto_4f

    .line 336
    :cond_4e
    move v6, v7

    .line 340
    :goto_4f
    const/4 v7, 0x3

    if-lt v9, v7, :cond_53

    return v4

    .line 341
    :cond_53
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 342
    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 343
    invoke-interface {p0, v2, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    add-int/2addr v9, v5

    .line 344
    invoke-interface {p0, v8, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 345
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 346
    return v5
.end method

.method private static clearFallback(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 130
    const/4 v0, 0x0

    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    .line 131
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->notified:Z

    .line 132
    const-string v0, "OK - Accessibility working"

    sput-object v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastResult:Ljava/lang/String;

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Self-check: Accessibility working again ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "), resuming Accessibility engine"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 136
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    .line 137
    return-void
.end method

.method private static ensureChannel(Landroid/app/NotificationManager;Ljava/lang/String;)V
    .registers 5

    .line 350
    invoke-virtual {p0, p1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v0

    if-nez v0, :cond_16

    .line 351
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "MiraHz self-check"

    const/4 v2, 0x3

    invoke-direct {v0, p1, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 353
    const-string p1, "Tells you when MiraHz could not apply the refresh rate on an app"

    invoke-virtual {v0, p1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 355
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 357
    :cond_16
    return-void
.end method

.method private static handler()Landroid/os/Handler;
    .registers 2

    .line 73
    sget-object v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->handler:Landroid/os/Handler;

    if-nez v0, :cond_f

    .line 74
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->handler:Landroid/os/Handler;

    .line 76
    :cond_f
    sget-object v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public static isFallback()Z
    .registers 1

    .line 54
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    return v0
.end method

.method public static noteDispatch(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 10

    .line 261
    if-eqz p0, :cond_3d

    if-eqz p1, :cond_3d

    const/16 v0, 0x5a

    if-ge p2, v0, :cond_9

    goto :goto_3d

    .line 262
    :cond_9
    :try_start_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 263
    sget-object v2, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingPkg:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-wide/16 v3, 0xfa0

    if-eqz v2, :cond_24

    sget v2, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingRate:I

    if-ne p2, v2, :cond_24

    sget-wide v5, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingAt:J

    sub-long v5, v0, v5

    cmp-long v2, v5, v3

    if-gez v2, :cond_24

    .line 265
    return-void

    .line 267
    :cond_24
    sput-object p1, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingPkg:Ljava/lang/String;

    .line 268
    sput p2, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingRate:I

    .line 269
    sput-wide v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingAt:J

    .line 270
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 271
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSelfCheck;->handler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/rrs/dravion/ui/DravionSelfCheck$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/rrs/dravion/ui/DravionSelfCheck$3;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3a
    .catchall {:try_start_9 .. :try_end_3a} :catchall_3b

    .line 278
    goto :goto_3c

    .line 276
    :catchall_3b
    move-exception p0

    .line 279
    :goto_3c
    return-void

    .line 261
    :cond_3d
    :goto_3d
    return-void
.end method

.method private static notifyFailure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)V
    .registers 11

    .line 362
    const-string v0, " is running at "

    :try_start_2
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSelfCheck;->claimNotifySlot(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    .line 363
    :cond_9
    const-string v1, "notification"

    .line 364
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 365
    if-nez v1, :cond_14

    return-void

    .line 366
    :cond_14
    const-string v2, "mirahz_selfcheck"

    .line 367
    invoke-static {v1, v2}, Lcom/rrs/dravion/ui/DravionSelfCheck;->ensureChannel(Landroid/app/NotificationManager;Ljava/lang/String;)V

    .line 368
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 369
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 370
    nop

    .line 371
    if-eqz v3, :cond_31

    .line 372
    const/16 v4, 0xb2

    const/high16 v5, 0xc000000

    invoke-static {p0, v4, v3, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    goto :goto_32

    .line 371
    :cond_31
    const/4 v3, 0x0

    .line 376
    :goto_32
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 377
    new-instance v5, Landroid/app/Notification$Builder;

    invoke-direct {v5, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 378
    if-eqz v4, :cond_40

    goto :goto_43

    .line 379
    :cond_40
    const v4, 0x108008a

    .line 378
    :goto_43
    invoke-virtual {v5, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MiraHz could not apply "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " Hz"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 380
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " Hz. It did not work on this app."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 381
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, " Hz instead of "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " Hz. MiraHz checked itself: it did not work on this app. Open MiraHz to see the self-check result."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 383
    invoke-virtual {v2, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 389
    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 390
    if-eqz v3, :cond_bf

    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 391
    :cond_bf
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    add-int/lit16 p1, p1, 0x1780

    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    invoke-virtual {v1, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_ce
    .catchall {:try_start_2 .. :try_end_ce} :catchall_cf

    .line 394
    goto :goto_d0

    .line 392
    :catchall_cf
    move-exception p0

    .line 395
    :goto_d0
    return-void
.end method

.method public static onAppOpen(Landroid/app/Activity;)V
    .registers 6

    .line 92
    if-nez p0, :cond_3

    return-void

    .line 93
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 94
    const-string v1, "accessibility"

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 95
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_40

    .line 103
    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->resumeStamp:J

    .line 105
    sget-boolean v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    if-eqz v1, :cond_3c

    sget-wide v1, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastEventAtMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_3c

    sget-wide v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->resumeStamp:J

    sget-wide v3, Lcom/rrs/dravion/services/DravionAccessibilityService;->lastEventAtMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2710

    cmp-long v1, v1, v3

    if-gez v1, :cond_3c

    .line 107
    const-string v1, "event seen before resume"

    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionSelfCheck;->clearFallback(Landroid/content/Context;Ljava/lang/String;)V

    .line 109
    :cond_3c
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSelfCheck;->scheduleCheck(Landroid/app/Activity;Landroid/content/Context;)V

    .line 112
    goto :goto_4f

    .line 96
    :cond_40
    :goto_40
    sget-boolean p0, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    if-eqz p0, :cond_4d

    .line 97
    const/4 p0, 0x0

    sput-boolean p0, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    .line 98
    sput-boolean p0, Lcom/rrs/dravion/ui/DravionSelfCheck;->notified:Z

    .line 99
    const-string p0, "Not checked (engine not Accessibility)"

    sput-object p0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastResult:Ljava/lang/String;
    :try_end_4d
    .catchall {:try_start_3 .. :try_end_4d} :catchall_4e

    .line 101
    :cond_4d
    return-void

    .line 110
    :catchall_4e
    move-exception p0

    .line 113
    :goto_4f
    return-void
.end method

.method private static scheduleCheck(Landroid/app/Activity;Landroid/content/Context;)V
    .registers 4

    .line 116
    sget-object v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingCheck:Ljava/lang/Runnable;

    if-eqz v0, :cond_d

    .line 117
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSelfCheck;->handler()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 119
    :cond_d
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 120
    new-instance p0, Lcom/rrs/dravion/ui/DravionSelfCheck$1;

    invoke-direct {p0, v0, p1}, Lcom/rrs/dravion/ui/DravionSelfCheck$1;-><init>(Ljava/lang/ref/WeakReference;Landroid/content/Context;)V

    sput-object p0, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingCheck:Ljava/lang/Runnable;

    .line 126
    invoke-static {}, Lcom/rrs/dravion/ui/DravionSelfCheck;->handler()Landroid/os/Handler;

    move-result-object p0

    sget-object p1, Lcom/rrs/dravion/ui/DravionSelfCheck;->pendingCheck:Ljava/lang/Runnable;

    const-wide/16 v0, 0x9c4

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 127
    return-void
.end method

.method private static showPopup(Landroid/app/Activity;Landroid/content/Context;Z)V
    .registers 8

    .line 202
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_10

    .line 203
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->writerReady(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_10

    move p1, v0

    goto :goto_11

    :cond_10
    move p1, v1

    .line 204
    :goto_11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 205
    if-eqz p1, :cond_1e

    .line 206
    const-string p1, "MiraHz checked itself and Accessibility is not responding, so it has switched to Usage Access for now. Your Accessibility choice is saved and MiraHz will switch back by itself when Accessibility starts working again."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_23

    .line 212
    :cond_1e
    const-string p1, "MiraHz checked itself and Accessibility is not responding. Usage Access is not available either, so no engine can run until a permission is given. Your Accessibility choice is saved."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    :goto_23
    if-eqz p2, :cond_42

    .line 218
    const-string p1, "\n\nDesired "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget p2, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 219
    const-string p2, " Hz, actual "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget p2, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastActual:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " Hz."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    :cond_42
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 222
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 223
    const/16 p2, 0x14

    invoke-static {p0, p2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result p2

    .line 224
    invoke-virtual {p1, p2, p2, p2, p2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 225
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 226
    const-string v0, "Accessibility is not working"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 228
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 229
    const-string v0, "colorOnBackground"

    const/high16 v3, -0x1000000

    invoke-static {p0, v0, v1, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v4

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 231
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 233
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 235
    const/16 v2, 0xc

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p2, v1, v2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 236
    invoke-static {p0, v0, v1, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 238
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 239
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 240
    invoke-virtual {p2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 241
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 242
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 243
    const-string p2, "OK"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 244
    new-instance p2, Lcom/rrs/dravion/ui/DravionSelfCheck$2;

    invoke-direct {p2, p0}, Lcom/rrs/dravion/ui/DravionSelfCheck$2;-><init>(Landroid/app/Activity;)V

    const-string p0, "Accessibility settings"

    invoke-virtual {p1, p0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 250
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionUi;->showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    .line 251
    return-void
.end method

.method public static summary()Ljava/lang/String;
    .registers 4

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 59
    sget-object v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastResult:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    sget v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    const-string v2, " Hz"

    if-lez v1, :cond_1f

    .line 61
    const-string v1, "  desired "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    :cond_1f
    sget v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastActual:I

    if-lez v1, :cond_32

    .line 64
    const-string v1, "  actual "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastActual:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    :cond_32
    sget-boolean v1, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    if-eqz v1, :cond_3b

    .line 67
    const-string v1, "  (temporary Usage Access fallback)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    :cond_3b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static verifyDispatch(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 7

    .line 283
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmart;->serviceOn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 284
    :cond_7
    const-string v0, "fg"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionEventLog;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 285
    const-string v1, "req"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    .line 286
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_98

    if-eq v1, p2, :cond_20

    goto/16 :goto_98

    .line 287
    :cond_20
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSelfCheck;->actualHz(Landroid/content/Context;)I

    move-result v0

    .line 288
    if-lez v0, :cond_97

    add-int/lit8 v1, p2, -0xa

    if-lt v0, v1, :cond_2b

    goto :goto_97

    .line 289
    :cond_2b
    sput p2, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastDesired:I

    .line 290
    sput v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastActual:I

    .line 291
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionSelfCheck;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 292
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Self-check: could not apply "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Hz on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "), actual "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Hz - it did not work on this app"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 296
    const-string v2, "accessibility"

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_93

    .line 297
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_85

    .line 298
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityRunning()Z

    move-result v2

    if-nez v2, :cond_93

    .line 299
    :cond_85
    sget-boolean v2, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    if-nez v2, :cond_90

    .line 300
    const/4 v2, 0x1

    sput-boolean v2, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z

    .line 301
    const-string v2, "Accessibility not working - fallback Usage Access"

    sput-object v2, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastResult:Ljava/lang/String;

    .line 303
    :cond_90
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->sync(Landroid/content/Context;)V

    .line 305
    :cond_93
    invoke-static {p0, p1, v1, p2, v0}, Lcom/rrs/dravion/ui/DravionSelfCheck;->notifyFailure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_96
    .catchall {:try_start_0 .. :try_end_96} :catchall_99

    .line 308
    goto :goto_9a

    .line 288
    :cond_97
    :goto_97
    return-void

    .line 286
    :cond_98
    :goto_98
    return-void

    .line 306
    :catchall_99
    move-exception p0

    .line 309
    :goto_9a
    return-void
.end method

.method public static markFallbackFromBoot()V
    .registers 2

    # Fix181: boot self-check proved Accessibility dead; temporary
    # Usage fallback, preference kept, boot notification already
    # shown so no second popup on next app open.
    const/4 v0, 0x1
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->fallback:Z
    sput-boolean v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->notified:Z
    const-string v0, "Fallback to Usage (boot self-check)"
    sput-object v0, Lcom/rrs/dravion/ui/DravionSelfCheck;->lastResult:Ljava/lang/String;
    return-void
.end method

.method public static clearFallbackFromBoot(Landroid/content/Context;)V
    .registers 3

    const-string v0, "boot self-check event proof"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionSelfCheck;->clearFallback(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
