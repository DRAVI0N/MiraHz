.class public final synthetic Lf3/a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/rrs/dravion/services/ForegroundDetectorService;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lf3/a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf3/a;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lh3/d;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lf3/a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf3/a;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 5

    iget v0, p0, Lf3/a;->a:I

    const/4 v1, 0x1

    const-string v2, "this$0"

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    iget-object p0, p0, Lf3/a;->b:Ljava/lang/Object;

    check-cast p0, Lcom/rrs/dravion/services/ForegroundDetectorService;

    sget v0, Lcom/rrs/dravion/services/ForegroundDetectorService;->v:I

    .line 1
    invoke-static {p0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f10002b

    invoke-virtual {p0, v0}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->a()V

    goto/16 :goto_2

    :cond_0
    const v0, 0x7f10002c

    invoke-virtual {p0, v0}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v0}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "0"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lx/d;->b(Ljava/lang/Object;)V

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->l:I

    iget p1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->n:I

    invoke-virtual {p0, p1}, Lcom/rrs/dravion/services/ForegroundDetectorService;->c(I)V

    goto/16 :goto_2

    :cond_1
    const v0, 0x7f100076

    invoke-virtual {p0, v0}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    const v0, 0x7f1000b1

    invoke-virtual {p0, v0}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/rrs/dravion/services/ForegroundDetectorService;->b()V

    goto :goto_2

    :cond_3
    const v0, 0x7f1000db

    invoke-virtual {p0, v0}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "refreshRateSwitcher"

    const/4 v4, 0x0

    if-eqz v2, :cond_6

    invoke-virtual {p0, v0}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_1

    :cond_4
    move v1, v0

    :goto_1
    iput-boolean v1, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->q:Z

    iget-object p0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->s:Lh3/d;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lh3/d;->j()Lz3/l;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_5
    invoke-static {v3}, Lx/d;->g(Ljava/lang/String;)V

    throw v4

    :cond_6
    const p1, 0x7f1000b4

    invoke-virtual {p0, p1}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p0, p0, Lcom/rrs/dravion/services/ForegroundDetectorService;->s:Lh3/d;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lh3/d;->m()V

    goto :goto_2

    :cond_7
    invoke-static {v3}, Lx/d;->g(Ljava/lang/String;)V

    throw v4

    :cond_8
    :goto_2
    return-void

    .line 2
    :goto_3
    iget-object p0, p0, Lf3/a;->b:Ljava/lang/Object;

    check-cast p0, Lh3/d;

    .line 3
    invoke-static {p0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lh3/d;->a:Landroid/content/Context;

    const v2, 0x7f1000ce

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lh3/d;->j:Z

    :cond_9
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
