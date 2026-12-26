.class Lcom/rrs/dravion/wireless/DravionWireless$3$1;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/wireless/DravionWireless$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rrs/dravion/wireless/DravionWireless$3;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/wireless/DravionWireless$3;)V
    .registers 2

    .line 2030
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$3$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 2031
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$3$1;->this$0:Lcom/rrs/dravion/wireless/DravionWireless$3;

    iget-object v0, v0, Lcom/rrs/dravion/wireless/DravionWireless$3;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->testConnection(Landroid/content/Context;)Ljava/lang/String;

    return-void
.end method
