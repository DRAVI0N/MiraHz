.class Lcom/rrs/dravion/wireless/DravionWireless$4;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2172
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$4;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$4;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2174
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$4;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$4;->val$text:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V

    .line 2175
    return-void
.end method
