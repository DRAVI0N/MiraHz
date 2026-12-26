.class final Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;
.super Ljava/lang/Object;
.source "DravionWireless.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/wireless/DravionWireless;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ShellResult"
.end annotation


# instance fields
.field rc:I

.field stderr:Ljava/lang/String;

.field stdout:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1754
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1755
    const/4 v0, -0x1

    iput v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->rc:I

    .line 1756
    const-string v0, ""

    iput-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stdout:Ljava/lang/String;

    .line 1757
    iput-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;->stderr:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/rrs/dravion/wireless/DravionWireless$1;)V
    .registers 2

    .line 1754
    invoke-direct {p0}, Lcom/rrs/dravion/wireless/DravionWireless$ShellResult;-><init>()V

    return-void
.end method
