.class public final Lcom/rrs/dravion/ui/DravionDirectWrite;
.super Ljava/lang/Object;
.source "DravionDirectWrite.java"


# static fields
.field public static final NOT_HANDLED:I = -0x3e7

.field private static final TAG:Ljava/lang/String; = "DravionDirectWrite"

.field private static lastPathLog:Ljava/lang/String;

# Fix189: exact reason for the last putKey/deleteKey failure
# (key is added by tryDirect detail), so Diagnostics shows
# which key failed and why instead of a generic message.
.field private static lastFail:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    const-string v0, ""

    sput-object v0, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastPathLog:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method public static bindSettings(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    .line 83
    if-eqz p0, :cond_29

    if-nez p1, :cond_5

    goto :goto_29

    .line 87
    :cond_5
    :try_start_5
    const-string v0, "dr_modify_settings_row"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 88
    if-nez v0, :cond_e

    .line 89
    return-void

    .line 91
    :cond_e
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 92
    if-eqz p1, :cond_1c

    .line 93
    new-instance v0, Lcom/rrs/dravion/ui/DravionDirectWrite$1;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/ui/DravionDirectWrite$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    :cond_1c
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->refreshSettings(Landroid/app/Activity;)V
    :try_end_1f
    .catchall {:try_start_5 .. :try_end_1f} :catchall_20

    .line 103
    goto :goto_28

    .line 101
    :catchall_20
    move-exception p0

    .line 102
    const-string p1, "DravionDirectWrite"

    const-string v0, "bindSettings failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    :goto_28
    return-void

    .line 84
    :cond_29
    :goto_29
    return-void
.end method

.method public static canWrite(Landroid/content/Context;)Z
    .registers 2

    .line 38
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 39
    return v0

    .line 42
    :cond_4
    :try_start_4
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result p0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    return p0

    .line 43
    :catchall_9
    move-exception p0

    .line 44
    return v0
.end method

.method private static deleteKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 187
    const-string v0, "global"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 188
    sget-object v0, Landroid/provider/Settings$Global;->CONTENT_URI:Landroid/net/Uri;

    goto :goto_18

    .line 189
    :cond_b
    const-string v0, "secure"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 190
    sget-object v0, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    goto :goto_18

    .line 192
    :cond_16
    sget-object v0, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    .line 195
    :goto_18
    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_1a
    const-string v3, "name=?"

    new-array v4, v2, [Ljava/lang/String;

    aput-object p2, v4, v1

    invoke-virtual {p0, v0, v3, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_1a .. :try_end_23} :catchall_24

    .line 198
    goto :goto_25

    .line 196
    :catchall_24
    move-exception v0

    .line 199
    :goto_25
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionDirectWrite;->getKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2c

    .line 200
    return v2

    .line 203
    :cond_2c
    const/4 v0, 0x0

    :try_start_2d
    invoke-static {p0, p1, p2, v0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->putKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_39

    .line 206
    nop

    .line 207
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionDirectWrite;->getKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_38

    const/4 v1, 0x1

    goto :return_delete

    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete failed, readback="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastFail:Ljava/lang/String;

    :return_delete
    return v1

    .line 204
    :catchall_39
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastFail:Ljava/lang/String;

    .line 205
    return v1
.end method

.method private static getKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 212
    :try_start_0
    const-string v0, "global"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 213
    invoke-static {p0, p2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 215
    :cond_d
    const-string v0, "secure"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 216
    invoke-static {p0, p2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 218
    :cond_1a
    invoke-static {p0, p2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    return-object p0

    .line 219
    :catchall_1f
    move-exception p0

    .line 220
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isRateKey(Ljava/lang/String;)Z
    .registers 2

    .line 140
    const-string v0, "peak_refresh_rate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 141
    const-string v0, "user_refresh_rate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 142
    const-string v0, "min_refresh_rate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 143
    const-string v0, "oneplus_screen_refresh_rate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 144
    const-string v0, "refresh_rate_mode"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_2b

    :cond_29
    const/4 p0, 0x0

    goto :goto_2c

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    .line 140
    :goto_2c
    return p0
.end method

.method private static logPath(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 175
    const-class v0, Lcom/rrs/dravion/ui/DravionDirectWrite;

    monitor-enter v0

    .line 176
    :try_start_3
    sget-object v1, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastPathLog:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 177
    monitor-exit v0

    return-void

    .line 179
    :cond_d
    sput-object p1, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastPathLog:Ljava/lang/String;

    .line 180
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_19

    .line 181
    const-string v0, "DravionDirectWrite"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 183
    return-void

    .line 180
    :catchall_19
    move-exception p0

    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw p0
.end method

.method public static openSettings(Landroid/content/Context;)V
    .registers 6

    .line 54
    const-string v0, "android.settings.action.MANAGE_WRITE_SETTINGS"

    if-nez p0, :cond_5

    .line 55
    return-void

    .line 58
    :cond_5
    const/high16 v1, 0x10000000

    :try_start_7
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 59
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 60
    instance-of v3, p0, Landroid/app/Activity;

    if-nez v3, :cond_31

    .line 61
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 63
    :cond_31
    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_34
    .catchall {:try_start_7 .. :try_end_34} :catchall_35

    .line 64
    return-void

    .line 65
    :catchall_35
    move-exception v2

    .line 66
    const-string v3, "Could not open Modify system settings page"

    const-string v4, "DravionDirectWrite"

    invoke-static {v4, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    :try_start_3d
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 70
    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_49

    .line 71
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 73
    :cond_49
    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_4c
    .catchall {:try_start_3d .. :try_end_4c} :catchall_4d

    .line 78
    goto :goto_5e

    .line 74
    :catchall_4d
    move-exception v0

    .line 75
    const-string v1, "Could not open write settings list"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 76
    const-string v0, "dr_modify_settings_open_failed"

    const-string v1, "Could not open Modify system settings. Open Settings > Apps > MiraHz > Modify system settings."

    invoke-static {p0, v0, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 79
    :goto_5e
    return-void
.end method

.method private static parse(Ljava/lang/String;)[Ljava/lang/String;
    .registers 9

    .line 148
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 149
    return-object v0

    .line 151
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 152
    array-length v1, p0

    const/4 v2, 0x4

    if-lt v1, v2, :cond_78

    const/4 v1, 0x0

    aget-object v1, p0, v1

    const-string v3, "settings"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    goto :goto_78

    .line 155
    :cond_1e
    const/4 v1, 0x1

    aget-object v3, p0, v1

    const-string v4, "put"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "delete"

    if-nez v3, :cond_34

    aget-object v3, p0, v1

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    .line 156
    return-object v0

    .line 158
    :cond_34
    const-string v3, "system"

    const/4 v6, 0x2

    aget-object v7, p0, v6

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_54

    const-string v3, "global"

    aget-object v7, p0, v6

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_54

    aget-object v3, p0, v6

    .line 159
    const-string v6, "secure"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_54

    .line 160
    return-object v0

    .line 162
    :cond_54
    const/4 v3, 0x3

    aget-object v3, p0, v3

    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionDirectWrite;->isRateKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5e

    .line 163
    return-object v0

    .line 165
    :cond_5e
    aget-object v3, p0, v1

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6b

    array-length v3, p0

    const/4 v4, 0x5

    if-eq v3, v4, :cond_6b

    .line 166
    return-object v0

    .line 168
    :cond_6b
    aget-object v1, p0, v1

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_77

    array-length v1, p0

    if-eq v1, v2, :cond_77

    .line 169
    return-object v0

    .line 171
    :cond_77
    return-object p0

    .line 153
    :cond_78
    :goto_78
    return-object v0
.end method

.method private static putKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 13

    # Fix186: putString returning true is not proof on ColorOS;
    # read the key back and compare numerically ("1" vs "1.0").
    # Fix189: record the exact failure reason in lastFail, and
    # accept ColorOS normalising the 1 (=max) sentinel to the
    # real panel max (readback >=64) as success -- writing
    # peak/min=1 then reading back 120 is the write working,
    # not failing. A stale lower value (60) still fails.
    const-string v0, ""

    sput-object v0, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastFail:Ljava/lang/String;

    const-string v0, "global"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p0, p2, p3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :verify

    :cond_d
    const-string v0, "secure"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p0, p2, p3}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :verify

    :cond_1a
    invoke-static {p0, p2, p3}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    :verify
    if-nez v0, :readback

    const-string v0, "putString returned false"

    sput-object v0, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastFail:Ljava/lang/String;

    goto :fail

    :readback
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionDirectWrite;->getKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :compare

    const-string v0, "readback null"

    sput-object v0, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastFail:Ljava/lang/String;

    goto :fail

    :compare

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :ok

    :try_start_num
    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {p3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    cmpl-double v0, v2, v4
    :try_end_num
    .catchall {:try_start_num .. :try_end_num} :fail_parse

    if-eqz v0, :ok

    # Fix189 sentinel tolerance: expected <=1 (max) and
    # readback >=64 means ColorOS stored the real max rate.
    const-wide/high16 v6, 0x3ff0000000000000L

    cmpg-double v0, v4, v6

    if-gtz v0, :mismatch

    const-wide/high16 v6, 0x4050000000000000L

    cmpl-double v0, v2, v6

    if-ltz v0, :mismatch

    goto :ok

    :fail_parse
    move-exception v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "readback not numeric: "

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sput-object v8, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastFail:Ljava/lang/String;

    goto :fail

    :mismatch
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "readback="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v0, " expected="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sput-object v8, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastFail:Ljava/lang/String;

    goto :fail

    :ok
    const/4 v0, 0x1

    return v0

    :fail
    const/4 v0, 0x0

    return v0
.end method

.method public static refreshSettings(Landroid/app/Activity;)V
    .registers 5

    .line 108
    const-string v0, "dr_modify_settings_sub"

    if-nez p0, :cond_5

    .line 109
    return-void

    .line 112
    :cond_5
    :try_start_5
    const-string v1, "dr_modify_settings_value"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 113
    if-nez v1, :cond_e

    .line 114
    return-void

    .line 116
    :cond_e
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 117
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_32

    .line 118
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z

    move-result v2

    .line 119
    check-cast v1, Landroid/widget/TextView;

    if-eqz v2, :cond_27

    .line 120
    const-string v2, "dr_on"

    const-string v3, "On"

    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2f

    .line 121
    :cond_27
    const-string v2, "dr_off"

    const-string v3, "Off"

    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 119
    :goto_2f
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    :cond_32
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 124
    if-eqz v1, :cond_5a

    .line 125
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 126
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_5a

    .line 127
    check-cast v1, Landroid/widget/TextView;

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 128
    const-string v0, "dr_modify_settings_sub_on"

    const-string v2, "On - writes refresh rates directly. No Shizuku needed"

    invoke-static {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_57

    .line 130
    :cond_51
    const-string v2, "Off - turn on to write rates without Shizuku"

    invoke-static {p0, v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 127
    :goto_57
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_5a
    .catchall {:try_start_5 .. :try_end_5a} :catchall_5b

    .line 136
    :cond_5a
    goto :goto_63

    .line 134
    :catchall_5b
    move-exception p0

    .line 135
    const-string v0, "DravionDirectWrite"

    const-string v1, "refreshSettings failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 137
    :goto_63
    return-void
.end method

.method public static tryDirect([Ljava/lang/String;)I
    .registers 19

    .line 241
    move-object/from16 v0, p0

    const/16 v1, -0x3e7

    if-eqz v0, :cond_107

    array-length v2, v0

    if-nez v2, :cond_b

    goto/16 :goto_107

    .line 244
    :cond_b
    array-length v2, v0

    new-array v3, v2, [[Ljava/lang/String;

    .line 245
    const/4 v5, 0x0

    :goto_f
    array-length v6, v0

    if-ge v5, v6, :cond_20

    .line 246
    aget-object v6, v0, v5

    invoke-static {v6}, Lcom/rrs/dravion/ui/DravionDirectWrite;->parse(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    .line 247
    if-nez v6, :cond_1d

    .line 248
    return v1

    .line 245
    :cond_1d
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 251
    :cond_20
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 252
    if-nez v5, :cond_27

    .line 253
    return v1

    .line 255
    :cond_27
    invoke-static {v5}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 256
    const-string v0, "Rate writer: Shizuku shell (Modify system settings is off)"

    invoke-static {v5, v0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->logPath(Landroid/content/Context;Ljava/lang/String;)V

    .line 257
    return v1

    .line 259
    :cond_33
    # Fix197: chosen Wireless/Shizuku writer runs instead of direct.
    invoke-static {v5}, Lcom/rrs/dravion/ui/DravionWriterChoice;->skipDirect(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :writer_direct
    const-string v0, "Rate writer: chosen Wireless/Shizuku engine first (Modify direct skipped)"
    invoke-static {v5, v0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->logPath(Landroid/content/Context;Ljava/lang/String;)V
    return v1
    :writer_direct
    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 260
    nop

    .line 261
    nop

    .line 262
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 263
    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    :goto_42
    if-ge v9, v2, :cond_d5

    aget-object v12, v3, v9

    .line 264
    const/4 v0, 0x2

    aget-object v13, v12, v0

    .line 265
    const/4 v0, 0x3

    aget-object v14, v12, v0

    .line 268
    const/4 v15, 0x4

    const/16 v16, 0x0

    :try_start_4d
    const-string v0, "delete"

    aget-object v4, v12, v8

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 269
    invoke-static {v6, v13, v14}, Lcom/rrs/dravion/ui/DravionDirectWrite;->deleteKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :goto_62

    .line 271
    :cond_5c
    # Fix189: user_refresh_rate=1 is not a real user rate;
    # ColorOS can clamp/reject it and keep a stale 60 cap.
    # The 1 sentinel means panel max (peak/min carry it), so
    # delete the user key instead: no user cap remains.
    const-string v0, "system"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :put_normal

    const-string v0, "user_refresh_rate"

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :put_normal

    aget-object v0, v12, v15

    const-string v4, "1"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :user_sentinel

    const-string v4, "1.0"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :put_normal

    :user_sentinel
    const/16 v16, 0x1

    invoke-static {v6, v13, v14}, Lcom/rrs/dravion/ui/DravionDirectWrite;->deleteKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :goto_62

    :put_normal
    aget-object v0, v12, v15

    invoke-static {v6, v13, v14, v0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->putKey(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_62
    .catchall {:try_start_4d .. :try_end_62} :catchall_63

    .line 276
    :goto_62
    goto :goto_88

    .line 273
    :catchall_63
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastFail:Ljava/lang/String;

    .line 274
    nop

    .line 275
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Direct write failed: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "DravionDirectWrite"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 277
    :goto_88
    if-nez v0, :cond_95

    # Fix189: only system peak/min (and other system keys)
    # are hard failures. user_refresh_rate and global/secure
    # keys are optional: with Shizuku the shell redoes them,
    # without a shell writer they are skipped and the direct system
    # write still counts as success (exact reason logged).
    const-string v1, "system"

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_94

    const-string v1, "user_refresh_rate"

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_94

    const/4 v10, 0x0

    goto :goto_95

    :cond_94
    const/4 v11, 0x1

    .line 284
    :cond_95
    :goto_95
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_a0

    .line 285
    const/16 v1, 0x20

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 287
    :cond_a0
    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v4, 0x3a

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v16, :detail_normal

    const-string v1, "=deleted(user sentinel)"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_c8

    :detail_normal
    const-string v1, "put"

    aget-object v4, v12, v8

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c3

    .line 289
    const/16 v1, 0x3d

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v4, v12, v15

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_c8

    .line 291
    :cond_c3
    const-string v1, "=deleted"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    :goto_c8
    if-nez v0, :cond_cf

    const-string v0, "(failed: "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/rrs/dravion/ui/DravionDirectWrite;->lastFail:Ljava/lang/String;

    if-eqz v0, :fail_unknown

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :fail_reason

    :fail_unknown
    const-string v0, "unknown"

    :fail_reason
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x29

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 263
    :cond_cf
    add-int/lit8 v9, v9, 0x1

    const/16 v1, -0x3e7

    goto/16 :goto_42

    .line 297
    :cond_d5
    if-nez v10, :cond_df

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rate writer: direct failed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ; Android blocks direct peak/min writes for modern apps (targetSdk 23+), falling back to Shizuku shell"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->logPath(Landroid/content/Context;Ljava/lang/String;)V

    .line 301
    const/16 v1, -0x3e7

    return v1

    .line 303
    :cond_df
    const/16 v1, -0x3e7

    if-eqz v11, :cond_ef

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z

    move-result v0

    if-eqz v0, :optional_skip

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rate writer: direct system peak/min done, optional key failed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ; Shizuku shell for optional keys"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->logPath(Landroid/content/Context;Ljava/lang/String;)V

    const/16 v1, -0x3e7

    return v1

    :optional_skip
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rate writer: direct (Modify system settings) "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ; optional key skipped (no Shizuku)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->logPath(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v1, 0x0

    return v1

    .line 307
    :cond_ef
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rate writer: direct (Modify system settings) "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->logPath(Landroid/content/Context;Ljava/lang/String;)V

    .line 308
    const/4 v1, 0x0

    return v1

    .line 242
    :cond_107
    :goto_107
    const/16 v1, -0x3e7

    return v1
.end method

.method public static writerReady(Landroid/content/Context;)Z
    .registers 2

    # Fix191: writer = Modify OR Shizuku OR paired Wireless debugging.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :ready
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z
    move-result v0
    if-nez v0, :ready
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->writerReady(Landroid/content/Context;)Z
    move-result v0
    return v0
    :ready
    const/4 v0, 0x1
    return v0
.end method
