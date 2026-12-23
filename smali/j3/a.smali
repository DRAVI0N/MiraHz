.class public final Lj3/a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lz0/q$b;


# instance fields
.field public final synthetic a:I

.field public final b:Landroid/app/Application;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/app/Application;Ljava/lang/Integer;I)V
    .locals 0

    const/4 p2, 0x0

    iput p2, p0, Lj3/a;->a:I

    const/4 p3, 0x0

    .line 1
    iput p2, p0, Lj3/a;->a:I

    const-string p2, "application"

    .line 2
    invoke-static {p1, p2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj3/a;->b:Landroid/app/Application;

    iput-object p3, p0, Lj3/a;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Class;)Lz0/o;
    .locals 3

    iget v0, p0, Lj3/a;->a:I

    const-string v1, "Unknown ViewModel class"

    const-string v2, "modelClass"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v0, Li3/a;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Li3/a;

    iget-object v0, p0, Lj3/a;->b:Landroid/app/Application;

    iget-object p0, p0, Lj3/a;->c:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-direct {p1, v0, p0}, Li3/a;-><init>(Landroid/app/Application;Ljava/lang/Integer;)V

    return-object p1

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2
    :goto_0
    invoke-static {p1, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v0, Li3/c;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Li3/c;

    iget-object v0, p0, Lj3/a;->b:Landroid/app/Application;

    iget-object p0, p0, Lj3/a;->c:Ljava/lang/Object;

    check-cast p0, Ld3/b;

    invoke-direct {p1, v0, p0}, Li3/c;-><init>(Landroid/app/Application;Ld3/b;)V

    return-object p1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
