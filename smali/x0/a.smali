.class public final synthetic Lx0/a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lc3/d;Landroid/graphics/Bitmap;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lx0/a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx0/a;->e:Ljava/lang/Object;

    iput-object p2, p0, Lx0/a;->f:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lx0/h;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lx0/a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx0/a;->e:Ljava/lang/Object;

    iput-object p2, p0, Lx0/a;->f:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lx0/b$c;Lx0/h;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lx0/a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx0/a;->e:Ljava/lang/Object;

    iput-object p2, p0, Lx0/a;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget v0, p0, Lx0/a;->d:I

    const-string v1, "$violation"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lx0/a;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object p0, p0, Lx0/a;->f:Ljava/lang/Object;

    check-cast p0, Lx0/h;

    .line 1
    invoke-static {p0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "Policy violation with PENALTY_DEATH in "

    invoke-static {v1, v0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentStrictMode"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    throw p0

    .line 2
    :pswitch_1
    iget-object v0, p0, Lx0/a;->e:Ljava/lang/Object;

    check-cast v0, Lx0/b$c;

    iget-object p0, p0, Lx0/a;->f:Ljava/lang/Object;

    check-cast p0, Lx0/h;

    const-string v2, "$policy"

    .line 3
    invoke-static {v0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    iget-object v0, v0, Lx0/b$c;->b:Lx0/b$b;

    .line 5
    invoke-interface {v0, p0}, Lx0/b$b;->a(Lx0/h;)V

    return-void

    .line 6
    :goto_0
    iget-object v0, p0, Lx0/a;->e:Ljava/lang/Object;

    check-cast v0, Lc3/d;

    iget-object p0, p0, Lx0/a;->f:Ljava/lang/Object;

    check-cast p0, Landroid/graphics/Bitmap;

    const-string v1, "$binding"

    .line 7
    invoke-static {v0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$bitmap"

    invoke-static {p0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lc3/d;->b:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
