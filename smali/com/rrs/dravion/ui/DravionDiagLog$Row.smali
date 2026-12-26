.class final Lcom/rrs/dravion/ui/DravionDiagLog$Row;
.super Ljava/lang/Object;
.source "DravionDiagLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/ui/DravionDiagLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field level:I

.field msg:Ljava/lang/String;

.field raw:Ljava/lang/String;

.field tag:Ljava/lang/String;

.field time:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    const-string v0, ""

    iput-object v0, p0, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->time:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/rrs/dravion/ui/DravionDiagLog$1;)V
    .registers 2

    .line 95
    invoke-direct {p0}, Lcom/rrs/dravion/ui/DravionDiagLog$Row;-><init>()V

    return-void
.end method
