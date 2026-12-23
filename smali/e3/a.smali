.class public final Le3/a;
.super Landroid/content/BroadcastReceiver;
.source ""


# instance fields
.field public final synthetic a:I

.field public final b:Lz3/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz3/l<",
            "Ljava/lang/Integer;",
            "Lq3/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lz3/l;I)V
    .locals 1

    iput p2, p0, Le3/a;->a:I

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Le3/a;->b:Lz3/l;

    return-void

    .line 2
    :cond_0
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Le3/a;->b:Lz3/l;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    iget v0, p0, Le3/a;->a:I

    const-string v1, "intent"

    const-string v2, "context"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p1, 0x64

    const-string v0, "level"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iget-object p0, p0, Le3/a;->b:Lz3/l;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 2
    :goto_0
    invoke-static {p1, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-static {p1, p2}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iget-object p0, p0, Le3/a;->b:Lz3/l;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
