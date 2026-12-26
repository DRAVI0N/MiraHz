.class final Lcom/rrs/dravion/ui/DravionBootStart$Recheck;
.super Ljava/lang/Object;
.source "DravionBootStart.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/ui/DravionBootStart;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Recheck"
.end annotation


# instance fields
.field private final attempt:I

.field private final ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionBootStart$Recheck;->ctx:Landroid/content/Context;

    iput p2, p0, Lcom/rrs/dravion/ui/DravionBootStart$Recheck;->attempt:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 96
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionBootStart$Recheck;->ctx:Landroid/content/Context;

    iget v1, p0, Lcom/rrs/dravion/ui/DravionBootStart$Recheck;->attempt:I

    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionBootStart;->bootSelfCheck(Landroid/content/Context;I)V

    return-void
.end method
