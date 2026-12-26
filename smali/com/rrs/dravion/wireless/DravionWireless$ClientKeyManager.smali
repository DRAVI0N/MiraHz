.class final Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Ljavax/net/ssl/X509KeyManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/wireless/DravionWireless;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ClientKeyManager"
.end annotation


# instance fields
.field private final cert:Ljava/security/cert/X509Certificate;

.field private final ctx:Landroid/content/Context;

.field private final kp:Ljava/security/KeyPair;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/security/KeyPair;Ljava/security/cert/X509Certificate;)V
    .registers 4

    .line 473
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 474
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;->kp:Ljava/security/KeyPair;

    iput-object p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;->cert:Ljava/security/cert/X509Certificate;

    .line 475
    return-void
.end method


# virtual methods
.method public chooseClientAlias([Ljava/lang/String;[Ljava/security/Principal;Ljava/net/Socket;)Ljava/lang/String;
    .registers 4

    .line 481
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;->ctx:Landroid/content/Context;

    const-string p2, "Wireless TLS: presenting client certificate"

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/rrs/dravion/wireless/DravionWireless;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    .line 482
    const-string p1, "adb"

    return-object p1
.end method

.method public chooseServerAlias(Ljava/lang/String;[Ljava/security/Principal;Ljava/net/Socket;)Ljava/lang/String;
    .registers 4

    .line 489
    const/4 p1, 0x0

    return-object p1
.end method

.method public getCertificateChain(Ljava/lang/String;)[Ljava/security/cert/X509Certificate;
    .registers 2

    .line 492
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;->cert:Ljava/security/cert/X509Certificate;

    filled-new-array {p1}, [Ljava/security/cert/X509Certificate;

    move-result-object p1

    return-object p1
.end method

.method public getClientAliases(Ljava/lang/String;[Ljava/security/Principal;)[Ljava/lang/String;
    .registers 3

    .line 477
    const-string p1, "adb"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getPrivateKey(Ljava/lang/String;)Ljava/security/PrivateKey;
    .registers 2

    .line 495
    iget-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$ClientKeyManager;->kp:Ljava/security/KeyPair;

    invoke-virtual {p1}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object p1

    return-object p1
.end method

.method public getServerAliases(Ljava/lang/String;[Ljava/security/Principal;)[Ljava/lang/String;
    .registers 3

    .line 485
    const/4 p1, 0x0

    return-object p1
.end method
