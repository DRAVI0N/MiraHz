.class public Landroidx/lifecycle/h;
.super Lz0/c;
.source ""


# instance fields
.field public final synthetic this$0:Landroidx/lifecycle/g;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/g;)V
    .locals 0

    iput-object p1, p0, Landroidx/lifecycle/h;->this$0:Landroidx/lifecycle/g;

    invoke-direct {p0}, Lz0/c;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 2

    iget-object p0, p0, Landroidx/lifecycle/h;->this$0:Landroidx/lifecycle/g;

    .line 1
    iget p1, p0, Landroidx/lifecycle/g;->e:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Landroidx/lifecycle/g;->e:I

    if-nez p1, :cond_0

    iget-object p1, p0, Landroidx/lifecycle/g;->h:Landroid/os/Handler;

    iget-object p0, p0, Landroidx/lifecycle/g;->j:Ljava/lang/Runnable;

    const-wide/16 v0, 0x2bc

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onActivityPreCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    new-instance p2, Landroidx/lifecycle/h$a;

    invoke-direct {p2, p0}, Landroidx/lifecycle/h$a;-><init>(Landroidx/lifecycle/h;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 2

    iget-object p0, p0, Landroidx/lifecycle/h;->this$0:Landroidx/lifecycle/g;

    .line 1
    iget p1, p0, Landroidx/lifecycle/g;->d:I

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    iput p1, p0, Landroidx/lifecycle/g;->d:I

    if-nez p1, :cond_0

    .line 2
    iget-boolean p1, p0, Landroidx/lifecycle/g;->f:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Landroidx/lifecycle/g;->i:Landroidx/lifecycle/e;

    sget-object v1, Landroidx/lifecycle/c$b;->ON_STOP:Landroidx/lifecycle/c$b;

    invoke-virtual {p1, v1}, Landroidx/lifecycle/e;->d(Landroidx/lifecycle/c$b;)V

    iput-boolean v0, p0, Landroidx/lifecycle/g;->g:Z

    :cond_0
    return-void
.end method
