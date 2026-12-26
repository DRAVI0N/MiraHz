.class final Lcom/rrs/dravion/wireless/DravionWireless$Pt;
.super Ljava/lang/Object;
.source "DravionWireless.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/wireless/DravionWireless;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pt"
.end annotation


# instance fields
.field final x:Ljava/math/BigInteger;

.field final y:Ljava/math/BigInteger;


# direct methods
.method constructor <init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V
    .registers 3

    .line 712
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->x:Ljava/math/BigInteger;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$Pt;->y:Ljava/math/BigInteger;

    return-void
.end method
