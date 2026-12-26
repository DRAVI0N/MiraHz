.class final Lcom/rrs/dravion/wireless/DravionWireless$Msg;
.super Ljava/lang/Object;
.source "DravionWireless.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/wireless/DravionWireless;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Msg"
.end annotation


# instance fields
.field arg0:I

.field arg1:I

.field command:I

.field data:[B


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1117
    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$Msg;->data:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/rrs/dravion/wireless/DravionWireless$1;)V
    .registers 2

    .line 1115
    invoke-direct {p0}, Lcom/rrs/dravion/wireless/DravionWireless$Msg;-><init>()V

    return-void
.end method
