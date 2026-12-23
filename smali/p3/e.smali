.class public Lp3/e;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Z

.field public final synthetic g:Lp3/c$d;


# direct methods
.method public constructor <init>(Lp3/c$d;Ljava/lang/Object;Ljava/lang/String;Z)V
    .locals 0

    iput-object p1, p0, Lp3/e;->g:Lp3/c$d;

    iput-object p2, p0, Lp3/e;->d:Ljava/lang/Object;

    iput-object p3, p0, Lp3/e;->e:Ljava/lang/String;

    iput-boolean p4, p0, Lp3/e;->f:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lp3/e;->d:Ljava/lang/Object;

    instance-of v1, v0, Lp3/i$a;

    if-eqz v1, :cond_0

    check-cast v0, Lp3/i$a;

    iget-object v1, p0, Lp3/e;->e:Ljava/lang/String;

    invoke-interface {v0, v1}, Lp3/i$a;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    instance-of v1, v0, Lp3/c$i;

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lp3/e;->f:Z

    if-nez v1, :cond_1

    check-cast v0, Lp3/c$i;

    iget-object v1, p0, Lp3/e;->e:Ljava/lang/String;

    invoke-interface {v0, v1}, Lp3/c$i;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    instance-of v1, v0, Lp3/c$h;

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lp3/e;->f:Z

    if-eqz v1, :cond_2

    check-cast v0, Lp3/c$h;

    iget-object v1, p0, Lp3/e;->e:Ljava/lang/String;

    invoke-interface {v0, v1}, Lp3/c$h;->b(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_0
    iget-object p0, p0, Lp3/e;->g:Lp3/c$d;

    invoke-virtual {p0}, Lp3/c$d;->e()V

    return-void

    :catchall_0
    move-exception v0

    iget-object p0, p0, Lp3/e;->g:Lp3/c$d;

    invoke-virtual {p0}, Lp3/c$d;->e()V

    throw v0
.end method
