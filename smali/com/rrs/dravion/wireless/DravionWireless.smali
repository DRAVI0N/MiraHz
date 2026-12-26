.class public final Lcom/rrs/dravion/wireless/DravionWireless;
.super Ljava/lang/Object;
.source "DravionWireless.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;,
        Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;,
        Lcom/rrs/dravion/wireless/DravionWireless$Pt;,
        Lcom/rrs/dravion/wireless/DravionWireless$Msg;,
        Lcom/rrs/dravion/wireless/DravionWireless$KeepAliveRunnable;,
        Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;,
        Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver;,
        Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;,
        Lcom/rrs/dravion/wireless/DravionWireless$WifiFreeClick;
    }
.end annotation


# static fields
.field private static final AUTH_RSAPUBLICKEY:I = 0x3

.field private static final AUTH_SIGNATURE:I = 0x2

.field private static final AUTH_TOKEN:I = 0x1

.field private static final A_AUTH:I = 0x48545541

.field private static final A_CLSE:I = 0x45534c43

.field private static final A_CNXN:I = 0x4e584e43

.field private static final A_OKAY:I = 0x59414b4f

.field private static final A_OPEN:I = 0x4e45504f

.field private static final A_STLS:I = 0x534c5453

.field private static final A_WRTE:I = 0x45545257

.field private static final CHANNEL:Ljava/lang/String; = "mirahz_wireless"

.field private static final D:Ljava/math/BigInteger;

.field private static final L:Ljava/math/BigInteger;

.field private static final LOCK:Ljava/lang/Object;

.field private static final NOTIF_ID:I = 0x4a9d

.field public static final NOT_HANDLED:I = -0x3e7

.field private static final P:Ljava/math/BigInteger;

.field private static final POINT_M:Ljava/lang/String; = "5ada7e4bf6ddd9adb6626d32131c6b5c51a1e347a3478f53cfcf441b88eed12e"

.field private static final POINT_N:Ljava/lang/String; = "10e3df0ae37d8e7a99b5fe74b44672103dbddcbd06af680d71329a11693bc778"

.field private static final PREF_LAST_ERR:Ljava/lang/String; = "dr_wireless_last_err"

.field private static final PREF_LAST_OK:Ljava/lang/String; = "dr_wireless_last_ok"

.field private static final PREF_PAIRED:Ljava/lang/String; = "dr_wireless_paired"

.field private static final PREF_PORT:Ljava/lang/String; = "dr_wireless_port"

.field private static final SQRT_M1:Ljava/math/BigInteger;

.field private static final TAG:Ljava/lang/String; = "DravionWireless"

.field private static volatile autoPairRunning:Z

.field private static connectFailStreak:I

.field private static volatile connectedFlag:Z

.field private static connectedPort:I

.field private static forceAutoEnableNext:Z

.field private static forcePlainNext:Z

.field private static lastBackoffLogMs:J

.field private static in:Ljava/io/InputStream;

.field private static keepAliveThread:Ljava/lang/Thread;

.field private static lastActivityMs:J

.field private static volatile lastAutoCodeHash:Ljava/lang/String;

.field private static lastAutoEnableLoopMs:J

.field private static lastConnectFailMs:J

.field private static lastError:Ljava/lang/String;

.field private static lastGuideNotifyMs:J

.field private static lastPlainAdbTryMs:J

.field private static lastPlainOkMs:J

.field private static lastPlainFailMs:J

.field private static quietConnectLog:Z

.field private static lastShizukuGrantTryMs:J

.field private static nextLocalId:I

.field private static out:Ljava/io/OutputStream;

.field private static volatile pairedCache:I

.field private static volatile pairingPendingUntil:J

.field private static secureGrantDone:Z

.field private static socket:Ljava/net/Socket;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 124
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->LOCK:Ljava/lang/Object;

    .line 128
    const/4 v0, 0x1

    sput v0, Lcom/rrs/dravion/wireless/DravionWireless;->nextLocalId:I

    .line 129
    const-string v0, ""

    sput-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    .line 135
    const/4 v1, 0x0

    sput v1, Lcom/rrs/dravion/wireless/DravionWireless;->connectedPort:I

    .line 136
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastActivityMs:J

    .line 138
    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastGuideNotifyMs:J

    .line 147
    sput-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->secureGrantDone:Z

    .line 148
    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastAutoEnableLoopMs:J

    .line 160
    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastShizukuGrantTryMs:J

    .line 161
    sput-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->forceAutoEnableNext:Z

    .line 172
    sput-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->connectedFlag:Z

    .line 173
    const/4 v4, -0x1

    sput v4, Lcom/rrs/dravion/wireless/DravionWireless;->pairedCache:I

    .line 192
    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastConnectFailMs:J

    .line 193
    sput v1, Lcom/rrs/dravion/wireless/DravionWireless;->connectFailStreak:I

    .line 194
    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainAdbTryMs:J

    .line 701
    sget-object v4, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v4

    .line 702
    const-wide/16 v5, 0x13

    invoke-static {v5, v6}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    sput-object v4, Lcom/rrs/dravion/wireless/DravionWireless;->P:Ljava/math/BigInteger;

    .line 703
    sget-object v5, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    const/16 v6, 0xfc

    invoke-virtual {v5, v6}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v5

    new-instance v6, Ljava/math/BigInteger;

    const-string v7, "27742317777372353535851937790883648493"

    invoke-direct {v6, v7}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    .line 704
    invoke-virtual {v5, v6}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v5

    sput-object v5, Lcom/rrs/dravion/wireless/DravionWireless;->L:Ljava/math/BigInteger;

    .line 705
    const-wide/32 v5, -0x1db41

    invoke-static {v5, v6}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v5

    .line 706
    const-wide/32 v6, 0x1db42

    invoke-static {v6, v7}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v5

    sput-object v5, Lcom/rrs/dravion/wireless/DravionWireless;->D:Ljava/math/BigInteger;

    .line 707
    const-wide/16 v5, 0x2

    invoke-static {v5, v6}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v5

    sget-object v6, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    .line 708
    invoke-virtual {v4, v6}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v6

    const-wide/16 v7, 0x4

    invoke-static {v7, v8}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Ljava/math/BigInteger;->modPow(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    sput-object v4, Lcom/rrs/dravion/wireless/DravionWireless;->SQRT_M1:Ljava/math/BigInteger;

    .line 1955
    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->pairingPendingUntil:J

    .line 1956
    sput-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->autoPairRunning:Z

    .line 1957
    sput-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastAutoCodeHash:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 104
    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 104
    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 104
    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->showResultNotification(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;)V
    .registers 3

    .line 104
    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/wireless/DravionWireless;->startEasyPairingFromUi(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;)V
    .registers 1

    .line 104
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->keepAliveTick(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$302(J)J
    .registers 2

    .line 104
    sput-wide p0, Lcom/rrs/dravion/wireless/DravionWireless;->pairingPendingUntil:J

    return-wide p0
.end method

.method static synthetic access$400(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 104
    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->showPairingNotification(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;)Z
    .registers 1

    .line 104
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$602(Z)Z
    .registers 1

    .line 104
    sput-boolean p0, Lcom/rrs/dravion/wireless/DravionWireless;->forceAutoEnableNext:Z

    return p0
.end method

.method static synthetic access$902(Z)Z
    .registers 1

    .line 104
    sput-boolean p0, Lcom/rrs/dravion/wireless/DravionWireless;->autoPairRunning:Z

    return p0
.end method

.method public static activityAlive(Landroid/app/Activity;)Z
    .registers 2

    .line 224
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_10

    .line 226
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    .line 224
    :goto_11
    return p0
.end method

.method private static adbPublicKeyBytes(Ljava/security/KeyPair;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 665
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object p0

    check-cast p0, Ljava/security/interfaces/RSAPublicKey;

    .line 666
    invoke-interface {p0}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v0

    .line 667
    nop

    .line 668
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 669
    const/16 v2, 0x40

    invoke-static {v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLe32(Ljava/io/ByteArrayOutputStream;I)V

    .line 671
    sget-object v3, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v3

    .line 672
    invoke-virtual {v0, v3}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    .line 673
    invoke-virtual {v3, v4}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v3}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v3

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    .line 674
    long-to-int v3, v3

    invoke-static {v1, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLe32(Ljava/io/ByteArrayOutputStream;I)V

    .line 675
    invoke-static {v1, v0, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLeWords(Ljava/io/ByteArrayOutputStream;Ljava/math/BigInteger;I)V

    .line 676
    sget-object v3, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    const/16 v4, 0x1000

    invoke-virtual {v3, v4}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    .line 677
    invoke-static {v1, v0, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLeWords(Ljava/io/ByteArrayOutputStream;Ljava/math/BigInteger;I)V

    .line 678
    invoke-interface {p0}, Ljava/security/interfaces/RSAPublicKey;->getPublicExponent()Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigInteger;->intValue()I

    move-result p0

    invoke-static {v1, p0}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLe32(Ljava/io/ByteArrayOutputStream;I)V

    .line 679
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    .line 680
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " mirahz@wireless\u0000"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method private static aesGcm(Z[BJ[B)[B
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 832
    const/16 v0, 0xc

    new-array v0, v0, [B

    .line 833
    const/4 v1, 0x0

    :goto_5
    const/16 v2, 0x8

    if-ge v1, v2, :cond_17

    mul-int/lit8 v2, v1, 0x8

    shr-long v2, p2, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 834
    :cond_17
    const-string p2, "AES/GCM/NoPadding"

    invoke-static {p2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p2

    .line 835
    if-eqz p0, :cond_21

    const/4 p0, 0x1

    goto :goto_22

    :cond_21
    const/4 p0, 0x2

    :goto_22
    new-instance p3, Ljavax/crypto/spec/SecretKeySpec;

    const-string v1, "AES"

    invoke-direct {p3, p1, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance p1, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v1, 0x80

    invoke-direct {p1, v1, v0}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    invoke-virtual {p2, p0, p3, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 837
    invoke-virtual {p2, p4}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    return-object p0
.end method

.method private static appCtx()Landroid/content/Context;
    .registers 1

    .line 331
    :try_start_0
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object v0

    .line 332
    :catchall_5
    move-exception v0

    .line 333
    const/4 v0, 0x0

    return-object v0
.end method

.method private static autoEnableLoopDue()Z
    .registers 8

    .line 1471
    sget-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->forceAutoEnableNext:Z

    .line 1472
    const/4 v1, 0x0

    sput-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->forceAutoEnableNext:Z

    .line 1473
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1474
    if-nez v0, :cond_17

    sget-wide v4, Lcom/rrs/dravion/wireless/DravionWireless;->lastAutoEnableLoopMs:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x7530

    cmp-long v0, v4, v6

    if-ltz v0, :cond_16

    goto :goto_17

    .line 1478
    :cond_16
    return v1

    .line 1475
    :cond_17
    :goto_17
    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastAutoEnableLoopMs:J

    .line 1476
    const/4 v0, 0x1

    return v0
.end method

.method private static awaitLatch(Ljava/util/concurrent/CountDownLatch;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1110
    int-to-long v0, p1

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 1111
    return-void
.end method

.method private static basePoint()Lcom/rrs/dravion/wireless/DravionWireless$Pt;
    .registers 3

    .line 716
    const-wide/16 v0, 0x4

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    .line 717
    const-wide/16 v1, 0x5

    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v1

    sget-object v2, Lcom/rrs/dravion/wireless/DravionWireless;->P:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    .line 718
    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->recoverX(Ljava/math/BigInteger;Z)Ljava/math/BigInteger;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/rrs/dravion/wireless/DravionWireless$Pt;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    return-object v1
.end method

.method private static bigToLe(Ljava/math/BigInteger;I)[B
    .registers 6

    .line 786
    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p0

    .line 787
    new-array v0, p1, [B

    .line 788
    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v2, p1, :cond_19

    .line 789
    array-length v3, p0

    add-int/lit8 v3, v3, -0x1

    sub-int/2addr v3, v2

    .line 790
    if-ltz v3, :cond_13

    aget-byte v3, p0, v3

    goto :goto_14

    :cond_13
    move v3, v1

    :goto_14
    aput-byte v3, v0, v2

    .line 788
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 792
    :cond_19
    return-object v0
.end method

.method public static bindSettings(Landroid/app/Activity;Landroid/view/View;)V
    .registers 11

    .line 2197
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isMainThread()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 2198
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;

    const/4 v3, 0x5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v1

    move-object v4, p0

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;-><init>(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2201
    return-void

    .line 2204
    :cond_1f
    if-eqz p0, :cond_49

    if-nez p1, :cond_24

    goto :goto_49

    .line 2205
    :cond_24
    :try_start_24
    const-string v0, "dr_wireless_row"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 2206
    if-nez v0, :cond_2d

    return-void

    .line 2207
    :cond_2d
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 2208
    if-nez p1, :cond_34

    return-void

    .line 2209
    :cond_34
    new-instance v0, Lcom/rrs/dravion/wireless/DravionWireless$5;

    invoke-direct {v0, p0}, Lcom/rrs/dravion/wireless/DravionWireless$5;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2214
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->refreshSettings(Landroid/app/Activity;)V
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_40

    .line 2217
    goto :goto_48

    .line 2215
    :catchall_40
    move-exception p0

    .line 2216
    const-string p1, "DravionWireless"

    const-string v0, "bindSettings failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2218
    :goto_48
    return-void

    .line 2204
    :cond_49
    :goto_49
    return-void
.end method

.method private static button(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/Button;
    .registers 6

    .line 2286
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2287
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2288
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 2289
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 2290
    const/16 v1, 0x34

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 2291
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setGravity(I)V

    .line 2292
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 2293
    if-eqz p2, :cond_38

    .line 2294
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 2295
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result p2

    invoke-static {p0, p2, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->rounded(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_53

    .line 2297
    :cond_38
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->textColor(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 2298
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->pale(Landroid/content/Context;)I

    move-result p2

    .line 2299
    const-string v1, "drOutline"

    const v2, -0x3b334a

    invoke-static {p0, v1, p1, v2}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result p1

    .line 2298
    invoke-static {p0, p2, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->rounded(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2301
    :goto_53
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2304
    const/16 p2, 0xa

    invoke-static {p0, p2}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2305
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2306
    return-object v0
.end method

.method public static capture(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1867
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->appCtx()Landroid/content/Context;

    move-result-object v0

    .line 1868
    const/4 v1, 0x0

    if-eqz v0, :cond_c9

    if-eqz p0, :cond_c9

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->isPaired(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_11

    goto/16 :goto_c9

    .line 1869
    :cond_11
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 1872
    const-string p0, "Wireless shell: main-thread capture refused (ANR guard), background caller required"

    invoke-static {v0, p0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1874
    return-object v1

    .line 1876
    :cond_1d
    sget-object v2, Lcom/rrs/dravion/wireless/DravionWireless;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 1877
    const/4 v1, 0x0

    :goto_21
    const/4 v3, 0x2

    if-ge v1, v3, :cond_af

    .line 1879
    :try_start_24
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->connectLocked(Landroid/content/Context;)V

    .line 1880
    invoke-static {v0, p0}, Lcom/rrs/dravion/wireless/DravionWireless;->shellLocked(Landroid/content/Context;Ljava/lang/String;)Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;

    move-result-object v3

    .line 1881
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Wireless shell rc="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v3, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " cmd="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1882
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v3, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v3, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stdout:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v3, v3, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stderr:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_74
    .catchall {:try_start_24 .. :try_end_74} :catchall_76

    :try_start_74
    monitor-exit v2

    return-object p0

    .line 1883
    :catchall_76
    move-exception v3

    .line 1884
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1885
    invoke-static {v3}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    invoke-static {v3}, Lcom/rrs/dravion/wireless/DravionWireless;->shouldLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :capture_fail_quiet

    .line 1886
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Wireless shell failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    :capture_fail_quiet
    .line 1887
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "dr_wireless_last_err"

    sget-object v5, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    .line 1888
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1877
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_21

    .line 1891
    :cond_af
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-1\n\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v2

    return-object p0

    .line 1892
    :catchall_c6
    move-exception p0

    monitor-exit v2
    :try_end_c8
    .catchall {:try_start_74 .. :try_end_c8} :catchall_c6

    throw p0

    .line 1868
    :cond_c9
    :goto_c9
    return-object v1
.end method

.method private static certFile(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 348
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "wireless_adb_cert.der"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static closeLocked()V
    .registers 2

    .line 1159
    const/4 v0, 0x0

    sput-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->connectedFlag:Z

    .line 1160
    :try_start_3
    sget-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    goto :goto_c

    :catchall_b
    move-exception v1

    .line 1161
    :cond_c
    :goto_c
    const/4 v1, 0x0

    sput-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    .line 1162
    sput-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->in:Ljava/io/InputStream;

    .line 1163
    sput-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->out:Ljava/io/OutputStream;

    .line 1164
    sput v0, Lcom/rrs/dravion/wireless/DravionWireless;->connectedPort:I

    .line 1165
    return-void
.end method

.method private static collectText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/StringBuilder;I)V
    .registers 6

    .line 2053
    if-eqz p0, :cond_46

    const/16 v0, 0xc

    if-gt p2, v0, :cond_46

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x1f40

    if-le v0, v1, :cond_f

    goto :goto_46

    .line 2054
    :cond_f
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 2055
    const/16 v1, 0xa

    if-eqz v0, :cond_1e

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2056
    :cond_1e
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    .line 2057
    if-eqz v0, :cond_2b

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2058
    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_45

    .line 2059
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 2060
    if-eqz v1, :cond_42

    .line 2061
    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->collectText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/StringBuilder;I)V

    .line 2062
    :try_start_3d
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_41

    goto :goto_42

    :catchall_41
    move-exception v1

    .line 2058
    :cond_42
    :goto_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    .line 2065
    :cond_45
    return-void

    .line 2053
    :cond_46
    :goto_46
    return-void
.end method

.method private static varargs concat([[B)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 419
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_11

    aget-object v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 420
    :cond_11
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static connectBackoffActive()Z
    .registers 8

    .line 1557
    sget-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->forceAutoEnableNext:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 1558
    :cond_6
    sget-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastConnectFailMs:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_f

    return v1

    .line 1559
    :cond_f
    sget v0, Lcom/rrs/dravion/wireless/DravionWireless;->connectFailStreak:I

    const/4 v2, 0x4

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const-wide/16 v2, 0x7530

    shl-long/2addr v2, v0

    .line 1560
    const-wide/32 v4, 0x493e0

    cmp-long v0, v2, v4

    if-lez v0, :cond_21

    move-wide v2, v4

    .line 1561
    :cond_21
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lcom/rrs/dravion/wireless/DravionWireless;->lastConnectFailMs:J

    sub-long/2addr v4, v6

    cmp-long v0, v4, v2

    if-gez v0, :cond_2d

    const/4 v1, 0x1

    :cond_2d
    return v1
.end method

.method private static connectLocked(Landroid/content/Context;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1566
    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_13

    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 1567
    :cond_13
    # Fix205 plain-first: opt-in plain 5555 is tried before TLS
    # cached port, mDNS, auto-enable rounds and the TLS backoff
    # gate, on every connect/reconnect/keepalive (all of them go
    # through connectLocked). tryPlainAdb5555 itself gates on the
    # opt-in, connects directly when 5555 already listens, and
    # fails quietly inside its own short fail window.
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->tryPlainAdb5555(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :plain_first_miss205

    return-void

    :plain_first_miss205
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->connectBackoffActive()Z

    move-result v0

    if-nez v0, :cond_1d8

    .line 1572
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1573
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "dr_wireless_port"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 1574
    nop

    .line 1578
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z

    move-result v1

    .line 1579
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Wireless connect: state paired="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->isPaired(Landroid/content/Context;)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " cachedPort="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " grant="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " adb_wifi_enabled="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1582
    const-string v4, "adb_wifi_enabled"

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->globalInt(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " adb_enabled="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1583
    const-string v4, "adb_enabled"

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->globalInt(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1579
    invoke-static {p0, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1584
    if-nez v1, :cond_7f

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->tryGrantViaShizuku(Landroid/content/Context;)Z

    .line 1589
    :cond_7f
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->writeAutoEnableKeys(Landroid/content/Context;I)Z

    move-result v3

    .line 1590
    if-eqz v3, :cond_8b

    const-wide/16 v4, 0x5dc

    invoke-static {v4, v5}, Lcom/rrs/dravion/wireless/DravionWireless;->sleepQuiet(J)V

    .line 1591
    :cond_8b
    const-string v4, " failed ("

    if-lez v0, :cond_c1

    .line 1593
    :try_start_8f
    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->openConnection(Landroid/content/Context;I)V
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_92} :catch_93

    .line 1594
    return-void

    .line 1595
    :catch_93
    move-exception v5

    .line 1596
    nop

    .line 1597
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1598
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Wireless connect: saved port "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1599
    invoke-static {v5}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "), searching"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1598
    invoke-static {p0, v6}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_c2

    .line 1591
    :cond_c1
    const/4 v5, 0x0

    .line 1602
    :goto_c2
    const/16 v6, 0xbb8

    const-string v7, "_adb-tls-connect._tcp"

    invoke-static {p0, v7, v6}, Lcom/rrs/dravion/wireless/DravionWireless;->discoverPort(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    .line 1603
    if-lez v6, :cond_ce

    move v8, v6

    goto :goto_cf

    :cond_ce
    move v8, v0

    .line 1604
    :goto_cf
    const-string v9, ")"

    if-lez v6, :cond_104

    if-eq v6, v0, :cond_104

    .line 1606
    :try_start_d5
    invoke-static {p0, v6}, Lcom/rrs/dravion/wireless/DravionWireless;->openConnection(Landroid/content/Context;I)V
    :try_end_d8
    .catch Ljava/lang/Exception; {:try_start_d5 .. :try_end_d8} :catch_d9

    .line 1607
    return-void

    .line 1608
    :catch_d9
    move-exception v5

    .line 1609
    nop

    .line 1610
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1611
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Wireless connect: discovered port "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1612
    invoke-static {v5}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1611
    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1618
    :cond_104
    if-lez v0, :cond_10f

    .line 1620
    :try_start_106
    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->openConnection(Landroid/content/Context;I)V
    :try_end_109
    .catch Ljava/lang/Exception; {:try_start_106 .. :try_end_109} :catch_10a

    .line 1621
    return-void

    .line 1622
    :catch_10a
    move-exception v5

    .line 1623
    nop

    .line 1624
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1631
    :cond_10f
    # Fix205: plain 5555 already tried first at connect start;
    # no late plain attempt after TLS cached/mDNS any more.
    .line 1642
    :cond_116
    if-eqz v3, :cond_19e

    # Fix205: TLS auto-enable rounds are skipped entirely while
    # plain 5555 worked recently; they only run as fallback after
    # a plain attempt failed and plain has not worked lately.
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->plainRecentlyOk205(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :tls_rounds205

    const-string v4, "Wireless plain-first: TLS auto-enable rounds skipped (plain 5555 worked recently)"

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    goto :cond_19e

    :tls_rounds205
    .line 1643
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->autoEnableLoopDue()Z

    move-result v4

    if-eqz v4, :cond_199

    .line 1644
    const/4 v4, 0x2

    :goto_11f
    const/4 v6, 0x3

    if-gt v4, v6, :cond_19e

    .line 1645
    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->writeAutoEnableKeys(Landroid/content/Context;I)Z

    .line 1646
    const-wide/16 v10, 0x9c4

    invoke-static {v10, v11}, Lcom/rrs/dravion/wireless/DravionWireless;->sleepQuiet(J)V

    .line 1647
    nop

    .line 1648
    const/16 v10, 0xfa0

    invoke-static {p0, v7, v10}, Lcom/rrs/dravion/wireless/DravionWireless;->discoverPort(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v10

    filled-new-array {v8, v0, v10}, [I

    move-result-object v10

    .line 1650
    move v11, v2

    :goto_136
    if-ge v11, v6, :cond_169

    aget v12, v10, v11

    .line 1651
    if-gtz v12, :cond_13d

    goto :goto_166

    .line 1653
    :cond_13d
    :try_start_13d
    invoke-static {p0, v12}, Lcom/rrs/dravion/wireless/DravionWireless;->openConnection(Landroid/content/Context;I)V

    .line 1654
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Wireless auto-enable: adbd back on round "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v13, " port "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_160
    .catch Ljava/lang/Exception; {:try_start_13d .. :try_end_160} :catch_161

    .line 1657
    return-void

    .line 1658
    :catch_161
    move-exception v5

    .line 1659
    nop

    .line 1660
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1650
    :goto_166
    add-int/lit8 v11, v11, 0x1

    goto :goto_136

    :cond_169
    # Fix205 quiet backoff: no per-round adbd-not-up log spam;
    # the single backing-off failure line after the rounds is
    # the one quiet failure for this window.
    add-int/lit8 v4, v4, 0x1

    goto :goto_11f

    .line 1669
    :cond_199
    # Fix205 quiet: retry-loop throttled is not logged any more;
    # one backing-off failure line per window is enough.

    .line 1675
    :cond_19e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/rrs/dravion/wireless/DravionWireless;->lastConnectFailMs:J

    .line 1676
    sget v0, Lcom/rrs/dravion/wireless/DravionWireless;->connectFailStreak:I

    const/16 v2, 0xa

    if-ge v0, v2, :cond_1ad

    add-int/2addr v0, v1

    sput v0, Lcom/rrs/dravion/wireless/DravionWireless;->connectFailStreak:I

    .line 1677
    :cond_1ad
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Wireless connect: failed, backing off (streak "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/rrs/dravion/wireless/DravionWireless;->connectFailStreak:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "); rate writes fall back to Modify/Shizuku meanwhile"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1680
    new-instance p0, Ljava/io/IOException;

    if-eqz v3, :cond_1d2

    .line 1681
    const-string v0, "Wireless debugging not found (auto re-enable tried; Android may still need Wi-Fi on for first start, or turn Wireless debugging on in Developer options)"

    goto :goto_1d4

    .line 1685
    :cond_1d2
    const-string v0, "Wireless debugging not found. One-time setup: turn Wi-Fi and Wireless debugging on once and tap Test connection, or keep Shizuku running and authorized; after that MiraHz turns Wireless debugging back on by itself, no pairing again"

    :goto_1d4
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1568
    :cond_1d8
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Wireless reconnect backing off after repeated adbd failures; rate writes use Modify/Shizuku fallback meanwhile"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static decodePoint([B)Lcom/rrs/dravion/wireless/DravionWireless$Pt;
    .registers 4

    .line 738
    array-length v0, p0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_2f

    .line 739
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 740
    const/16 v0, 0x1f

    aget-byte v1, p0, v0

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_15

    const/4 v2, 0x1

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    .line 741
    :goto_16
    and-int/lit8 v1, v1, 0x7f

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 742
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->leToBig([B)Ljava/math/BigInteger;

    move-result-object p0

    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->P:Ljava/math/BigInteger;

    invoke-virtual {p0, v0}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    .line 743
    new-instance v0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    invoke-static {p0, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->recoverX(Ljava/math/BigInteger;Z)Ljava/math/BigInteger;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/rrs/dravion/wireless/DravionWireless$Pt;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    return-object v0

    .line 738
    :cond_2f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "bad point size"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static der(I[B)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 398
    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 399
    array-length p0, p1

    invoke-static {v0, p0}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLen(Ljava/io/ByteArrayOutputStream;I)V

    .line 400
    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 401
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static discoverPort(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 11

    .line 1059
    const-string v0, "servicediscovery"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/nsd/NsdManager;

    .line 1060
    const/4 v1, -0x1

    if-nez v0, :cond_c

    return v1

    .line 1061
    :cond_c
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1062
    filled-new-array {v1}, [I

    move-result-object v1

    .line 1063
    nop

    .line 1065
    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_19
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "wifi"

    .line 1066
    invoke-virtual {v6, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/WifiManager;

    .line 1067
    if-eqz v6, :cond_35

    .line 1068
    const-string v7, "mirahz-wireless"

    invoke-virtual {v6, v7}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object v5

    .line 1069
    invoke-virtual {v5, v4}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    .line 1070
    invoke-virtual {v5}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V
    :try_end_33
    .catchall {:try_start_19 .. :try_end_33} :catchall_34

    goto :goto_35

    .line 1072
    :catchall_34
    move-exception v6

    :cond_35
    :goto_35
    nop

    .line 1073
    new-instance v6, Lcom/rrs/dravion/wireless/DravionWireless$2;

    invoke-direct {v6, v2, v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless$2;-><init>(Ljava/util/concurrent/CountDownLatch;Landroid/net/nsd/NsdManager;[I)V

    .line 1096
    :try_start_3b
    invoke-virtual {v0, p1, v3, v6}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V

    .line 1097
    invoke-static {v2, p2}, Lcom/rrs/dravion/wireless/DravionWireless;->awaitLatch(Ljava/util/concurrent/CountDownLatch;I)V
    :try_end_41
    .catchall {:try_start_3b .. :try_end_41} :catchall_55

    .line 1101
    :try_start_41
    invoke-virtual {v0, v6}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    goto :goto_46

    :catchall_45
    move-exception p0

    .line 1102
    :goto_46
    if-eqz v5, :cond_54

    :try_start_48
    invoke-virtual {v5}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_54

    invoke-virtual {v5}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V
    :try_end_51
    .catchall {:try_start_48 .. :try_end_51} :catchall_52

    goto :goto_54

    .line 1103
    :catchall_52
    move-exception p0

    .line 1104
    goto :goto_81

    .line 1103
    :cond_54
    :goto_54
    goto :goto_81

    .line 1098
    :catchall_55
    move-exception p1

    .line 1099
    :try_start_56
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wireless discovery failed: "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_70
    .catchall {:try_start_56 .. :try_end_70} :catchall_84

    .line 1101
    :try_start_70
    invoke-virtual {v0, v6}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_74

    goto :goto_75

    :catchall_74
    move-exception p0

    .line 1102
    :goto_75
    if-eqz v5, :cond_54

    :try_start_77
    invoke-virtual {v5}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_54

    invoke-virtual {v5}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V
    :try_end_80
    .catchall {:try_start_77 .. :try_end_80} :catchall_52

    goto :goto_54

    .line 1105
    :goto_81
    aget p0, v1, v4

    return p0

    .line 1101
    :catchall_84
    move-exception p0

    :try_start_85
    invoke-virtual {v0, v6}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    goto :goto_8a

    :catchall_89
    move-exception p1

    .line 1102
    :goto_8a
    if-eqz v5, :cond_97

    :try_start_8c
    invoke-virtual {v5}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    move-result p1

    if-eqz p1, :cond_97

    invoke-virtual {v5}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V
    :try_end_95
    .catchall {:try_start_8c .. :try_end_95} :catchall_96

    goto :goto_97

    .line 1103
    :catchall_96
    move-exception p1

    :cond_97
    :goto_97
    nop

    .line 1104
    throw p0
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 2244
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static encodePoint(Lcom/rrs/dravion/wireless/DravionWireless$Pt;)[B
    .registers 3

    .line 747
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->y:Ljava/math/BigInteger;

    const/16 v1, 0x20

    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->bigToLe(Ljava/math/BigInteger;I)[B

    move-result-object v0

    .line 748
    iget-object p0, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->x:Ljava/math/BigInteger;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/math/BigInteger;->testBit(I)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x1f

    aget-byte v1, v0, p0

    or-int/lit8 v1, v1, -0x80

    int-to-byte v1, v1

    aput-byte v1, v0, p0

    .line 749
    :cond_1a
    return-object v0
.end method

.method public static forget(Landroid/content/Context;)V
    .registers 5

    .line 1917
    const/4 v0, 0x0

    sput v0, Lcom/rrs/dravion/wireless/DravionWireless;->pairedCache:I

    .line 1918
    sput-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->connectedFlag:Z

    .line 1919
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isMainThread()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1922
    const-string v1, "Wireless: forget queued in background (ANR guard)"

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1924
    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v1, p0, v2, v2, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->runInBackground(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;I)V

    .line 1925
    return-void

    .line 1927
    :cond_16
    sget-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 1928
    :try_start_19
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1929
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_19 .. :try_end_1d} :catchall_82

    .line 1930
    :try_start_1d
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->keyFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_24
    .catchall {:try_start_1d .. :try_end_24} :catchall_25

    goto :goto_26

    :catchall_25
    move-exception v1

    .line 1931
    :goto_26
    :try_start_26
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->pubFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_2d
    .catchall {:try_start_26 .. :try_end_2d} :catchall_2e

    goto :goto_2f

    :catchall_2e
    move-exception v1

    .line 1932
    :goto_2f
    :try_start_2f
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->certFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_36
    .catchall {:try_start_2f .. :try_end_36} :catchall_37

    goto :goto_38

    :catchall_37
    move-exception v1

    .line 1933
    :goto_38
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "dr_wireless_paired"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "dr_wireless_port"

    .line 1934
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "dr_wireless_last_err"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "dr_wireless_plain5555_optin"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1937
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/rrs/dravion/wireless/DravionWireless;->lastConnectFailMs:J

    .line 1938
    sput v0, Lcom/rrs/dravion/wireless/DravionWireless;->connectFailStreak:I

    .line 1939
    sput-wide v1, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainAdbTryMs:J

    sput-wide v1, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainOkMs:J

    sput-wide v1, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainFailMs:J

    .line 1940
    const-string v0, "setprop service.adb.tcp.port -1; setprop ctl.restart adbd"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->runViaShizuku(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 1943
    if-nez v0, :forget_clear_failed

    const-string v0, "Wireless: pairing forgotten on this app (plain-ADB 5555 cleared rc=0, opt-in off)"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :forget_clear_failed
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wireless: pairing forgotten on this app, but plain-ADB 5555 could NOT be cleared (rc="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "). It may still be open on the local network; keep Shizuku running and authorized and tap Forget again, or restart the phone. Opt-in is off."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1945
    return-void

    .line 1929
    :catchall_82
    move-exception p0

    :try_start_83
    monitor-exit v1
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_82

    throw p0
.end method

.method private static globalInt(Landroid/content/Context;Ljava/lang/String;)I
    .registers 3

    .line 1303
    const/4 v0, -0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_a

    return p0

    .line 1305
    :catchall_a
    move-exception p0

    .line 1306
    return v0
.end method

.method private static grantSecureSettingsLocked(Landroid/content/Context;)V
    .registers 6

    .line 1430
    :try_start_0
    sget-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->secureGrantDone:Z

    if-eqz v0, :cond_5

    return-void

    .line 1431
    :cond_5
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1432
    const/4 v0, 0x1

    sput-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->secureGrantDone:Z

    .line 1433
    const-string v0, "Wireless auto-enable: WRITE_SECURE_SETTINGS already granted, auto re-enable armed"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1436
    return-void

    .line 1438
    :cond_14
    const-string v0, "pm grant com.rrs.dravion android.permission.WRITE_SECURE_SETTINGS; [ \"$(settings get global adb_wifi_enabled)\" = \"1\" ] || settings put global adb_wifi_enabled 1; [ \"$(settings get global adb_enabled)\" = \"1\" ] || settings put global adb_enabled 1"

    .line 1446
    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->shellLocked(Landroid/content/Context;Ljava/lang/String;)Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;

    move-result-object v0

    .line 1447
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z

    move-result v1

    .line 1448
    sput-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->secureGrantDone:Z

    .line 1449
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Wireless auto-enable: pm grant WRITE_SECURE_SETTINGS rc="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " granted="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1452
    iget-object v3, v0, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stderr:Ljava/lang/String;

    if-eqz v3, :cond_65

    iget-object v3, v0, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stderr:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_65

    .line 1453
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " err="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stderr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_67

    :cond_65
    const-string v0, ""

    :goto_67
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1454
    if-eqz v1, :cond_70

    const-string v1, ", auto re-enable armed"

    goto :goto_72

    .line 1455
    :cond_70
    const-string v1, ", will retry on next connect"

    :goto_72
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1449
    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_7d
    .catchall {:try_start_0 .. :try_end_7d} :catchall_7e

    .line 1464
    goto :goto_a2

    .line 1456
    :catchall_7e
    move-exception v0

    .line 1460
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1461
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wireless auto-enable: grant failed ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1462
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), connection closed, will retry on next connect"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1461
    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1465
    :goto_a2
    return-void
.end method

.method private static hasSecureSettings(Landroid/content/Context;)Z
    .registers 3

    .line 1279
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_b

    if-nez p0, :cond_a

    const/4 v0, 0x1

    :cond_a
    return v0

    .line 1283
    :catchall_b
    move-exception p0

    .line 1284
    return v0
.end method

.method private static hex(Ljava/lang/String;)[B
    .registers 6

    .line 803
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    .line 804
    const/4 v2, 0x0

    :goto_9
    if-ge v2, v0, :cond_1f

    .line 805
    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 804
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 807
    :cond_1f
    return-object v1
.end method

.method private static hkdfSha256([B[BI)[B
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 813
    const-string v0, "HmacSHA256"

    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 814
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    const/16 v3, 0x20

    new-array v3, v3, [B

    invoke-direct {v2, v3, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 815
    invoke-virtual {v1, p0}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p0

    .line 816
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 817
    const/4 v3, 0x0

    new-array v3, v3, [B

    .line 818
    const/4 v4, 0x1

    .line 819
    :goto_1f
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    if-ge v5, p2, :cond_44

    .line 820
    new-instance v5, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v5, p0, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1, v5}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 821
    invoke-virtual {v1, v3}, Ljavax/crypto/Mac;->update([B)V

    .line 822
    invoke-virtual {v1, p1}, Ljavax/crypto/Mac;->update([B)V

    .line 823
    add-int/lit8 v3, v4, 0x1

    int-to-byte v4, v4

    invoke-virtual {v1, v4}, Ljavax/crypto/Mac;->update(B)V

    .line 824
    invoke-virtual {v1}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object v4

    .line 825
    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    move-object v6, v4

    move v4, v3

    move-object v3, v6

    goto :goto_1f

    .line 827
    :cond_44
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    invoke-static {p0, p2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0
.end method

.method private static input(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;
    .registers 6

    .line 2310
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2311
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2312
    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    .line 2313
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2314
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2315
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->textColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2316
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->mutedColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 2317
    const/16 p1, 0x34

    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 2318
    const/16 p1, 0x10

    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 2319
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, p1, v2, p1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2320
    nop

    .line 2322
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 2323
    const p1, -0xd1c7da

    goto :goto_4d

    :cond_4a
    const p1, -0x30206

    .line 2321
    :goto_4d
    const-string v1, "drCardInner"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2, p1}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result p1

    .line 2324
    const-string v1, "drOutline"

    const v3, -0x3b334a

    invoke-static {p0, v1, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v1

    .line 2320
    invoke-static {p0, p1, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->rounded(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2325
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2328
    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2329
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2330
    return-object v0
.end method

.method private static isIdle()Z
    .registers 4

    .line 1187
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastActivityMs:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x9c40

    cmp-long v0, v0, v2

    if-lez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private static isMainThread()Z
    .registers 2

    .line 220
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public static isPaired(Landroid/content/Context;)Z
    .registers 5

    .line 205
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 206
    :cond_4
    sget v1, Lcom/rrs/dravion/wireless/DravionWireless;->pairedCache:I

    .line 207
    const/4 v2, 0x1

    if-ltz v1, :cond_d

    if-ne v1, v2, :cond_c

    move v0, v2

    :cond_c
    return v0

    .line 210
    :cond_d
    :try_start_d
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "dr_wireless_paired"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 211
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->keyFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->certFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_2b
    .catchall {:try_start_d .. :try_end_2b} :catchall_31

    if-eqz p0, :cond_2f

    move v0, v2

    goto :goto_30

    :cond_2f
    nop

    .line 214
    :goto_30
    goto :goto_33

    .line 212
    :catchall_31
    move-exception p0

    .line 213
    nop

    .line 215
    :goto_33
    sput v0, Lcom/rrs/dravion/wireless/DravionWireless;->pairedCache:I

    .line 216
    return v0
.end method

.method private static keepAlivePingLocked206(Landroid/content/Context;)Z
    .registers 5

    # Fix206: echo token is proof; unknown rc (-1, exit frame not
    # parsed on plain 5555) must not declare a live socket dead.
    # One retry on inconclusive (no token) reply. Exceptions
    # propagate: only a real loss reaches the loss log.
    const/4 v0, 0x0

    :ping_loop206
    const-string v1, "echo mirahz-keepalive"

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->shellLocked(Landroid/content/Context;Ljava/lang/String;)Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;

    move-result-object v1

    iget-object v2, v1, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stdout:Ljava/lang/String;

    const-string v3, "mirahz-keepalive"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :ping_retry206

    const/4 v0, 0x1

    return v0

    :ping_retry206
    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x2

    if-lt v0, v2, :ping_loop206

    const/4 v0, 0x0

    return v0
.end method

.method private static keepAliveTick(Landroid/content/Context;)V
    .registers 6

    .line 1191
    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1193
    :try_start_3
    sget-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    if-eqz v1, :cond_44

    invoke-virtual {v1}, Ljava/net/Socket;->isClosed()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_44

    .line 1197
    :cond_e
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isIdle()Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 1198
    # Fix206: token in stdout is proof of life; rc=-1 only means
    # the shell_v2 exit frame was not parsed, not a dead socket.
    # Helper retries once on an inconclusive reply, so a false
    # "connection lost" is never logged for a live connection.
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->keepAlivePingLocked206(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_29

    goto :goto_4c

    .line 1202
    :cond_29
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "keepalive ping failed after retry rc="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v1, -0x1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1194
    :cond_44
    :goto_44
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->connectLocked(Landroid/content/Context;)V

    .line 1195
    const-string v1, "Wireless keepalive: reconnected (plain-first if opted in, no Wi-Fi needed)"

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4c
    .catchall {:try_start_3 .. :try_end_4c} :catchall_4d

    .line 1221
    :cond_4c
    :goto_4c
    goto :goto_9e

    .line 1206
    :catchall_4d
    move-exception v1

    .line 1207
    :try_start_4e
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1208
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Wireless keepalive: connection lost ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1209
    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    # Fix205 quiet: a backing-off loss logs once per window,
    # not on every 45s keepalive tick.
    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->shouldLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :keepalive_lost_quiet205

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "), reconnecting (plain 5555 first if opted in)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1208
    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    :keepalive_lost_quiet205
    :try_end_71
    .catchall {:try_start_4e .. :try_end_71} :catchall_a0

    .line 1212
    :try_start_71
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->connectLocked(Landroid/content/Context;)V

    .line 1213
    const-string v1, "Wireless keepalive: reconnected after loss"

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_79
    .catchall {:try_start_71 .. :try_end_79} :catchall_7a

    .line 1220
    goto :goto_9e

    .line 1215
    :catchall_7a
    move-exception v1

    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->shouldLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :keepalive_fail_quiet

    .line 1216
    :try_start_7b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Wireless keepalive: reconnect failed ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1218
    nop

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1216
    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    :keepalive_fail_quiet
    .line 1219
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->notifyAdbdOffGuide(Landroid/content/Context;)V

    .line 1222
    :goto_9e
    monitor-exit v0

    .line 1223
    return-void

    .line 1222
    :catchall_a0
    move-exception p0

    monitor-exit v0
    :try_end_a2
    .catchall {:try_start_7b .. :try_end_a2} :catchall_a0

    throw p0
.end method

.method private static keyFile(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 340
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "wireless_adb_key.pkcs8"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static label(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;
    .registers 5

    .line 2276
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2277
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2278
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2279
    if-eqz p3, :cond_12

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->textColor(Landroid/content/Context;)I

    move-result p0

    goto :goto_16

    :cond_12
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->mutedColor(Landroid/content/Context;)I

    move-result p0

    :goto_16
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2280
    const/4 p0, 0x0

    const p1, 0x3f933333    # 1.15f

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2281
    if-eqz p3, :cond_2a

    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2282
    :cond_2a
    return-object v0
.end method

.method private static le32([BI)I
    .registers 4

    .line 1138
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static leToBig([B)Ljava/math/BigInteger;
    .registers 5

    .line 780
    array-length v0, p0

    new-array v0, v0, [B

    .line 781
    const/4 v1, 0x0

    :goto_4
    array-length v2, p0

    const/4 v3, 0x1

    if-ge v1, v2, :cond_12

    array-length v2, p0

    sub-int/2addr v2, v3

    sub-int/2addr v2, v1

    aget-byte v2, p0, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 782
    :cond_12
    new-instance p0, Ljava/math/BigInteger;

    invoke-direct {p0, v3, v0}, Ljava/math/BigInteger;-><init>(I[B)V

    return-object p0
.end method

.method private static loadOrCreateKey(Landroid/content/Context;)Ljava/security/KeyPair;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 375
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->keyFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 376
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->pubFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 377
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->certFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 378
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    const-string v4, "RSA"

    if-eqz v3, :cond_44

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_44

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_44

    .line 379
    invoke-static {v4}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p0

    .line 380
    new-instance v2, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->readAll(Ljava/io/File;)[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    invoke-virtual {p0, v2}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object v0

    .line 381
    new-instance v2, Ljava/security/spec/X509EncodedKeySpec;

    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->readAll(Ljava/io/File;)[B

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    invoke-virtual {p0, v2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p0

    .line 382
    new-instance v1, Ljava/security/KeyPair;

    invoke-direct {v1, p0, v0}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v1

    .line 384
    :cond_44
    invoke-static {v4}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v3

    .line 385
    new-instance v4, Ljava/security/SecureRandom;

    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    const/16 v5, 0x800

    invoke-virtual {v3, v5, v4}, Ljava/security/KeyPairGenerator;->initialize(ILjava/security/SecureRandom;)V

    .line 386
    invoke-virtual {v3}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    move-result-object v3

    .line 387
    invoke-static {v3}, Lcom/rrs/dravion/wireless/DravionWireless;->selfSignedCert(Ljava/security/KeyPair;)[B

    move-result-object v4

    .line 388
    invoke-virtual {v3}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v5

    invoke-interface {v5}, Ljava/security/PrivateKey;->getEncoded()[B

    move-result-object v5

    invoke-static {v0, v5}, Lcom/rrs/dravion/wireless/DravionWireless;->writeAll(Ljava/io/File;[B)V

    .line 389
    invoke-virtual {v3}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v0

    invoke-interface {v0}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v0

    invoke-static {v1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->writeAll(Ljava/io/File;[B)V

    .line 390
    invoke-static {v2, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->writeAll(Ljava/io/File;[B)V

    .line 391
    const-string v0, "Wireless: new pairing key created"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 392
    return-object v3
.end method

.method private static log(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 318
    const-string v0, "DravionWireless"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 321
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-static {v2, p0, v0, p1, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->runInBackground(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;I)V

    .line 322
    return-void

    .line 325
    :cond_12
    if-eqz p0, :cond_19

    :try_start_14
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    goto :goto_19

    .line 326
    :catchall_18
    move-exception p0

    :cond_19
    :goto_19
    nop

    .line 327
    return-void
.end method

.method private static mutedColor(Landroid/content/Context;)I
    .registers 4

    .line 2260
    nop

    .line 2261
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    const v0, -0x433853

    goto :goto_e

    :cond_b
    const v0, -0xa099aa

    .line 2260
    :goto_e
    const-string v1, "drMuted"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2, v0}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0
.end method

.method private static notifManager(Landroid/content/Context;)Landroid/app/NotificationManager;
    .registers 5

    .line 2073
    nop

    .line 2074
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 2075
    if-eqz p0, :cond_18

    .line 2076
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "Wireless pairing"

    const/4 v2, 0x4

    const-string v3, "mirahz_wireless"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 2078
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 2080
    :cond_18
    return-object p0
.end method

.method private static notifyAdbdOffGuide(Landroid/content/Context;)V
    .registers 7

    .line 1226
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1227
    sget-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastGuideNotifyMs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x36ee80

    cmp-long v2, v2, v4

    if-gez v2, :cond_10

    return-void

    .line 1228
    :cond_10
    sput-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastGuideNotifyMs:J

    .line 1230
    :try_start_12
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->notifManager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    .line 1231
    if-nez v0, :cond_19

    return-void

    .line 1232
    :cond_19
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1234
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1235
    const/16 v2, 0xc6

    const/high16 v3, 0xc000000

    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 1238
    const-string v2, "Wireless debugging is off and MiraHz auto re-enable did not start it. Android may need Wi-Fi on for the first start. Tap to open Developer options and turn Wireless debugging on; MiraHz reconnects by itself, no pairing needed."

    .line 1243
    new-instance v3, Landroid/app/Notification$Builder;

    const-string v4, "mirahz_wireless"

    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1244
    const v4, 0x1080080

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    const-string v4, "MiraHz wireless"

    .line 1245
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1246
    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    new-instance v4, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v4}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 1247
    invoke-virtual {v4, v2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 1248
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 1249
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 1250
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    .line 1251
    const/16 v2, 0x4a9e

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 1252
    const-string v0, "Wireless keepalive: adbd off, guide notification shown"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_6b
    .catchall {:try_start_12 .. :try_end_6b} :catchall_6c

    .line 1255
    goto :goto_74

    .line 1253
    :catchall_6c
    move-exception p0

    .line 1254
    const-string v0, "DravionWireless"

    const-string v1, "guide notification failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1256
    :goto_74
    return-void
.end method

.method public static onAccessibilityEvent(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V
    .registers 6

    .line 1973
    if-eqz p0, :cond_d7

    if-nez p1, :cond_6

    goto/16 :goto_d7

    .line 1974
    :cond_6
    :try_start_6
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->pairingPending()Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 1975
    :cond_d
    sget-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->autoPairRunning:Z

    if-eqz v0, :cond_12

    return-void

    .line 1976
    :cond_12
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    .line 1977
    if-nez p1, :cond_19

    return-void

    .line 1978
    :cond_19
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1979
    const-string v0, "com.android.settings"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    return-void

    .line 1980
    :cond_26
    instance-of p1, p0, Landroid/accessibilityservice/AccessibilityService;

    if-nez p1, :cond_2b

    .line 1981
    return-void

    .line 1983
    :cond_2b
    move-object p1, p0

    check-cast p1, Landroid/accessibilityservice/AccessibilityService;

    .line 1985
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 1986
    if-nez p1, :cond_35

    return-void

    .line 1987
    :cond_35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1988
    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->collectText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/StringBuilder;I)V
    :try_end_3e
    .catchall {:try_start_6 .. :try_end_3e} :catchall_ce

    .line 1989
    :try_start_3e
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_43

    :catchall_42
    move-exception p1

    .line 1990
    :goto_43
    :try_start_43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1991
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1992
    const-string v2, "pair"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_56

    return-void

    .line 1993
    :cond_56
    nop

    .line 1994
    const-string v0, "(\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}):(\\d{4,5})"

    .line 1995
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 1996
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1997
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2
    :try_end_65
    .catchall {:try_start_43 .. :try_end_65} :catchall_ce

    if-eqz v2, :cond_73

    .line 1998
    const/4 v2, 0x2

    :try_start_68
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_71

    .line 1999
    :goto_70
    goto :goto_73

    :catchall_71
    move-exception v0

    goto :goto_70

    .line 2001
    :cond_73
    :goto_73
    :try_start_73
    const-string v0, "(?<!\\d)(\\d{6})(?!\\d)"

    .line 2002
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 2003
    nop

    .line 2004
    :goto_7e
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_98

    .line 2005
    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 2006
    if-lez v1, :cond_96

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_96

    goto :goto_7e

    .line 2007
    :cond_96
    nop

    .line 2008
    goto :goto_99

    .line 2004
    :cond_98
    const/4 v0, 0x0

    .line 2010
    :goto_99
    if-nez v0, :cond_9c

    return-void

    .line 2011
    :cond_9c
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 2012
    sget-object v3, Lcom/rrs/dravion/wireless/DravionWireless;->lastAutoCodeHash:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ad

    return-void

    .line 2013
    :cond_ad
    sput-object p1, Lcom/rrs/dravion/wireless/DravionWireless;->lastAutoCodeHash:Ljava/lang/String;

    .line 2014
    sput-boolean v2, Lcom/rrs/dravion/wireless/DravionWireless;->autoPairRunning:Z

    .line 2015
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->pairingPendingUntil:J

    .line 2016
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 2017
    nop

    .line 2018
    nop

    .line 2019
    const-string p1, "Wireless pairing: code captured from Settings pairing screen (code not logged), pairing now"

    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 2021
    new-instance p1, Ljava/lang/Thread;

    new-instance v2, Lcom/rrs/dravion/wireless/DravionWireless$3;

    invoke-direct {v2, p0, v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless$3;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-direct {p1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2040
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_cd
    .catchall {:try_start_73 .. :try_end_cd} :catchall_ce

    .line 2043
    goto :goto_d6

    .line 2041
    :catchall_ce
    move-exception p0

    .line 2042
    const-string p1, "DravionWireless"

    const-string v0, "auto capture failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2044
    :goto_d6
    return-void

    .line 1973
    :cond_d7
    :goto_d7
    return-void
.end method

.method private static openConnection(Landroid/content/Context;I)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1694
    sget-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->quietConnectLog:Z

    if-nez v1, :quiet_connect_log205

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Wireless connect: 127.0.0.1:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    :quiet_connect_log205
    .line 1695
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 1696
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 1697
    :try_start_1f
    invoke-virtual {v0, v1}, Ljava/net/Socket;->setKeepAlive(Z)V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    goto :goto_24

    :catchall_23
    move-exception v2

    .line 1698
    :goto_24
    new-instance v2, Ljava/net/InetSocketAddress;

    const-string v3, "127.0.0.1"

    invoke-direct {v2, v3, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0x9c4

    invoke-virtual {v0, v2, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 1699
    const/16 v2, 0x2710

    invoke-virtual {v0, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 1700
    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 1701
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    .line 1702
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1703
    const-string v6, "host::features=shell_v2,cmd\u0000"

    invoke-virtual {v6, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 1704
    const v6, 0x1000001

    const/high16 v7, 0x40000

    const v8, 0x4e584e43    # 9.072519E8f

    invoke-static {v4, v8, v6, v7, v5}, Lcom/rrs/dravion/wireless/DravionWireless;->writeMsg(Ljava/io/OutputStream;III[B)V

    .line 1705
    invoke-static {v2}, Lcom/rrs/dravion/wireless/DravionWireless;->readMsg(Ljava/io/InputStream;)Lcom/rrs/dravion/wireless/DravionWireless$Msg;

    move-result-object v5

    .line 1706
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->loadOrCreateKey(Landroid/content/Context;)Ljava/security/KeyPair;

    move-result-object v6

    .line 1707
    iget v7, v5, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    const v9, 0x534c5453

    const/4 v10, 0x0

    if-ne v7, v9, :cond_a8

    .line 1708
    iget v2, v5, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->arg0:I

    const/4 v5, 0x0

    invoke-static {v4, v9, v2, v10, v5}, Lcom/rrs/dravion/wireless/DravionWireless;->writeMsg(Ljava/io/OutputStream;III[B)V

    .line 1709
    invoke-static {p0, v0, v3, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->wrapTls(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;I)Ljavax/net/ssl/SSLSocket;

    move-result-object v0

    .line 1710
    sput-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    .line 1711
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    sput-object v2, Lcom/rrs/dravion/wireless/DravionWireless;->in:Ljava/io/InputStream;

    .line 1712
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->out:Ljava/io/OutputStream;

    .line 1713
    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->in:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->readMsg(Ljava/io/InputStream;)Lcom/rrs/dravion/wireless/DravionWireless$Msg;

    move-result-object v0

    .line 1714
    iget v2, v0, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    if-ne v2, v8, :cond_83

    .line 1719
    goto :goto_ee

    .line 1715
    :cond_83
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "expected CNXN after TLS, got "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    .line 1716
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (pairing may be revoked)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1719
    :cond_a8
    iget v3, v5, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    const v7, 0x48545541

    if-ne v3, v7, :cond_e4

    iget v3, v5, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->arg0:I

    if-ne v3, v1, :cond_e4

    .line 1721
    iget-object v3, v5, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->data:[B

    invoke-static {v6, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->signToken(Ljava/security/KeyPair;[B)[B

    move-result-object v3

    const/4 v5, 0x2

    invoke-static {v4, v7, v5, v10, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->writeMsg(Ljava/io/OutputStream;III[B)V

    .line 1722
    invoke-static {v2}, Lcom/rrs/dravion/wireless/DravionWireless;->readMsg(Ljava/io/InputStream;)Lcom/rrs/dravion/wireless/DravionWireless$Msg;

    move-result-object v3

    .line 1723
    iget v5, v3, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    if-ne v5, v7, :cond_d1

    .line 1724
    const/4 v3, 0x3

    invoke-static {v6}, Lcom/rrs/dravion/wireless/DravionWireless;->adbPublicKeyBytes(Ljava/security/KeyPair;)[B

    move-result-object v5

    invoke-static {v4, v7, v3, v10, v5}, Lcom/rrs/dravion/wireless/DravionWireless;->writeMsg(Ljava/io/OutputStream;III[B)V

    .line 1725
    invoke-static {v2}, Lcom/rrs/dravion/wireless/DravionWireless;->readMsg(Ljava/io/InputStream;)Lcom/rrs/dravion/wireless/DravionWireless$Msg;

    move-result-object v3

    .line 1727
    :cond_d1
    iget v3, v3, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    if-ne v3, v8, :cond_dc

    .line 1730
    sput-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    .line 1731
    sput-object v2, Lcom/rrs/dravion/wireless/DravionWireless;->in:Ljava/io/InputStream;

    .line 1732
    sput-object v4, Lcom/rrs/dravion/wireless/DravionWireless;->out:Ljava/io/OutputStream;

    .line 1733
    goto :goto_ee

    .line 1728
    :cond_dc
    new-instance p0, Ljava/io/IOException;

    const-string p1, "ADB auth refused"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1733
    :cond_e4
    iget v3, v5, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    if-ne v3, v8, :cond_14b

    .line 1734
    sput-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    .line 1735
    sput-object v2, Lcom/rrs/dravion/wireless/DravionWireless;->in:Ljava/io/InputStream;

    .line 1736
    sput-object v4, Lcom/rrs/dravion/wireless/DravionWireless;->out:Ljava/io/OutputStream;

    .line 1741
    :goto_ee
    sput p1, Lcom/rrs/dravion/wireless/DravionWireless;->connectedPort:I

    .line 1742
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastActivityMs:J

    .line 1743
    :try_start_f6
    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    invoke-virtual {v0, v10}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_fb
    .catchall {:try_start_f6 .. :try_end_fb} :catchall_fc

    goto :goto_fd

    :catchall_fc
    move-exception v0

    .line 1744
    :goto_fd
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "dr_wireless_last_ok"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1745
    const-string v2, "dr_wireless_last_err"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/16 v2, 0x15b3

    if-eq p1, v2, :skip_plain_port_save

    const-string v2, "dr_wireless_port"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :skip_plain_port_save
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1746
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wireless connect: connected (persistent, port "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1747
    sput-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->connectedFlag:Z

    .line 1748
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastConnectFailMs:J

    .line 1749
    sput v10, Lcom/rrs/dravion/wireless/DravionWireless;->connectFailStreak:I

    .line 1750
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->grantSecureSettingsLocked(Landroid/content/Context;)V

    .line 1751
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->startKeepAlive(Landroid/content/Context;)V

    .line 1752
    return-void

    .line 1738
    :cond_14b
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "unexpected ADB reply "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v5, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    .line 1739
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static openDeveloperSettings(Landroid/content/Context;)V
    .registers 4

    .line 2181
    const/high16 v0, 0x10000000

    :try_start_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2182
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2183
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_10

    .line 2191
    goto :goto_26

    .line 2184
    :catchall_10
    move-exception v1

    .line 2186
    :try_start_11
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2187
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2188
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1e
    .catchall {:try_start_11 .. :try_end_1e} :catchall_1f

    goto :goto_20

    .line 2189
    :catchall_1f
    move-exception v0

    :goto_20
    nop

    .line 2190
    const-string v0, "Open Settings, Developer options, Wireless debugging"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2192
    :goto_26
    return-void
.end method

.method public static pair(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .registers 19

    .line 921
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    const-string v3, "127.0.0.1"

    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isMainThread()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-eqz v4, :cond_1b

    .line 922
    const-string v3, "Wireless pairing: main-thread call queued in background (ANR guard)"

    invoke-static {v1, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 924
    invoke-static {v6, v1, v5, v0, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->runInBackground(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;I)V

    .line 925
    const-string v0, "Pairing in background, please wait"

    return-object v0

    .line 928
    :cond_1b
    if-eqz v0, :cond_244

    :try_start_1d
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v7, 0x6

    if-eq v4, v7, :cond_2a

    goto/16 :goto_244

    .line 931
    :cond_2a
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 932
    nop

    .line 933
    if-gtz v2, :cond_43

    .line 934
    const-string v2, "Wireless pairing: searching for pairing service"

    invoke-static {v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 935
    const-string v2, "_adb-tls-pairing._tcp"

    const/16 v4, 0x2ee0

    invoke-static {v1, v2, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->discoverPort(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 936
    if-gtz v2, :cond_43

    .line 937
    const-string v0, "Pairing service not found. Keep the pairing code screen open, then try again"

    return-object v0

    .line 941
    :cond_43
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Wireless pairing: connecting to 127.0.0.1:"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 942
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/wireless/DravionWireless;->loadOrCreateKey(Landroid/content/Context;)Ljava/security/KeyPair;

    move-result-object v4

    .line 943
    new-instance v8, Ljava/net/Socket;

    invoke-direct {v8}, Ljava/net/Socket;-><init>()V

    .line 944
    new-instance v9, Ljava/net/InetSocketAddress;

    invoke-direct {v9, v3, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v10, 0x2710

    invoke-virtual {v8, v9, v10}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 945
    invoke-static {v1, v8, v3, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->wrapTls(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;I)Ljavax/net/ssl/SSLSocket;

    move-result-object v2
    :try_end_70
    .catchall {:try_start_1d .. :try_end_70} :catchall_247

    .line 947
    :try_start_70
    invoke-static {v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->tlsExporter(Landroid/content/Context;Ljavax/net/ssl/SSLSocket;)[B

    move-result-object v3

    .line 948
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 949
    filled-new-array {v0, v3}, [[B

    move-result-object v0

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v0

    .line 951
    const-string v3, "SHA-512"

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    .line 952
    invoke-virtual {v3, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 956
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->leToBig([B)Ljava/math/BigInteger;

    move-result-object v8

    sget-object v9, Lcom/rrs/dravion/wireless/DravionWireless;->L:Ljava/math/BigInteger;

    invoke-virtual {v8, v9}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v8

    .line 959
    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Ljava/math/BigInteger;->testBit(I)Z

    move-result v11

    if-eqz v11, :cond_a1

    invoke-virtual {v8, v9}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v8

    .line 960
    :cond_a1
    const/4 v11, 0x1

    invoke-virtual {v8, v11}, Ljava/math/BigInteger;->testBit(I)Z

    move-result v12

    if-eqz v12, :cond_b0

    invoke-virtual {v9, v11}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v8

    .line 961
    :cond_b0
    invoke-virtual {v8, v6}, Ljava/math/BigInteger;->testBit(I)Z

    move-result v12

    if-eqz v12, :cond_be

    invoke-virtual {v9, v6}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v8

    .line 963
    :cond_be
    new-instance v12, Ljava/security/SecureRandom;

    invoke-direct {v12}, Ljava/security/SecureRandom;-><init>()V

    .line 964
    const/16 v13, 0x40

    new-array v14, v13, [B

    .line 965
    invoke-virtual {v12, v14}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 966
    invoke-static {v14}, Lcom/rrs/dravion/wireless/DravionWireless;->leToBig([B)Ljava/math/BigInteger;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v9

    const/4 v12, 0x3

    invoke-virtual {v9, v12}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v9

    .line 968
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->basePoint()Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v14

    invoke-static {v9, v14}, Lcom/rrs/dravion/wireless/DravionWireless;->scalarMult(Ljava/math/BigInteger;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v14

    const-string v15, "5ada7e4bf6ddd9adb6626d32131c6b5c51a1e347a3478f53cfcf441b88eed12e"

    .line 969
    invoke-static {v15}, Lcom/rrs/dravion/wireless/DravionWireless;->hex(Ljava/lang/String;)[B

    move-result-object v15

    invoke-static {v15}, Lcom/rrs/dravion/wireless/DravionWireless;->decodePoint([B)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v15

    invoke-static {v8, v15}, Lcom/rrs/dravion/wireless/DravionWireless;->scalarMult(Ljava/math/BigInteger;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v15

    .line 968
    invoke-static {v14, v15}, Lcom/rrs/dravion/wireless/DravionWireless;->pointAdd(Lcom/rrs/dravion/wireless/DravionWireless$Pt;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v14

    .line 970
    invoke-static {v14}, Lcom/rrs/dravion/wireless/DravionWireless;->encodePoint(Lcom/rrs/dravion/wireless/DravionWireless$Pt;)[B

    move-result-object v14

    .line 972
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v15

    .line 973
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 974
    invoke-static {v15, v10, v14}, Lcom/rrs/dravion/wireless/DravionWireless;->writePairPacket(Ljava/io/OutputStream;I[B)V

    .line 975
    invoke-static {v5, v10}, Lcom/rrs/dravion/wireless/DravionWireless;->readPairPacket(Ljava/io/InputStream;I)[B

    move-result-object v13

    .line 976
    array-length v12, v13

    const/16 v6, 0x20

    if-eq v12, v6, :cond_111

    .line 977
    const-string v1, "Pairing failed: bad reply from phone"
    :try_end_10b
    .catchall {:try_start_70 .. :try_end_10b} :catchall_23c

    .line 1028
    :try_start_10b
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_10e
    .catchall {:try_start_10b .. :try_end_10e} :catchall_10f

    goto :goto_110

    :catchall_10f
    move-exception v0

    .line 977
    :goto_110
    return-object v1

    .line 979
    :cond_111
    :try_start_111
    invoke-static {v13}, Lcom/rrs/dravion/wireless/DravionWireless;->decodePoint([B)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v6

    const-string v12, "10e3df0ae37d8e7a99b5fe74b44672103dbddcbd06af680d71329a11693bc778"

    .line 980
    invoke-static {v12}, Lcom/rrs/dravion/wireless/DravionWireless;->hex(Ljava/lang/String;)[B

    move-result-object v12

    invoke-static {v12}, Lcom/rrs/dravion/wireless/DravionWireless;->decodePoint([B)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v12

    invoke-static {v8, v12}, Lcom/rrs/dravion/wireless/DravionWireless;->scalarMult(Ljava/math/BigInteger;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v8

    invoke-static {v8}, Lcom/rrs/dravion/wireless/DravionWireless;->pointNeg(Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v8

    .line 979
    invoke-static {v6, v8}, Lcom/rrs/dravion/wireless/DravionWireless;->pointAdd(Lcom/rrs/dravion/wireless/DravionWireless$Pt;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v6

    .line 981
    invoke-static {v9, v6}, Lcom/rrs/dravion/wireless/DravionWireless;->scalarMult(Ljava/math/BigInteger;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v6

    .line 982
    invoke-static {v6}, Lcom/rrs/dravion/wireless/DravionWireless;->encodePoint(Lcom/rrs/dravion/wireless/DravionWireless$Pt;)[B

    move-result-object v6

    .line 984
    new-instance v8, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v8}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 985
    new-array v9, v7, [[B

    const-string v12, "adb pair client\u0000"

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 986
    invoke-virtual {v12, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    aput-object v7, v9, v10

    const-string v7, "adb pair server\u0000"

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 987
    invoke-virtual {v7, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    aput-object v7, v9, v11

    const/4 v7, 0x2

    aput-object v14, v9, v7

    const/4 v7, 0x3

    aput-object v13, v9, v7

    const/4 v7, 0x4

    aput-object v6, v9, v7

    const/4 v6, 0x5

    aput-object v0, v9, v6

    .line 989
    move v0, v10

    :goto_15b
    const/4 v6, 0x6

    if-ge v0, v6, :cond_17d

    aget-object v12, v9, v0

    .line 990
    array-length v13, v12

    .line 991
    move v14, v10

    :goto_162
    const/16 v6, 0x8

    if-ge v14, v6, :cond_177

    .line 992
    if-ge v14, v7, :cond_16f

    mul-int/lit8 v6, v14, 0x8

    shr-int v6, v13, v6

    and-int/lit16 v6, v6, 0xff

    goto :goto_170

    :cond_16f
    move v6, v10

    :goto_170
    invoke-virtual {v8, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 991
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x6

    goto :goto_162

    .line 994
    :cond_177
    invoke-virtual {v8, v12}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 989
    add-int/lit8 v0, v0, 0x1

    goto :goto_15b

    .line 996
    :cond_17d
    invoke-virtual {v8}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 997
    const-string v3, "adb pairing_auth aes-128-gcm key"

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 999
    invoke-virtual {v3, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    .line 997
    const/16 v6, 0x10

    invoke-static {v0, v3, v6}, Lcom/rrs/dravion/wireless/DravionWireless;->hkdfSha256([B[BI)[B

    move-result-object v0

    .line 1001
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 1002
    aput-byte v10, v3, v10

    .line 1003
    invoke-static {v4}, Lcom/rrs/dravion/wireless/DravionWireless;->adbPublicKeyBytes(Ljava/security/KeyPair;)[B

    move-result-object v4

    .line 1004
    array-length v6, v4

    .line 1005
    const/16 v7, 0x1fff

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 1004
    invoke-static {v4, v10, v3, v11, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1006
    const-wide/16 v6, 0x0

    invoke-static {v11, v0, v6, v7, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->aesGcm(Z[BJ[B)[B

    move-result-object v3

    .line 1007
    invoke-static {v15, v11, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->writePairPacket(Ljava/io/OutputStream;I[B)V

    .line 1008
    invoke-static {v5, v11}, Lcom/rrs/dravion/wireless/DravionWireless;->readPairPacket(Ljava/io/InputStream;I)[B

    move-result-object v3
    :try_end_1b4
    .catchall {:try_start_111 .. :try_end_1b4} :catchall_23c

    .line 1011
    :try_start_1b4
    invoke-static {v10, v0, v6, v7, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->aesGcm(Z[BJ[B)[B

    move-result-object v0
    :try_end_1b8
    .catch Ljava/lang/Exception; {:try_start_1b4 .. :try_end_1b8} :catch_216
    .catchall {:try_start_1b4 .. :try_end_1b8} :catchall_23c

    .line 1015
    nop

    .line 1016
    :try_start_1b9
    array-length v3, v0

    const/4 v4, 0x2

    if-lt v3, v4, :cond_20e

    aget-byte v3, v0, v10

    if-eq v3, v11, :cond_1c2

    goto :goto_20e

    .line 1019
    :cond_1c2
    new-instance v3, Ljava/lang/String;

    array-length v4, v0

    sub-int/2addr v4, v11

    .line 1020
    const/16 v5, 0x40

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v3, v0, v11, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 1021
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1022
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "dr_wireless_paired"

    invoke-interface {v3, v4, v11}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "dr_wireless_last_err"

    const-string v5, ""

    .line 1023
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1024
    sput v11, Lcom/rrs/dravion/wireless/DravionWireless;->pairedCache:I

    .line 1025
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Wireless pairing: success, device "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_206
    .catchall {:try_start_1b9 .. :try_end_206} :catchall_23c

    .line 1026
    nop

    .line 1028
    :try_start_207
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_20a
    .catchall {:try_start_207 .. :try_end_20a} :catchall_20b

    goto :goto_20c

    :catchall_20b
    move-exception v0

    .line 1026
    :goto_20c
    const/4 v1, 0x0

    return-object v1

    .line 1017
    :cond_20e
    :goto_20e
    :try_start_20e
    const-string v1, "Pairing failed: unexpected reply from phone"
    :try_end_210
    .catchall {:try_start_20e .. :try_end_210} :catchall_23c

    .line 1028
    :try_start_210
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_213
    .catchall {:try_start_210 .. :try_end_213} :catchall_214

    goto :goto_215

    :catchall_214
    move-exception v0

    .line 1017
    :goto_215
    return-object v1

    .line 1012
    :catch_216
    move-exception v0

    move-object v3, v0

    .line 1013
    :try_start_218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Wireless pairing: code rejected ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1014
    const-string v1, "Wrong pairing code. Check the 6 digits and try again"
    :try_end_236
    .catchall {:try_start_218 .. :try_end_236} :catchall_23c

    .line 1028
    :try_start_236
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_239
    .catchall {:try_start_236 .. :try_end_239} :catchall_23a

    goto :goto_23b

    :catchall_23a
    move-exception v0

    .line 1014
    :goto_23b
    return-object v1

    .line 1028
    :catchall_23c
    move-exception v0

    move-object v3, v0

    :try_start_23e
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_241
    .catchall {:try_start_23e .. :try_end_241} :catchall_242

    goto :goto_243

    :catchall_242
    move-exception v0

    .line 1029
    :goto_243
    :try_start_243
    throw v3

    .line 929
    :cond_244
    :goto_244
    const-string v0, "Enter the 6-digit pairing code"
    :try_end_246
    .catchall {:try_start_243 .. :try_end_246} :catchall_247

    return-object v0

    .line 1030
    :catchall_247
    move-exception v0

    .line 1031
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pairing failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1032
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Wireless pairing: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1033
    return-object v0
.end method

.method private static pairingPending()Z
    .registers 4

    .line 2047
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->pairingPendingUntil:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private static pointAdd(Lcom/rrs/dravion/wireless/DravionWireless$Pt;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;
    .registers 8

    .line 753
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->x:Ljava/math/BigInteger;

    iget-object v1, p1, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->x:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    sget-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->P:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    .line 754
    iget-object v2, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->y:Ljava/math/BigInteger;

    iget-object v3, p1, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->y:Ljava/math/BigInteger;

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    .line 755
    sget-object v3, Lcom/rrs/dravion/wireless/DravionWireless;->D:Ljava/math/BigInteger;

    invoke-virtual {v3, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    .line 756
    iget-object v4, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->x:Ljava/math/BigInteger;

    iget-object v5, p1, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->y:Ljava/math/BigInteger;

    invoke-virtual {v4, v5}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    iget-object p1, p1, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->x:Ljava/math/BigInteger;

    iget-object p0, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->y:Ljava/math/BigInteger;

    invoke-virtual {p1, p0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    sget-object p1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    .line 757
    invoke-virtual {p1, v3}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    .line 758
    invoke-virtual {v2, v0}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    sget-object v0, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    .line 759
    invoke-virtual {v0, v3}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    .line 760
    new-instance v0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    invoke-direct {v0, p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless$Pt;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    return-object v0
.end method

.method private static pointNeg(Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;
    .registers 4

    .line 764
    new-instance v0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    sget-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->P:Ljava/math/BigInteger;

    iget-object v2, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->x:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    iget-object p0, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->y:Ljava/math/BigInteger;

    invoke-direct {v0, v1, p0}, Lcom/rrs/dravion/wireless/DravionWireless$Pt;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 201
    const-string v0, "dravion_diag"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static pubFile(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 344
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "wireless_adb_key.pub"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static readAll(Ljava/io/File;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 352
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 354
    :try_start_5
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 355
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 357
    :goto_e
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_19

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    .line 358
    :cond_19
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_21

    .line 360
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 358
    return-object p0

    .line 360
    :catchall_21
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 361
    throw p0
.end method

.method private static readFully(Ljava/io/InputStream;I)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 865
    new-array v0, p1, [B

    .line 866
    const/4 v1, 0x0

    .line 867
    :goto_3
    if-ge v1, p1, :cond_17

    .line 868
    sub-int v2, p1, v1

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 869
    if-ltz v2, :cond_f

    .line 870
    add-int/2addr v1, v2

    .line 871
    goto :goto_3

    .line 869
    :cond_f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "connection closed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 872
    :cond_17
    return-object v0
.end method

.method private static readMsg(Ljava/io/InputStream;)Lcom/rrs/dravion/wireless/DravionWireless$Msg;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1143
    const/16 v0, 0x18

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->readFully(Ljava/io/InputStream;I)[B

    move-result-object v0

    .line 1144
    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$Msg;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless$Msg;-><init>(Lcom/rrs/dravion/wireless/DravionWireless$1;)V

    .line 1145
    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->le32([BI)I

    move-result v3

    iput v3, v1, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    .line 1146
    const/4 v3, 0x4

    invoke-static {v0, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->le32([BI)I

    move-result v3

    iput v3, v1, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->arg0:I

    .line 1147
    const/16 v3, 0x8

    invoke-static {v0, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->le32([BI)I

    move-result v3

    iput v3, v1, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->arg1:I

    .line 1148
    const/16 v3, 0xc

    invoke-static {v0, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->le32([BI)I

    move-result v3

    .line 1149
    const/16 v4, 0x14

    invoke-static {v0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->le32([BI)I

    move-result v0

    .line 1150
    iget v4, v1, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    not-int v4, v4

    if-ne v0, v4, :cond_5e

    .line 1153
    if-ltz v3, :cond_45

    const/high16 v0, 0x100000

    if-gt v3, v0, :cond_45

    .line 1154
    if-lez v3, :cond_40

    invoke-static {p0, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->readFully(Ljava/io/InputStream;I)[B

    move-result-object p0

    goto :goto_42

    :cond_40
    new-array p0, v2, [B

    :goto_42
    iput-object p0, v1, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->data:[B

    .line 1155
    return-object v1

    .line 1153
    :cond_45
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bad ADB size "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1151
    :cond_5e
    new-instance p0, Ljava/io/IOException;

    const-string v0, "bad ADB header"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readPairPacket(Ljava/io/InputStream;I)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 853
    const/4 v0, 0x6

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->readFully(Ljava/io/InputStream;I)[B

    move-result-object v0

    .line 854
    const/4 v1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    .line 855
    const/4 v2, 0x1

    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    .line 856
    const/4 v4, 0x2

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    const/4 v5, 0x3

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    const/4 v5, 0x4

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    const/4 v5, 0x5

    aget-byte v0, v0, v5

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v4

    .line 858
    if-ne v1, v2, :cond_6d

    .line 859
    if-ne v3, p1, :cond_54

    .line 860
    if-ltz v0, :cond_3b

    const/16 p1, 0x4000

    if-gt v0, p1, :cond_3b

    .line 861
    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->readFully(Ljava/io/InputStream;I)[B

    move-result-object p0

    return-object p0

    .line 860
    :cond_3b
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pairing packet size "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 859
    :cond_54
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pairing packet type "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 858
    :cond_6d
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pairing version "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static recoverX(Ljava/math/BigInteger;Z)Ljava/math/BigInteger;
    .registers 6

    .line 722
    invoke-virtual {p0, p0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->P:Ljava/math/BigInteger;

    invoke-virtual {p0, v0}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    .line 723
    sget-object v1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {p0, v1}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    sget-object v2, Lcom/rrs/dravion/wireless/DravionWireless;->D:Ljava/math/BigInteger;

    .line 724
    invoke-virtual {v2, p0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {p0, v2}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    .line 725
    const-wide/16 v1, 0x3

    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 726
    const-wide/16 v2, 0x8

    invoke-static {v2, v3}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 725
    invoke-virtual {p0, v1, v0}, Ljava/math/BigInteger;->modPow(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 727
    invoke-virtual {v1, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58

    .line 728
    sget-object v2, Lcom/rrs/dravion/wireless/DravionWireless;->SQRT_M1:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 730
    :cond_58
    invoke-virtual {v1, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_72

    .line 733
    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Ljava/math/BigInteger;->testBit(I)Z

    move-result p0

    if-eq p0, p1, :cond_71

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 734
    :cond_71
    return-object v1

    .line 731
    :cond_72
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "point not on curve"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static refreshSettings(Landroid/app/Activity;)V
    .registers 10

    .line 2221
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isMainThread()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 2222
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;

    const/4 v3, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    move-object v4, p0

    invoke-direct/range {v2 .. v8}, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;-><init>(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2225
    return-void

    .line 2227
    :cond_1f
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->activityAlive(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_26

    return-void

    .line 2229
    :cond_26
    if-nez p0, :cond_29

    return-void

    .line 2230
    :cond_29
    :try_start_29
    const-string v0, "dr_wireless_sub"

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 2231
    const-string v1, "dr_wireless_value"

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 2232
    if-eqz v0, :cond_46

    .line 2233
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2234
    if-eqz v0, :cond_46

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->statusText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2236
    :cond_46
    if-eqz v1, :cond_60

    .line 2237
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2238
    if-eqz v0, :cond_60

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->isPaired(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_59

    const-string p0, "On"

    goto :goto_5b

    :cond_59
    const-string p0, "Off"

    :goto_5b
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_5e
    .catchall {:try_start_29 .. :try_end_5e} :catchall_5f

    goto :goto_60

    .line 2240
    :catchall_5f
    move-exception p0

    :cond_60
    :goto_60
    nop

    .line 2241
    return-void
.end method

.method private static rounded(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 2266
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2268
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2269
    const/16 v1, 0x18

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2270
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2271
    if-eqz p2, :cond_20

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2272
    :cond_20
    return-object v0
.end method

.method public static runCommands([Ljava/lang/String;)I
    .registers 13

    .line 1821
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->appCtx()Landroid/content/Context;

    move-result-object v0

    .line 1822
    if-eqz v0, :cond_101

    if-eqz p0, :cond_101

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->isPaired(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_101

    .line 1823
    :cond_10
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isMainThread()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_21

    .line 1826
    const-string v1, "Rate writer: wireless commands queued in background (ANR guard)"

    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1828
    const/4 v1, 0x0

    invoke-static {v2, v0, p0, v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->runInBackground(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;I)V

    .line 1829
    return v2

    .line 1831
    :cond_21
    sget-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 1832
    move v3, v2

    :goto_25
    const/4 v4, 0x2

    const/4 v5, -0x1

    if-ge v3, v4, :cond_fc

    .line 1834
    :try_start_29
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->connectLocked(Landroid/content/Context;)V

    .line 1835
    nop

    .line 1836
    array-length v4, p0

    move v6, v2

    move v7, v6

    :goto_30
    if-ge v6, v4, :cond_94

    aget-object v8, p0, v6

    .line 1837
    if-eqz v8, :cond_91

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_3d

    goto :goto_91

    .line 1838
    :cond_3d
    invoke-static {v0, v8}, Lcom/rrs/dravion/wireless/DravionWireless;->shellLocked(Landroid/content/Context;Ljava/lang/String;)Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;

    move-result-object v9

    .line 1839
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Rate writer: wireless shell rc="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v9, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " cmd="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 1841
    iget-object v10, v9, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stderr:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_7e

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " err="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v9, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stderr:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_80

    :cond_7e
    const-string v10, ""

    :goto_80
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1839
    invoke-static {v0, v8}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1842
    iget v8, v9, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    if-eqz v8, :cond_91

    iget v7, v9, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    .line 1836
    :cond_91
    :goto_91
    add-int/lit8 v6, v6, 0x1

    goto :goto_30

    .line 1844
    :cond_94
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "dr_wireless_last_ok"

    .line 1845
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-interface {v4, v6, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "dr_wireless_last_err"

    const-string v8, ""

    .line 1846
    invoke-interface {v4, v6, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_b1
    .catchall {:try_start_29 .. :try_end_b1} :catchall_b3

    .line 1847
    :try_start_b1
    monitor-exit v1

    return v7

    .line 1848
    :catchall_b3
    move-exception v4

    .line 1849
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    .line 1850
    invoke-static {v4}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    .line 1851
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Rate writer: wireless failed attempt "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ": "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v7, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1853
    const/4 v4, 0x1

    if-ne v3, v4, :cond_f9

    .line 1854
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "dr_wireless_last_err"

    sget-object v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1855
    monitor-exit v1

    return v5

    .line 1832
    :cond_f9
    move v3, v6

    goto/16 :goto_25

    .line 1861
    :cond_fc
    monitor-exit v1

    return v5

    .line 1862
    :catchall_fe
    move-exception p0

    monitor-exit v1
    :try_end_100
    .catchall {:try_start_b1 .. :try_end_100} :catchall_fe

    throw p0

    .line 1822
    :cond_101
    :goto_101
    const/16 p0, -0x3e7

    return p0
.end method

.method private static runInBackground(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;I)V
    .registers 14

    .line 278
    new-instance v0, Ljava/lang/Thread;

    new-instance v8, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;

    const/4 v7, 0x0

    move-object v1, v8

    move v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;-><init>(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)V

    const-string p0, "mirahz-wireless-bg"

    invoke-direct {v0, v8, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 279
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 280
    return-void
.end method

.method private static runViaShizuku(Landroid/content/Context;Ljava/lang/String;)I
    .registers 12

    .line 1487
    const/16 v0, -0x63

    :try_start_2
    const-string v1, "com.rrs.dravion.shizuku.ShizukuAccess"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1489
    const-string v2, "hasPermission"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    .line 1490
    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1491
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    return v0

    .line 1492
    :cond_21
    const-string v1, "rikka.shizuku.Shizuku"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1493
    const-string v2, "newProcess"

    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, [Ljava/lang/String;

    aput-object v7, v6, v3

    const-class v7, [Ljava/lang/String;

    const/4 v8, 0x1

    aput-object v7, v6, v8

    const-class v7, Ljava/lang/String;

    const/4 v9, 0x2

    aput-object v7, v6, v9

    invoke-virtual {v1, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v5, [Ljava/lang/Object;

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "sh"

    aput-object v6, v5, v3

    const-string v6, "-c"

    aput-object v6, v5, v8

    aput-object p1, v5, v9

    aput-object v5, v2, v3

    aput-object v4, v2, v8

    aput-object v4, v2, v9

    .line 1495
    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1497
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "waitForTimeout"

    new-array v5, v9, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    const-class v6, Ljava/util/concurrent/TimeUnit;

    aput-object v6, v5, v8

    .line 1498
    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v9, [Ljava/lang/Object;

    .line 1500
    const-wide/16 v5, 0x1f40

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v3

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    aput-object v5, v4, v8

    invoke-virtual {v2, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1497
    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1501
    if-eqz v1, :cond_9e

    .line 1502
    nop

    .line 1501
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "exitValue"

    new-array v4, v3, [Ljava/lang/Class;

    .line 1502
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_9d
    .catchall {:try_start_2 .. :try_end_9d} :catchall_b5

    goto :goto_9f

    .line 1503
    :cond_9e
    const/4 p0, -0x2

    :goto_9f
    nop

    .line 1505
    :try_start_a0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "destroy"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b1
    .catchall {:try_start_a0 .. :try_end_b1} :catchall_b2

    goto :goto_b3

    .line 1506
    :catchall_b2
    move-exception p1

    :goto_b3
    nop

    .line 1507
    return p0

    .line 1508
    :catchall_b5
    move-exception p1

    .line 1509
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wireless plain-ADB: Shizuku shell unavailable ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1510
    invoke-static {p1}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1509
    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1511
    return v0
.end method

.method private static scalarMult(Ljava/math/BigInteger;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;
    .registers 5

    .line 768
    new-instance v0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-direct {v0, v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless$Pt;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    .line 769
    nop

    .line 770
    nop

    .line 771
    :goto_b
    invoke-virtual {p0}, Ljava/math/BigInteger;->signum()I

    move-result v1

    if-lez v1, :cond_26

    .line 772
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/math/BigInteger;->testBit(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-static {v0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->pointAdd(Lcom/rrs/dravion/wireless/DravionWireless$Pt;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object v0

    .line 773
    :cond_1c
    invoke-static {p1, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->pointAdd(Lcom/rrs/dravion/wireless/DravionWireless$Pt;Lcom/rrs/dravion/wireless/DravionWireless$Pt;)Lcom/rrs/dravion/wireless/DravionWireless$Pt;

    move-result-object p1

    .line 774
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object p0

    goto :goto_b

    .line 776
    :cond_26
    return-object v0
.end method

.method private static selfSignedCert(Ljava/security/KeyPair;)[B
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 425
    const/16 v0, 0x9

    new-array v0, v0, [B

    fill-array-data v0, :array_164

    .line 426
    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v0

    const/4 v2, 0x0

    new-array v3, v2, [B

    .line 428
    const/4 v4, 0x5

    invoke-static {v4, v3}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v3

    filled-new-array {v0, v3}, [[B

    move-result-object v0

    .line 425
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v0

    const/16 v3, 0x30

    invoke-static {v3, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v0

    .line 430
    const-string v4, "MiraHz"

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const/16 v5, 0xc

    invoke-static {v5, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v4

    .line 431
    const/4 v12, 0x3

    new-array v5, v12, [B

    fill-array-data v5, :array_16e

    .line 432
    invoke-static {v1, v5}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v5

    filled-new-array {v5, v4}, [[B

    move-result-object v4

    .line 431
    invoke-static {v4}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v4

    invoke-static {v3, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v4

    .line 433
    const/16 v5, 0x31

    invoke-static {v5, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v4

    invoke-static {v3, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v9

    .line 434
    const/4 v13, 0x1

    new-array v4, v13, [B

    aput-byte v13, v4, v2

    const/4 v5, 0x2

    invoke-static {v5, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v6

    .line 435
    new-array v4, v13, [B

    aput-byte v5, v4, v2

    invoke-static {v5, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v4

    const/16 v7, 0xa0

    invoke-static {v7, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v4

    .line 437
    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 438
    const-string v8, "240101000000Z"

    invoke-virtual {v8, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    const/16 v8, 0x17

    invoke-static {v8, v7}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v7

    sget-object v10, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 439
    const-string v11, "490101000000Z"

    invoke-virtual {v11, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    invoke-static {v8, v10}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v8

    filled-new-array {v7, v8}, [[B

    move-result-object v7

    .line 437
    invoke-static {v7}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v7

    invoke-static {v3, v7}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v8

    .line 440
    invoke-virtual/range {p0 .. p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v7

    invoke-interface {v7}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v10

    .line 445
    new-array v7, v12, [B

    fill-array-data v7, :array_174

    .line 446
    invoke-static {v1, v7}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v7

    new-array v11, v13, [B

    const/4 v14, -0x1

    aput-byte v14, v11, v2

    .line 447
    invoke-static {v13, v11}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v11

    new-array v15, v2, [B

    .line 448
    invoke-static {v3, v15}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v15

    const/4 v5, 0x4

    invoke-static {v5, v15}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v15

    filled-new-array {v7, v11, v15}, [[B

    move-result-object v7

    .line 445
    invoke-static {v7}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v7

    invoke-static {v3, v7}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v7

    .line 449
    new-array v11, v12, [B

    fill-array-data v11, :array_17a

    .line 450
    invoke-static {v1, v11}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v11

    new-array v15, v13, [B

    aput-byte v14, v15, v2

    .line 451
    invoke-static {v13, v15}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v14

    const/4 v15, 0x2

    new-array v15, v15, [B

    fill-array-data v15, :array_180

    .line 452
    invoke-static {v12, v15}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v15

    invoke-static {v5, v15}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v15

    filled-new-array {v11, v14, v15}, [[B

    move-result-object v11

    .line 449
    invoke-static {v11}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v11

    invoke-static {v3, v11}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v11

    .line 453
    new-array v14, v12, [B

    fill-array-data v14, :array_186

    .line 454
    invoke-static {v1, v14}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v14

    const/16 v15, 0x8

    new-array v15, v15, [B

    fill-array-data v15, :array_18c

    .line 455
    invoke-static {v1, v15}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v1

    invoke-static {v3, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v1

    invoke-static {v5, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v1

    filled-new-array {v14, v1}, [[B

    move-result-object v1

    .line 453
    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v1

    invoke-static {v3, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v1

    .line 457
    filled-new-array {v7, v11, v1}, [[B

    move-result-object v1

    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v1

    invoke-static {v3, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v1

    const/16 v5, 0xa3

    invoke-static {v5, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v11

    .line 458
    move-object v5, v6

    move-object v6, v0

    move-object v7, v9

    filled-new-array/range {v4 .. v11}, [[B

    move-result-object v1

    invoke-static {v1}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v1

    invoke-static {v3, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v1

    .line 460
    const-string v4, "SHA256withRSA"

    invoke-static {v4}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v4

    .line 461
    invoke-virtual/range {p0 .. p0}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V

    .line 462
    invoke-virtual {v4, v1}, Ljava/security/Signature;->update([B)V

    .line 463
    invoke-virtual {v4}, Ljava/security/Signature;->sign()[B

    move-result-object v4

    .line 464
    new-array v5, v13, [B

    aput-byte v2, v5, v2

    filled-new-array {v5, v4}, [[B

    move-result-object v2

    invoke-static {v2}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v2

    invoke-static {v12, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v2

    .line 465
    filled-new-array {v1, v0, v2}, [[B

    move-result-object v0

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->concat([[B)[B

    move-result-object v0

    invoke-static {v3, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->der(I[B)[B

    move-result-object v0

    return-object v0

    :array_164
    .array-data 1
        0x2at
        -0x7at
        0x48t
        -0x7at
        -0x9t
        0xdt
        0x1t
        0x1t
        0xbt
    .end array-data

    nop

    :array_16e
    .array-data 1
        0x55t
        0x4t
        0x3t
    .end array-data

    :array_174
    .array-data 1
        0x55t
        0x1dt
        0x13t
    .end array-data

    :array_17a
    .array-data 1
        0x55t
        0x1dt
        0xft
    .end array-data

    :array_180
    .array-data 1
        0x5t
        -0x60t
    .end array-data

    nop

    :array_186
    .array-data 1
        0x55t
        0x1dt
        0x25t
    .end array-data

    :array_18c
    .array-data 1
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x3t
        0x2t
    .end array-data
.end method

.method private static shellLocked(Landroid/content/Context;Ljava/lang/String;)Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1761
    :try_start_0
    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_b

    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    goto :goto_b

    .line 1762
    :catchall_a
    move-exception v0

    :cond_b
    :goto_b
    nop

    .line 1764
    const/4 v1, 0x0

    :try_start_d
    sget v0, Lcom/rrs/dravion/wireless/DravionWireless;->nextLocalId:I

    add-int/lit8 v2, v0, 0x1

    sput v2, Lcom/rrs/dravion/wireless/DravionWireless;->nextLocalId:I

    .line 1765
    const v3, 0xf4240

    const/4 v4, 0x1

    if-le v2, v3, :cond_1b

    sput v4, Lcom/rrs/dravion/wireless/DravionWireless;->nextLocalId:I

    .line 1766
    :cond_1b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "shell,v2,raw:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u0000"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1767
    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 1768
    sget-object v3, Lcom/rrs/dravion/wireless/DravionWireless;->out:Ljava/io/OutputStream;

    const v5, 0x4e45504f    # 8.2759366E8f

    invoke-static {v3, v5, v0, v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->writeMsg(Ljava/io/OutputStream;III[B)V

    .line 1769
    nop

    .line 1770
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1771
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1772
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1773
    new-instance v6, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;-><init>(Lcom/rrs/dravion/wireless/DravionWireless$1;)V

    .line 1774
    nop

    .line 1775
    move v8, v1

    move v9, v8

    .line 1776
    :goto_5d
    add-int/lit8 v10, v8, 0x1

    const/16 v11, 0x1f4

    if-ge v8, v11, :cond_f6

    .line 1777
    sget-object v8, Lcom/rrs/dravion/wireless/DravionWireless;->in:Ljava/io/InputStream;

    invoke-static {v8}, Lcom/rrs/dravion/wireless/DravionWireless;->readMsg(Ljava/io/InputStream;)Lcom/rrs/dravion/wireless/DravionWireless$Msg;

    move-result-object v8

    .line 1778
    iget v11, v8, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    const v12, 0x59414b4f

    if-ne v11, v12, :cond_74

    .line 1779
    iget v8, v8, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->arg0:I

    goto/16 :goto_f2

    .line 1780
    :cond_74
    iget v11, v8, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I

    const v13, 0x45545257

    if-ne v11, v13, :cond_e1

    .line 1781
    iget v11, v8, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->arg0:I

    .line 1782
    sget-object v13, Lcom/rrs/dravion/wireless/DravionWireless;->out:Ljava/io/OutputStream;

    invoke-static {v13, v12, v0, v11, v7}, Lcom/rrs/dravion/wireless/DravionWireless;->writeMsg(Ljava/io/OutputStream;III[B)V

    .line 1783
    iget-object v11, v8, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->data:[B

    invoke-virtual {v5, v11}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1785
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v11

    .line 1786
    move v12, v1

    .line 1787
    :goto_8c
    array-length v13, v11

    sub-int/2addr v13, v12

    const/4 v14, 0x5

    if-lt v13, v14, :cond_cc

    .line 1788
    aget-byte v13, v11, v12

    and-int/lit16 v13, v13, 0xff

    .line 1789
    add-int/lit8 v15, v12, 0x1

    invoke-static {v11, v15}, Lcom/rrs/dravion/wireless/DravionWireless;->le32([BI)I

    move-result v15

    .line 1790
    if-ltz v15, :cond_cb

    const/high16 v1, 0x100000

    if-le v15, v1, :cond_a2

    goto :goto_cb

    .line 1791
    :cond_a2
    array-length v1, v11

    sub-int/2addr v1, v12

    sub-int/2addr v1, v14

    if-ge v1, v15, :cond_a8

    goto :goto_cc

    .line 1792
    :cond_a8
    if-ne v13, v4, :cond_b0

    add-int/lit8 v1, v12, 0x5

    invoke-virtual {v2, v11, v1, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_c6

    .line 1793
    :cond_b0
    const/4 v1, 0x2

    if-ne v13, v1, :cond_b9

    add-int/lit8 v1, v12, 0x5

    invoke-virtual {v3, v11, v1, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_c6

    .line 1794
    :cond_b9
    const/4 v1, 0x3

    if-ne v13, v1, :cond_c6

    if-lt v15, v4, :cond_c6

    add-int/lit8 v1, v12, 0x5

    aget-byte v1, v11, v1

    and-int/lit16 v1, v1, 0xff

    iput v1, v6, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    .line 1795
    :cond_c6
    :goto_c6
    add-int/lit8 v15, v15, 0x5

    add-int/2addr v12, v15

    .line 1796
    const/4 v1, 0x0

    goto :goto_8c

    .line 1790
    :cond_cb
    :goto_cb
    move v9, v4

    .line 1797
    :cond_cc
    :goto_cc
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 1798
    if-nez v9, :cond_d9

    array-length v1, v11

    if-ge v12, v1, :cond_d9

    .line 1799
    array-length v1, v11

    sub-int/2addr v1, v12

    invoke-virtual {v5, v11, v12, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 1801
    :cond_d9
    if-eqz v9, :cond_e0

    iget-object v1, v8, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->data:[B

    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1802
    :cond_e0
    goto :goto_f2

    :cond_e1
    iget v1, v8, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->command:I
    :try_end_e3
    .catchall {:try_start_d .. :try_end_e3} :catchall_12c

    const v11, 0x45534c43

    if-ne v1, v11, :cond_e0

    .line 1803
    :try_start_e8
    sget-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->out:Ljava/io/OutputStream;

    iget v4, v8, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->arg0:I

    invoke-static {v1, v11, v0, v4, v7}, Lcom/rrs/dravion/wireless/DravionWireless;->writeMsg(Ljava/io/OutputStream;III[B)V
    :try_end_ef
    .catchall {:try_start_e8 .. :try_end_ef} :catchall_f0

    .line 1804
    goto :goto_f6

    :catchall_f0
    move-exception v0

    .line 1805
    goto :goto_f6

    .line 1807
    :goto_f2
    move v8, v10

    const/4 v1, 0x0

    goto/16 :goto_5d

    .line 1808
    :cond_f6
    :goto_f6
    :try_start_f6
    iget v0, v6, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    if-gez v0, :cond_ff

    if-eqz v9, :cond_ff

    const/4 v1, 0x0

    iput v1, v6, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    .line 1809
    :cond_ff
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v0, v6, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stdout:Ljava/lang/String;

    .line 1810
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v0, v6, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stderr:Ljava/lang/String;

    .line 1811
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastActivityMs:J
    :try_end_11f
    .catchall {:try_start_f6 .. :try_end_11f} :catchall_12c

    .line 1812
    nop

    .line 1814
    :try_start_120
    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_12a

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_128
    .catchall {:try_start_120 .. :try_end_128} :catchall_129

    goto :goto_12a

    .line 1815
    :catchall_129
    move-exception v0

    :cond_12a
    :goto_12a
    nop

    .line 1812
    return-object v6

    .line 1814
    :catchall_12c
    move-exception v0

    move-object v1, v0

    :try_start_12e
    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_138

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_136
    .catchall {:try_start_12e .. :try_end_136} :catchall_137

    goto :goto_138

    .line 1815
    :catchall_137
    move-exception v0

    :cond_138
    :goto_138
    nop

    .line 1816
    throw v1
.end method

.method private static shortErr(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 4

    .line 1041
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1042
    nop

    .line 1043
    :goto_6
    if-eqz p0, :cond_48

    .line 1044
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_13

    const-string v1, " caused by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1045
    :cond_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1046
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3b

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3b

    .line 1047
    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1049
    :cond_3b
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-ne v1, p0, :cond_43

    const/4 p0, 0x0

    goto :goto_6

    :cond_43
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_6

    .line 1051
    :cond_48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1052
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x190

    if-le v0, v1, :cond_59

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1053
    :cond_59
    return-object p0
.end method

.method public static showDialog(Landroid/app/Activity;)V
    .registers 14

    .line 2388
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isMainThread()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 2389
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;

    const/4 v3, 0x6

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    move-object v4, p0

    invoke-direct/range {v2 .. v8}, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;-><init>(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2392
    return-void

    .line 2394
    :cond_1f
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->activityAlive(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_26

    return-void

    .line 2396
    :cond_26
    nop

    .line 2397
    :try_start_27
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2398
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2399
    const/16 v2, 0x14

    invoke-static {p0, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 2400
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2402
    const-string v2, "Wireless debugging"

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v2, v3, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->label(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2403
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->statusText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v2, v3, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->label(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v2

    .line 2404
    const/4 v4, 0x6

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v5, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2405
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2406
    const-string v4, "Optional backup rate writer. Modify system settings is the main rate writer; pair once and MiraHz can also write rates over Wireless debugging, no computer needed.\n\nEasy pairing: tap the button below, turn on Wireless debugging, tap Pair device with pairing code. MiraHz reads only that code from the Settings screen for 3 minutes (Accessibility must be on), or type the code in the notification. Manual entry below always works.\n\nNote: after one successful connection (or through authorized Shizuku) MiraHz gets permission to try to turn Wireless debugging back on by itself after a restart or Wi-Fi change. Android may still need Wi-Fi on for the first start after a restart; if it does not come back, turn Wi-Fi and Wireless debugging on once and MiraHz reconnects by itself, no pairing again.\n\nWithout Wi-Fi start is automatic; MiraHz never turns Wi-Fi off. INTERNET permission is only for the local connection to this phone; nothing is sent to any server.\n\nWarning: plain ADB 5555 without Wi-Fi is ON by default. While Wi-Fi is on, other devices on the same local network could reach port 5555. Forget pairing clears it."

    invoke-static {p0, v4, v3, v6}, Lcom/rrs/dravion/wireless/DravionWireless;->label(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2438
    const-string v3, "Start easy pairing"

    invoke-static {p0, v3, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->button(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v3

    .line 2439
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2440
    const-string v4, "Open developer settings"

    invoke-static {p0, v4, v6}, Lcom/rrs/dravion/wireless/DravionWireless;->button(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v4

    .line 2441
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Fix206: Start-without-Wi-Fi + Plain ADB buttons removed
    # (user order); both behaviours are internal default ON.

    .line 2446
    const-string v7, "6-digit pairing code"

    invoke-static {p0, v7}, Lcom/rrs/dravion/wireless/DravionWireless;->input(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v7

    .line 2447
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2448
    const-string v8, "Pairing port (optional, auto if empty)"

    invoke-static {p0, v8}, Lcom/rrs/dravion/wireless/DravionWireless;->input(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v8

    .line 2450
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2451
    const-string v9, "Pair with this code"

    invoke-static {p0, v9, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->button(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v1

    .line 2452
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2453
    const-string v9, "Test connection"

    invoke-static {p0, v9, v6}, Lcom/rrs/dravion/wireless/DravionWireless;->button(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v10

    .line 2454
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2455
    const-string v9, "Forget pairing"

    invoke-static {p0, v9, v6}, Lcom/rrs/dravion/wireless/DravionWireless;->button(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v11

    .line 2456
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2458
    new-instance v9, Landroid/widget/ScrollView;

    invoke-direct {v9, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2459
    invoke-virtual {v9, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2462
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2464
    invoke-virtual {v0, v9}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v9, "Close"

    .line 2465
    const/4 v12, 0x0

    invoke-virtual {v0, v9, v12}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2462
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    move-result-object v0
    :try_end_cb
    .catchall {:try_start_27 .. :try_end_cb} :catchall_11e

    .line 2467
    const/4 v9, -0x2

    :try_start_cc
    invoke-virtual {v0, v9}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v9

    .line 2469
    if-eqz v9, :cond_de

    .line 2470
    invoke-virtual {v9, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 2471
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v9, v6}, Landroid/widget/Button;->setTextColor(I)V
    :try_end_dc
    .catchall {:try_start_cc .. :try_end_dc} :catchall_dd

    goto :goto_de

    .line 2473
    :catchall_dd
    move-exception v6

    :cond_de
    :goto_de
    nop

    .line 2475
    :try_start_df
    new-instance v6, Lcom/rrs/dravion/wireless/DravionWireless$6;

    invoke-direct {v6, p0, v0, v2}, Lcom/rrs/dravion/wireless/DravionWireless$6;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2480
    new-instance v3, Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;

    invoke-direct {v3, p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless$DevSettingsClick;-><init>(Landroid/content/Context;Landroid/app/AlertDialog;)V

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2483
    new-instance v3, Lcom/rrs/dravion/wireless/DravionWireless$7;

    move-object v4, v3

    move-object v5, v7

    move-object v6, v8

    move-object v7, v2

    move-object v8, p0

    move-object v9, p0

    invoke-direct/range {v4 .. v9}, Lcom/rrs/dravion/wireless/DravionWireless$7;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/content/Context;Landroid/app/Activity;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2518
    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$8;

    invoke-direct {v1, v2, p0, p0}, Lcom/rrs/dravion/wireless/DravionWireless$8;-><init>(Landroid/widget/TextView;Landroid/content/Context;Landroid/app/Activity;)V

    invoke-virtual {v10, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2535
    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$9;

    invoke-direct {v1, p0, v2, p0}, Lcom/rrs/dravion/wireless/DravionWireless$9;-><init>(Landroid/content/Context;Landroid/widget/TextView;Landroid/app/Activity;)V

    invoke-virtual {v11, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2548
    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$10;

    invoke-direct {v1, p0}, Lcom/rrs/dravion/wireless/DravionWireless$10;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
    :try_end_11d
    .catchall {:try_start_df .. :try_end_11d} :catchall_11e

    .line 2556
    goto :goto_12b

    .line 2553
    :catchall_11e
    move-exception v0

    .line 2554
    const-string v1, "DravionWireless"

    const-string v2, "showDialog failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2555
    const-string v0, "Could not open Wireless debugging setup"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2557
    :goto_12b
    return-void
.end method

.method private static showPairingNotification(Landroid/content/Context;Ljava/lang/String;)V
    .registers 8

    .line 2085
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->notifManager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    .line 2086
    if-nez v0, :cond_7

    return-void

    .line 2087
    :cond_7
    new-instance v1, Landroid/app/RemoteInput$Builder;

    const-string v2, "pairing_code"

    invoke-direct {v1, v2}, Landroid/app/RemoteInput$Builder;-><init>(Ljava/lang/String;)V

    const-string v2, "6-digit pairing code"

    .line 2088
    invoke-virtual {v1, v2}, Landroid/app/RemoteInput$Builder;->setLabel(Ljava/lang/CharSequence;)Landroid/app/RemoteInput$Builder;

    move-result-object v1

    .line 2089
    invoke-virtual {v1}, Landroid/app/RemoteInput$Builder;->build()Landroid/app/RemoteInput;

    move-result-object v1

    .line 2090
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/rrs/dravion/wireless/DravionWireless$PairReceiver;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2091
    const-string v3, "com.rrs.dravion.WIRELESS_PAIR_CODE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 2092
    const/16 v3, 0xbf

    const/high16 v4, 0xa000000

    invoke-static {p0, v3, v2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 2095
    new-instance v3, Landroid/app/Notification$Action$Builder;

    const-string v4, "Enter code"

    const/4 v5, 0x0

    invoke-direct {v3, v5, v4, v2}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 2097
    invoke-virtual {v3, v1}, Landroid/app/Notification$Action$Builder;->addRemoteInput(Landroid/app/RemoteInput;)Landroid/app/Notification$Action$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    .line 2098
    new-instance v2, Landroid/app/Notification$Builder;

    const-string v3, "mirahz_wireless"

    invoke-direct {v2, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 2099
    const p0, 0x1080080

    invoke-virtual {v2, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const-string v2, "MiraHz wireless pairing"

    .line 2100
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2101
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 2102
    invoke-virtual {v2, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2103
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2104
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2105
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2106
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const-string v2, "status"

    .line 2107
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2108
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2109
    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2110
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    .line 2111
    const/16 p1, 0x4a9d

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_8a
    .catchall {:try_start_0 .. :try_end_8a} :catchall_8b

    .line 2114
    goto :goto_93

    .line 2112
    :catchall_8b
    move-exception p0

    .line 2113
    const-string p1, "DravionWireless"

    const-string v0, "pairing notification failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2115
    :goto_93
    return-void
.end method

.method private static showResultNotification(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 2119
    :try_start_0
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->notifManager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    .line 2120
    if-nez v0, :cond_7

    return-void

    .line 2121
    :cond_7
    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "mirahz_wireless"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 2122
    const p0, 0x1080080

    invoke-virtual {v1, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const-string v1, "MiraHz wireless"

    .line 2123
    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2124
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v1, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v1}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 2125
    invoke-virtual {v1, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2126
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 2127
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    .line 2128
    const/16 p1, 0x4a9d

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3b

    goto :goto_3c

    .line 2129
    :catchall_3b
    move-exception p0

    :goto_3c
    nop

    .line 2130
    return-void
.end method

.method private static signToken(Ljava/security/KeyPair;[B)[B
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1261
    const/16 v0, 0xf

    new-array v1, v0, [B

    fill-array-data v1, :array_3c

    .line 1263
    nop

    .line 1264
    const/16 v2, 0x100

    new-array v2, v2, [B

    .line 1265
    const/4 v3, 0x0

    aput-byte v3, v2, v3

    .line 1266
    const/4 v4, 0x1

    aput-byte v4, v2, v4

    .line 1267
    array-length v5, p1

    rsub-int v5, v5, 0xf1

    add-int/lit8 v5, v5, -0x3

    .line 1268
    add-int/lit8 v6, v5, 0x2

    const/4 v7, -0x1

    const/4 v8, 0x2

    invoke-static {v2, v8, v6, v7}, Ljava/util/Arrays;->fill([BIIB)V

    .line 1269
    aput-byte v3, v2, v6

    .line 1270
    add-int/lit8 v5, v5, 0x3

    invoke-static {v1, v3, v2, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1271
    add-int/2addr v5, v0

    array-length v0, p1

    invoke-static {p1, v3, v2, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1272
    const-string p1, "RSA/ECB/NoPadding"

    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p1

    .line 1273
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object p0

    invoke-virtual {p1, v4, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 1274
    invoke-virtual {p1, v2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    return-object p0

    :array_3c
    .array-data 1
        0x30t
        0x21t
        0x30t
        0x9t
        0x6t
        0x5t
        0x2bt
        0xet
        0x3t
        0x2t
        0x1at
        0x5t
        0x0t
        0x4t
        0x14t
    .end array-data
.end method

.method private static sleepQuiet(J)V
    .registers 4

    .line 1290
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_3} :catch_4

    .line 1297
    goto :goto_e

    .line 1291
    :catch_4
    move-exception p0

    .line 1292
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 1296
    const-wide/16 p0, 0x0

    .line 1298
    :goto_e
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long p0, p0, v0

    if-nez p0, :cond_1b

    const-string p0, "DravionWireless"

    const-string p1, "sleep"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    :cond_1b
    return-void
.end method

.method private static sslContext(Landroid/content/Context;)Ljavax/net/ssl/SSLContext;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 604
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->loadOrCreateKey(Landroid/content/Context;)Ljava/security/KeyPair;

    move-result-object v0

    .line 609
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->selfSignedCert(Ljava/security/KeyPair;)[B

    move-result-object v1

    .line 610
    :try_start_8
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->certFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->writeAll(Ljava/io/File;[B)V
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_10

    goto :goto_11

    :catchall_10
    move-exception v2

    .line 611
    :goto_11
    const-string v2, "X.509"

    invoke-static {v2}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v2

    .line 612
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v2, v3}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 623
    const/4 v2, 0x1

    new-array v3, v2, [Ljavax/net/ssl/KeyManager;

    new-instance v4, Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;

    invoke-direct {v4, p0, v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;-><init>(Landroid/content/Context;Ljava/security/KeyPair;Ljava/security/cert/X509Certificate;)V

    const/4 p0, 0x0

    aput-object v4, v3, p0

    .line 629
    new-array v0, v2, [Ljavax/net/ssl/TrustManager;

    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$1;

    invoke-direct {v1}, Lcom/rrs/dravion/wireless/DravionWireless$1;-><init>()V

    aput-object v1, v0, p0

    .line 636
    const-string p0, "TLS"

    invoke-static {p0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object p0

    .line 637
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {p0, v3, v0, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 638
    return-object p0
.end method

.method public static startEasyPairing(Landroid/content/Context;)V
    .registers 5

    .line 1960
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x2bf20

    add-long/2addr v0, v2

    sput-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->pairingPendingUntil:J

    .line 1961
    const-string v0, "Wireless pairing: easy pairing started by user (auto code capture armed for 3 minutes, Settings only)"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1963
    const-string v0, "Open Wireless debugging, tap Pair device with pairing code. MiraHz will read the code from that screen, or type it here."

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->showPairingNotification(Landroid/content/Context;Ljava/lang/String;)V

    .line 1967
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->openDeveloperSettings(Landroid/content/Context;)V

    .line 1968
    return-void
.end method

.method private static startEasyPairingFromUi(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;)V
    .registers 7

    .line 2339
    nop

    .line 2341
    :try_start_1
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->notifManager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    .line 2342
    if-eqz v0, :cond_30

    .line 2343
    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_30

    .line 2344
    const-string p1, "Permission needed: Notifications"

    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2345
    const-string p1, "Permission needed: Notifications. Turn them on, then tap Start easy pairing."

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_62

    .line 2348
    :try_start_17
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2350
    const-string p2, "android.provider.extra.APP_PACKAGE"

    .line 2351
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 2350
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2352
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_2a
    .catchall {:try_start_17 .. :try_end_2a} :catchall_2b

    .line 2355
    goto :goto_2f

    .line 2353
    :catchall_2b
    move-exception p1

    .line 2354
    :try_start_2c
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->openDeveloperSettings(Landroid/content/Context;)V

    .line 2356
    :goto_2f
    return-void

    .line 2358
    :cond_30
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5b

    .line 2364
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x2bf20

    add-long/2addr v0, v2

    sput-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->pairingPendingUntil:J

    .line 2365
    const-string v0, "Turn on Wireless debugging, tap Pair device with pairing code, then type the code here."

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->showPairingNotification(Landroid/content/Context;Ljava/lang/String;)V

    .line 2369
    const-string v0, "Type the pairing code in the notification"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2370
    const-string v0, "Accessibility is off, so type the pairing code in the notification on top."

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2372
    const-string p2, "Wireless pairing: Accessibility off, notification code entry armed, opening developer settings"

    invoke-static {p0, p2}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 2375
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 2376
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->openDeveloperSettings(Landroid/content/Context;)V

    .line 2377
    return-void

    .line 2379
    :cond_5b
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 2380
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->startEasyPairing(Landroid/content/Context;)V
    :try_end_61
    .catchall {:try_start_2c .. :try_end_61} :catchall_62

    .line 2384
    goto :goto_6d

    .line 2381
    :catchall_62
    move-exception p1

    .line 2382
    const-string p2, "DravionWireless"

    const-string v0, "startEasyPairingFromUi failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2383
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->startEasyPairing(Landroid/content/Context;)V

    .line 2385
    :goto_6d
    return-void
.end method

.method private static startKeepAlive(Landroid/content/Context;)V
    .registers 5

    .line 1174
    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1175
    :try_start_3
    sget-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->keepAliveThread:Ljava/lang/Thread;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_f

    monitor-exit v0

    return-void

    .line 1176
    :cond_f
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1177
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/rrs/dravion/wireless/DravionWireless$KeepAliveRunnable;

    invoke-direct {v3, v1}, Lcom/rrs/dravion/wireless/DravionWireless$KeepAliveRunnable;-><init>(Landroid/content/Context;)V

    const-string v1, "mirahz-wireless-keepalive"

    invoke-direct {v2, v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    sput-object v2, Lcom/rrs/dravion/wireless/DravionWireless;->keepAliveThread:Ljava/lang/Thread;

    .line 1179
    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1180
    sget-object v1, Lcom/rrs/dravion/wireless/DravionWireless;->keepAliveThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1181
    const-string v1, "Wireless keepalive: persistent connection guard on"

    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1182
    monitor-exit v0

    .line 1183
    return-void

    .line 1182
    :catchall_31
    move-exception p0

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw p0
.end method

.method public static statusText(Landroid/content/Context;)Ljava/lang/String;
    .registers 8

    .line 287
    const-string v0, ""

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->isPaired(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string p0, "Not paired - tap to set up"

    return-object p0

    .line 288
    :cond_b
    nop

    .line 289
    nop

    .line 291
    const-wide/16 v1, 0x0

    :try_start_f
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "dr_wireless_last_ok"

    invoke-interface {v3, v4, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_26

    .line 292
    :try_start_19
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "dr_wireless_last_err"

    invoke-interface {v5, v6, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_23
    .catchall {:try_start_19 .. :try_end_23} :catchall_24

    goto :goto_28

    .line 293
    :catchall_24
    move-exception v5

    goto :goto_28

    :catchall_26
    move-exception v3

    move-wide v3, v1

    :goto_28
    nop

    .line 296
    sget-boolean v5, Lcom/rrs/dravion/wireless/DravionWireless;->connectedFlag:Z

    if-eqz v5, :cond_30

    .line 297
    const-string p0, "Paired - connected"

    return-object p0

    .line 299
    :cond_30
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_39

    .line 300
    const-string p0, "Paired - one-time setup needed: turn Wi-Fi and Wireless debugging on once, tap Test connection (or keep Shizuku running and authorized). After that MiraHz can turn Wireless debugging back on by itself"

    return-object p0

    .line 306
    :cond_39
    cmp-long p0, v3, v1

    const-string v1, "Paired - auto re-enable armed, will reconnect when needed"

    if-lez p0, :cond_48

    if-eqz v0, :cond_47

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_48

    .line 307
    :cond_47
    return-object v1

    .line 310
    :cond_48
    if-eqz v0, :cond_64

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_64

    .line 311
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Paired - last try failed: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 313
    :cond_64
    return-object v1
.end method

.method public static testConnection(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 1896
    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->isMainThread()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    .line 1897
    const-string v0, "Wireless test: main-thread call queued in background (ANR guard)"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1899
    const/4 v0, 0x0

    const/4 v2, 0x0

    invoke-static {v1, p0, v2, v2, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->runInBackground(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;I)V

    .line 1900
    const-string p0, "Testing in background, please wait"

    return-object p0

    .line 1902
    :cond_14
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->isPaired(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1d

    const-string p0, "Not paired yet"

    return-object p0

    .line 1903
    :cond_1d
    sput-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->forceAutoEnableNext:Z

    sput-boolean v1, Lcom/rrs/dravion/wireless/DravionWireless;->forcePlainNext:Z

    .line 1904
    const-string v0, "echo mirahz-wireless-ok"

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->capture(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1905
    if-eqz v0, :cond_4e

    const-string v1, "mirahz-wireless-ok"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 1906
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Connected. Wireless writer is working"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1907
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_43

    .line 1908
    const-string p0, ". Auto re-enable armed"

    goto :goto_45

    .line 1909
    :cond_43
    const-string p0, ". One-time auto re-enable permission not granted yet"

    :goto_45
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1906
    return-object p0

    .line 1912
    :cond_4e
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Could not connect: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_64

    .line 1913
    sget-object v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastError:Ljava/lang/String;

    goto :goto_66

    :cond_64
    const-string v0, "check Wireless debugging is on"

    :goto_66
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1912
    return-object p0
.end method

.method private static textColor(Landroid/content/Context;)I
    .registers 4

    .line 2254
    nop

    .line 2256
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    const v0, -0x161020

    goto :goto_e

    :cond_b
    const v0, -0xe8e3ef

    .line 2254
    :goto_e
    const/4 v1, 0x0

    const v2, 0x1010036

    invoke-static {p0, v1, v2, v0}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0
.end method

.method private static tlsExporter(Landroid/content/Context;Ljavax/net/ssl/SSLSocket;)[B
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 883
    const-string v0, "; "

    const-string v1, "com.android.org.conscrypt.Conscrypt"

    const-string v2, "org.conscrypt.Conscrypt"

    const-string v3, "android.net.ssl.SSLSockets"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 887
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 888
    const/4 v3, 0x0

    move v4, v3

    :goto_13
    const/4 v5, 0x3

    if-ge v4, v5, :cond_dd

    aget-object v6, v1, v4

    .line 890
    :try_start_18
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 891
    const-string v8, "exportKeyingMaterial"

    const/4 v9, 0x4

    new-array v10, v9, [Ljava/lang/Class;

    const-class v11, Ljavax/net/ssl/SSLSocket;

    aput-object v11, v10, v3

    const-class v11, Ljava/lang/String;

    const/4 v12, 0x1

    aput-object v11, v10, v12

    const-class v11, [B

    const/4 v13, 0x2

    aput-object v11, v10, v13

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v5

    invoke-virtual {v7, v8, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 894
    new-array v8, v9, [Ljava/lang/Object;

    aput-object p1, v8, v3

    const-string v9, "adb-label\u0000"

    aput-object v9, v8, v12

    const/4 v9, 0x0

    aput-object v9, v8, v13

    const/16 v10, 0x40

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v8, v5

    invoke-virtual {v7, v9, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 895
    instance-of v7, v5, [B

    if-eqz v7, :cond_71

    move-object v7, v5

    check-cast v7, [B

    array-length v7, v7

    if-ne v7, v10, :cond_71

    .line 897
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Wireless pairing: TLS exporter via "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 898
    check-cast v5, [B

    return-object v5

    .line 900
    :cond_71
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " returned "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 901
    if-nez v5, :cond_80

    const-string v5, "null"

    goto :goto_96

    .line 902
    :cond_80
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v5, [B

    array-length v5, v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " bytes"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 901
    :goto_96
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 903
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_9d
    .catchall {:try_start_18 .. :try_end_9d} :catchall_9e

    .line 914
    goto :goto_d9

    .line 904
    :catchall_9e
    move-exception v5

    .line 907
    instance-of v7, v5, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v7, :cond_b1

    move-object v7, v5

    check-cast v7, Ljava/lang/reflect/InvocationTargetException;

    .line 908
    invoke-virtual {v7}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v8

    if-eqz v8, :cond_b1

    .line 910
    invoke-virtual {v7}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v5

    goto :goto_b2

    :cond_b1
    nop

    .line 911
    :goto_b2
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " failed "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 912
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 913
    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 888
    :goto_d9
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_13

    .line 916
    :cond_dd
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "TLS exporter unavailable: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 2172
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/rrs/dravion/wireless/DravionWireless$4;

    invoke-direct {v1, p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless$4;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2177
    return-void
.end method

.method private static tryGrantViaShizuku(Landroid/content/Context;)Z
    .registers 11

    .line 1319
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 1320
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1321
    sget-wide v4, Lcom/rrs/dravion/wireless/DravionWireless;->lastShizukuGrantTryMs:J

    sub-long v4, v2, v4

    const-wide/32 v6, 0xea60

    cmp-long v0, v4, v6

    const/4 v4, 0x0

    if-gez v0, :cond_1e

    .line 1322
    const-string v0, "Wireless auto-enable: Shizuku grant try throttled (ran under 60s ago)"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1324
    return v4

    .line 1326
    :cond_1e
    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastShizukuGrantTryMs:J

    .line 1328
    :try_start_20
    const-string v0, "com.rrs.dravion.shizuku.ShizukuAccess"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1330
    const-string v2, "hasPermission"

    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v4, [Ljava/lang/Object;

    .line 1331
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1332
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 1333
    const-string v0, "Wireless auto-enable: Shizuku not authorized, one-time grant unavailable through Shizuku"

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1336
    return v4

    .line 1338
    :cond_43
    const-string v0, "rikka.shizuku.Shizuku"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1339
    const-string v2, "pm grant com.rrs.dravion android.permission.WRITE_SECURE_SETTINGS"

    .line 1341
    const-string v5, "newProcess"

    const/4 v6, 0x3

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, [Ljava/lang/String;

    aput-object v8, v7, v4

    const-class v8, [Ljava/lang/String;

    aput-object v8, v7, v1

    const-class v8, Ljava/lang/String;

    const/4 v9, 0x2

    aput-object v8, v7, v9

    invoke-virtual {v0, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v5, v6, [Ljava/lang/Object;

    new-array v6, v6, [Ljava/lang/String;

    const-string v7, "sh"

    aput-object v7, v6, v4

    const-string v7, "-c"

    aput-object v7, v6, v1

    aput-object v2, v6, v9

    aput-object v6, v5, v4

    aput-object v3, v5, v1

    aput-object v3, v5, v9

    .line 1343
    invoke-virtual {v0, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1345
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "waitForTimeout"

    new-array v6, v9, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    const-class v7, Ljava/util/concurrent/TimeUnit;

    aput-object v7, v6, v1

    .line 1346
    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v5, v9, [Ljava/lang/Object;

    .line 1348
    const-wide/16 v6, 0x1f40

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v5, v4

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    aput-object v6, v5, v1

    invoke-virtual {v3, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1345
    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1349
    if-eqz v1, :cond_c1

    .line 1350
    nop

    .line 1349
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "exitValue"

    new-array v3, v4, [Ljava/lang/Class;

    .line 1350
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_c0
    .catchall {:try_start_20 .. :try_end_c0} :catchall_109

    goto :goto_c2

    .line 1351
    :cond_c1
    const/4 v1, -0x2

    :goto_c2
    nop

    .line 1353
    :try_start_c3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "destroy"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d4
    .catchall {:try_start_c3 .. :try_end_d4} :catchall_d5

    goto :goto_d6

    .line 1354
    :catchall_d5
    move-exception v0

    :goto_d6
    nop

    .line 1355
    :try_start_d7
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z

    move-result v0

    .line 1356
    sput-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->secureGrantDone:Z

    .line 1357
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Wireless auto-enable: pm grant via Shizuku WRITE_SECURE_SETTINGS rc="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " granted="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1360
    if-eqz v0, :cond_fb

    const-string v2, ", auto re-enable armed"

    goto :goto_fd

    .line 1361
    :cond_fb
    const-string v2, ", will retry on next connect"

    :goto_fd
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1357
    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_108
    .catchall {:try_start_d7 .. :try_end_108} :catchall_109

    .line 1362
    return v0

    .line 1363
    :catchall_109
    move-exception v0

    .line 1364
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wireless auto-enable: Shizuku grant failed ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1365
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), will retry on next connect"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1364
    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1366
    return v4
.end method

.method public static plainAdbOptIn(Landroid/content/Context;)Z
    .registers 4
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "dr_wireless_plain5555_optin"
    # Fix206: plain 5555 default ON (user order); explicit
    # opt-out / Forget still stores false and wins.
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public static togglePlainAdbOptIn(Landroid/content/Context;)Z
    .registers 6
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->plainAdbOptIn(Landroid/content/Context;)Z
    move-result v0
    const/4 v1, 0x1
    xor-int/2addr v0, v1
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "dr_wireless_plain5555_optin"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    if-eqz v0, :plain_optin_off
    const-string v1, "Wireless plain-ADB: user opted IN to plain ADB 5555 without Wi-Fi (warning shown: reachable on local network while Wi-Fi is on; Forget clears it)"
    goto :plain_optin_log
    :plain_optin_off
    const-string v1, "Wireless plain-ADB: user opted OUT of plain ADB 5555; MiraHz will not start it"
    :plain_optin_log
    invoke-static {p0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    if-nez v0, :plain_optin_done205
    const-wide/16 v1, 0x0
    sput-wide v1, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainOkMs:J
    sput-wide v1, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainFailMs:J
    :plain_optin_done205
    return v0
.end method

.method public static forcePlainNext()V
    .registers 1
    const/4 v0, 0x1
    sput-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->forcePlainNext:Z
    return-void
.end method

.method private static shouldLogFailure(Ljava/lang/String;)Z
    .registers 7
    const/4 v0, 0x1
    if-eqz p0, :should_log_done
    const-string v1, "backing off"
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :should_log_done
    sget-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastBackoffLogMs:J
    sget-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastConnectFailMs:J
    cmp-long v4, v0, v2
    if-nez v4, :should_log_new
    const/4 v0, 0x0
    return v0
    :should_log_new
    sput-wide v2, Lcom/rrs/dravion/wireless/DravionWireless;->lastBackoffLogMs:J
    const/4 v0, 0x1
    :should_log_done
    return v0
.end method

.method private static plainRecentlyOk205(Landroid/content/Context;)Z
    .registers 7

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->plainAdbOptIn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :pr205_opt

    const/4 v0, 0x0

    return v0

    :pr205_opt
    sget-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainOkMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :pr205_has

    const/4 v0, 0x0

    return v0

    :pr205_has
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x927c0

    cmp-long v4, v2, v0

    const/4 v0, 0x0

    if-gez v4, :pr205_done

    const/4 v0, 0x1

    :pr205_done
    return v0
.end method

.method private static tryPlainAdb5555(Landroid/content/Context;)Z
    .registers 10

    # Fix205 plain-first: direct 127.0.0.1:5555 connect first
    # (no setprop/adbd restart while it already listens); the
    # Shizuku setprop restart runs only after a direct failure,
    # throttled to once per 60s, user Test/Start-without-Wi-Fi
    # (forcePlainNext) bypasses both throttles. A plain failure
    # is quiet for 15s so rate writes/keepalive do not spam
    # sockets or logs, then plain is tried first again.
    const/4 v3, 0x0

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->plainAdbOptIn(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :plain_opted_in

    return v3

    :plain_opted_in
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-boolean v2, Lcom/rrs/dravion/wireless/DravionWireless;->forcePlainNext:Z

    sput-boolean v3, Lcom/rrs/dravion/wireless/DravionWireless;->forcePlainNext:Z

    if-nez v2, :plain_direct205

    sget-wide v4, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainFailMs:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x3a98

    cmp-long v4, v4, v6

    if-gez v4, :plain_direct205

    return v3

    :plain_direct205
    const/4 v4, 0x1

    sput-boolean v4, Lcom/rrs/dravion/wireless/DravionWireless;->quietConnectLog:Z

    :try_start_plain_direct205
    const/16 v4, 0x15b3

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->openConnection(Landroid/content/Context;I)V
    :try_end_plain_direct205
    .catch Ljava/lang/Exception; {:try_start_plain_direct205 .. :try_end_plain_direct205} :plain_direct_fail205

    sput-boolean v3, Lcom/rrs/dravion/wireless/DravionWireless;->quietConnectLog:Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :plain_connected205

    :plain_direct_fail205
    move-exception v4

    sput-boolean v3, Lcom/rrs/dravion/wireless/DravionWireless;->quietConnectLog:Z

    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    if-nez v2, :plain_setprop205

    sget-wide v4, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainAdbTryMs:J

    sub-long v4, v0, v4

    const-wide/32 v6, 0xea60

    cmp-long v4, v4, v6

    if-gez v4, :plain_setprop205

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :plain_fail_stamp205

    :plain_setprop205
    sput-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainAdbTryMs:J

    const-string v4, "setprop service.adb.tcp.port 5555; setprop ctl.restart adbd"

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->runViaShizuku(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    const/16 v5, -0x63

    if-ne v4, v5, :plain_setprop_done205

    const-string v4, "Wireless plain-ADB: Shizuku not authorized, cannot start adbd on 5555 without Wi-Fi (plain-first direct connect also failed)"

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :plain_fail_stamp205

    :plain_setprop_done205
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Wireless plain-ADB: setprop service.adb.tcp.port 5555 + ctl.restart adbd via Shizuku rc="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " (plain ADB on 5555 is reachable on local network while Wi-Fi is on; Forget clears it)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    const-wide/16 v4, 0x7d0

    invoke-static {v4, v5}, Lcom/rrs/dravion/wireless/DravionWireless;->sleepQuiet(J)V

    const/4 v4, 0x1

    sput-boolean v4, Lcom/rrs/dravion/wireless/DravionWireless;->quietConnectLog:Z

    :try_start_plain_retry205
    const/16 v4, 0x15b3

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->openConnection(Landroid/content/Context;I)V
    :try_end_plain_retry205
    .catch Ljava/lang/Exception; {:try_start_plain_retry205 .. :try_end_plain_retry205} :plain_retry_fail205

    sput-boolean v3, Lcom/rrs/dravion/wireless/DravionWireless;->quietConnectLog:Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :plain_connected205

    :plain_retry_fail205
    move-exception v4

    sput-boolean v3, Lcom/rrs/dravion/wireless/DravionWireless;->quietConnectLog:Z

    invoke-static {}, Lcom/rrs/dravion/wireless/DravionWireless;->closeLocked()V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Wireless plain-ADB: 127.0.0.1:5555 connect failed ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v4}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :plain_fail_stamp205
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainFailMs:J

    return v3

    :plain_connected205
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainOkMs:J

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/rrs/dravion/wireless/DravionWireless;->lastPlainFailMs:J

    const-string v4, "Wireless plain-first: connected 127.0.0.1:5555 without Wi-Fi (no TLS rounds)"

    invoke-static {p0, v4}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v3, 0x1

    return v3
.end method

.method private static wrapTls(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;I)Ljavax/net/ssl/SSLSocket;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 643
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->sslContext(Landroid/content/Context;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    .line 644
    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, p3, v1}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/SSLSocket;

    .line 645
    const-string p2, "TLSv1.3"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljavax/net/ssl/SSLSocket;->setEnabledProtocols([Ljava/lang/String;)V

    .line 647
    :try_start_18
    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->getSSLParameters()Ljavax/net/ssl/SSLParameters;

    move-result-object p2

    .line 648
    new-array p3, v1, [Ljava/lang/String;

    const-string v0, "adb"

    const/4 v1, 0x0

    aput-object v0, p3, v1

    invoke-virtual {p2, p3}, Ljavax/net/ssl/SSLParameters;->setApplicationProtocols([Ljava/lang/String;)V

    .line 649
    invoke-virtual {p1, p2}, Ljavax/net/ssl/SSLSocket;->setSSLParameters(Ljavax/net/ssl/SSLParameters;)V
    :try_end_29
    .catchall {:try_start_18 .. :try_end_29} :catchall_2a

    .line 652
    goto :goto_45

    .line 650
    :catchall_2a
    move-exception p2

    .line 651
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Wireless TLS: ALPN set failed "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {p2}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 653
    :goto_45
    const/16 p2, 0x2710

    invoke-virtual {p1, p2}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    .line 654
    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 656
    :try_start_4d
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Wireless TLS: handshake ok protocol="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 657
    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->getSession()Ljavax/net/ssl/SSLSession;

    move-result-object p3

    invoke-interface {p3}, Ljavax/net/ssl/SSLSession;->getProtocol()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " alpn="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 658
    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->getApplicationProtocol()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 656
    invoke-static {p0, p2}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_79
    .catchall {:try_start_4d .. :try_end_79} :catchall_7a

    goto :goto_7b

    .line 659
    :catchall_7a
    move-exception p0

    :goto_7b
    nop

    .line 660
    return-object p1
.end method

.method private static writeAll(Ljava/io/File;[B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 367
    :try_start_5
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 368
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_10

    .line 370
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 371
    nop

    .line 372
    return-void

    .line 370
    :catchall_10
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 371
    throw p0
.end method

.method private static writeAutoEnableKeys(Landroid/content/Context;I)Z
    .registers 10

    .line 1376
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->hasSecureSettings(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_24

    const/4 v2, 0x1

    if-le p1, v2, :auto_unavail_log205

    return v1

    :auto_unavail_log205
    .line 1377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wireless auto-enable: unavailable round "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", WRITE_SECURE_SETTINGS not granted yet - one-time connect needed (Wi-Fi and Wireless debugging on once, Test connection, or authorized Shizuku running)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1382
    return v1

    .line 1385
    :cond_24
    nop

    .line 1386
    :try_start_25
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0
    :try_end_29
    .catchall {:try_start_25 .. :try_end_29} :catchall_90

    .line 1390
    const-string v2, "adb_wifi_enabled"

    const/4 v3, 0x1

    if-le p1, v3, :cond_36

    .line 1391
    :try_start_2e
    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1393
    const-wide/16 v4, 0x2bc

    invoke-static {v4, v5}, Lcom/rrs/dravion/wireless/DravionWireless;->sleepQuiet(J)V

    .line 1395
    :cond_36
    invoke-static {v0, v2, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v4

    .line 1397
    const-string v5, "adb_enabled"

    invoke-static {v0, v5, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v5

    .line 1399
    const-string v6, "development_settings_enabled"

    invoke-static {v0, v6, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v6

    .line 1401
    const/4 v7, -0x1

    invoke-static {v0, v2, v7}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v7, 0x1

    if-gt p1, v7, :auto_keys_quiet205

    .line 1403
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Wireless auto-enable: round "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " wrote adb_wifi_enabled=1 ("

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ") adb_enabled=1 ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ") development_settings_enabled=1 ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ") readback adb_wifi_enabled="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; waiting for adbd (Wi-Fi may still be needed for first start)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    :auto_keys_quiet205
    :try_end_8f
    .catchall {:try_start_2e .. :try_end_8f} :catchall_90

    .line 1410
    return v3

    .line 1411
    :catchall_90
    move-exception v0

    .line 1412
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Wireless auto-enable: write failed round "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " ("

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1413
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1412
    invoke-static {p0, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 1414
    return v1
.end method

.method private static writeLe32(Ljava/io/ByteArrayOutputStream;I)V
    .registers 3

    .line 684
    and-int/lit16 v0, p1, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 685
    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 686
    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 687
    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 688
    return-void
.end method

.method private static writeLeWords(Ljava/io/ByteArrayOutputStream;Ljava/math/BigInteger;I)V
    .registers 6

    .line 691
    invoke-virtual {p1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p1

    .line 692
    mul-int/lit8 p2, p2, 0x4

    .line 693
    const/4 v0, 0x0

    move v1, v0

    :goto_8
    if-ge v1, p2, :cond_1c

    .line 694
    array-length v2, p1

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v2, v1

    .line 695
    if-ltz v2, :cond_15

    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    goto :goto_16

    :cond_15
    move v2, v0

    :goto_16
    invoke-virtual {p0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 693
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 697
    :cond_1c
    return-void
.end method

.method private static writeLen(Ljava/io/ByteArrayOutputStream;I)V
    .registers 3

    .line 405
    const/16 v0, 0x80

    if-ge p1, v0, :cond_8

    .line 406
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_26

    .line 407
    :cond_8
    const/16 v0, 0x100

    if-ge p1, v0, :cond_15

    .line 408
    const/16 v0, 0x81

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 409
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_26

    .line 411
    :cond_15
    const/16 v0, 0x82

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 412
    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 413
    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 415
    :goto_26
    return-void
.end method

.method private static writeMsg(Ljava/io/OutputStream;III[B)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1122
    const/4 v0, 0x0

    if-nez p4, :cond_5

    move v1, v0

    goto :goto_6

    :cond_5
    array-length v1, p4

    .line 1123
    :goto_6
    nop

    .line 1124
    if-eqz p4, :cond_16

    array-length v2, p4

    move v3, v0

    :goto_b
    if-ge v0, v2, :cond_15

    aget-byte v4, p4, v0

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v3, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_15
    move v0, v3

    .line 1125
    :cond_16
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1126
    invoke-static {v2, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLe32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1127
    invoke-static {v2, p2}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLe32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1128
    invoke-static {v2, p3}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLe32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1129
    invoke-static {v2, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLe32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1130
    invoke-static {v2, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLe32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1131
    not-int p1, p1

    invoke-static {v2, p1}, Lcom/rrs/dravion/wireless/DravionWireless;->writeLe32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1132
    if-eqz p4, :cond_33

    invoke-virtual {v2, p4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1133
    :cond_33
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 1134
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 1135
    return-void
.end method

.method private static writePairPacket(Ljava/io/OutputStream;I[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 842
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    .line 843
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 844
    array-length p1, p2

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 845
    array-length p1, p2

    shr-int/lit8 p1, p1, 0x10

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 846
    array-length p1, p2

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 847
    array-length p1, p2

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 848
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 849
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 850
    return-void
.end method

.method public static isConnected()Z
    .registers 1

    # Fix207: volatile flag only, no LOCK wait (ANR-safe).
    sget-boolean v0, Lcom/rrs/dravion/wireless/DravionWireless;->connectedFlag:Z

    return v0
.end method

.method public static writerReady(Landroid/content/Context;)Z
    .registers 1

    .line 283
    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->isPaired(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method
