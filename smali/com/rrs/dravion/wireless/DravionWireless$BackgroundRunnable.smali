.class final Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;
.super Ljava/lang/Object;
.source "DravionWireless.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rrs/dravion/wireless/DravionWireless;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BackgroundRunnable"
.end annotation


# instance fields
.field private final commands:[Ljava/lang/String;

.field private final ctx:Landroid/content/Context;

.field private final mode:I

.field private final port:I

.field private final root:Landroid/view/View;

.field private final text:Ljava/lang/String;


# direct methods
.method constructor <init>(ILandroid/content/Context;[Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;)V
    .registers 7

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 243
    iput p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->mode:I

    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->commands:[Ljava/lang/String;

    .line 244
    iput-object p4, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->text:Ljava/lang/String;

    iput p5, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->port:I

    iput-object p6, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->root:Landroid/view/View;

    .line 245
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 247
    iget v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->mode:I

    if-nez v0, :cond_b

    .line 248
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->commands:[Ljava/lang/String;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->runCommands([Ljava/lang/String;)I

    goto/16 :goto_77

    .line 249
    :cond_b
    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    .line 250
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->testConnection(Landroid/content/Context;)Ljava/lang/String;

    goto :goto_77

    .line 251
    :cond_14
    const/4 v1, 0x2

    if-ne v0, v1, :cond_36

    .line 252
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->text:Ljava/lang/String;

    iget v2, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->port:I

    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/wireless/DravionWireless;->pair(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 253
    if-nez v0, :cond_30

    .line 254
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->testConnection(Landroid/content/Context;)Ljava/lang/String;

    .line 255
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    const-string v1, "Wireless paired"

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_35

    .line 257
    :cond_30
    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/rrs/dravion/wireless/DravionWireless;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 259
    :goto_35
    goto :goto_77

    :cond_36
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4a

    .line 260
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->forget(Landroid/content/Context;)V

    .line 261
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_77

    .line 262
    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->refreshSettings(Landroid/app/Activity;)V

    goto :goto_77

    .line 264
    :cond_4a
    const/4 v1, 0x4

    if-ne v0, v1, :cond_55

    .line 265
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->refreshSettings(Landroid/app/Activity;)V

    goto :goto_77

    .line 266
    :cond_55
    const/4 v1, 0x5

    if-ne v0, v1, :cond_62

    .line 267
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->root:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->bindSettings(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_77

    .line 268
    :cond_62
    const/4 v1, 0x6

    if-ne v0, v1, :cond_6d

    .line 269
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->showDialog(Landroid/app/Activity;)V

    goto :goto_77

    .line 270
    :cond_6d
    const/4 v1, 0x7

    if-ne v0, v1, :cond_77

    .line 271
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$BackgroundRunnable;->text:Ljava/lang/String;

    # invokes: Lcom/rrs/dravion/wireless/DravionWireless;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/rrs/dravion/wireless/DravionWireless;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    .line 273
    :cond_77
    :goto_77
    return-void
.end method
