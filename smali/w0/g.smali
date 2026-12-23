.class public final synthetic Lw0/g;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroidx/savedstate/a$b;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lw0/i;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lw0/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw0/g;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lw0/q;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lw0/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw0/g;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()Landroid/os/Bundle;
    .locals 2

    iget v0, p0, Lw0/g;->a:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lw0/g;->b:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Lw0/i;

    .line 1
    :cond_0
    invoke-virtual {v0}, Lw0/i;->o()Lw0/q;

    move-result-object p0

    sget-object v1, Landroidx/lifecycle/c$c;->f:Landroidx/lifecycle/c$c;

    invoke-static {p0, v1}, Lw0/i;->p(Lw0/q;Landroidx/lifecycle/c$c;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 2
    iget-object p0, v0, Lw0/i;->m:Landroidx/lifecycle/e;

    sget-object v0, Landroidx/lifecycle/c$b;->ON_STOP:Landroidx/lifecycle/c$b;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    return-object p0

    .line 3
    :goto_0
    iget-object p0, p0, Lw0/g;->b:Ljava/lang/Object;

    check-cast p0, Lw0/q;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p0}, Lw0/q;->X()Landroid/os/Parcelable;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v1, "android:support:fragments"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    :cond_1
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
