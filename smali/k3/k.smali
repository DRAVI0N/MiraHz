.class public final synthetic Lk3/k;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Lcom/rrs/dravion/views/TabActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/rrs/dravion/views/TabActivity;I)V
    .locals 0

    iput p2, p0, Lk3/k;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/k;->e:Lcom/rrs/dravion/views/TabActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget p1, p0, Lk3/k;->d:I

    const-string p2, "this$0"

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p0, p0, Lk3/k;->e:Lcom/rrs/dravion/views/TabActivity;

    sget p1, Lcom/rrs/dravion/views/TabActivity;->z:I

    .line 1
    invoke-static {p0, p2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/rrs/dravion/views/TabActivity;->v:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->x()Li3/a;

    move-result-object p0

    .line 2
    iget-object p1, p0, Li3/a;->e:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Li3/a;->d()V

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/rrs/dravion/views/TabActivity;->x:Lq3/a;

    invoke-interface {p1}, Lq3/a;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Li3/b;

    .line 4
    iget-object p2, p1, Li3/b;->d:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p1}, Li3/b;->c()V

    .line 5
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->x()Li3/a;

    move-result-object p0

    invoke-virtual {p0}, Li3/a;->d()V

    :goto_0
    return-void

    .line 6
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
