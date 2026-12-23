.class public Lp3/h;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lp3/i$a;


# instance fields
.field public final synthetic a:Lp3/c$d;


# direct methods
.method public constructor <init>(Lp3/c$d;)V
    .locals 0

    iput-object p1, p0, Lp3/h;->a:Lp3/c$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lp3/h;->a:Lp3/c$d;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lp3/h;->a:Lp3/c$d;

    .line 1
    iget-object v1, v1, Lp3/c$d;->I:Lp3/c$b;

    if-nez v1, :cond_0

    .line 2
    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lp3/h;->a:Lp3/c$d;

    .line 3
    iget-object v1, v1, Lp3/c$d;->I:Lp3/c$b;

    .line 4
    iget-object v1, v1, Lp3/c$b;->g:Ljava/lang/String;

    .line 5
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    move-object p1, v2

    goto :goto_0

    :cond_1
    if-lez v1, :cond_2

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_2
    :goto_0
    if-eqz p1, :cond_3

    iget-object v3, p0, Lp3/h;->a:Lp3/c$d;

    const/4 v4, 0x1

    invoke-static {v3, p1, v4}, Lp3/c$d;->a(Lp3/c$d;Ljava/lang/String;Z)V

    iget-object v3, p0, Lp3/h;->a:Lp3/c$d;

    .line 6
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    invoke-static {v3, p1, v2, v4}, Lp3/c$d;->b(Lp3/c$d;Ljava/lang/String;Ljava/lang/Object;Z)V

    iget-object v2, p0, Lp3/h;->a:Lp3/c$d;

    .line 8
    iget-object v3, v2, Lp3/c$d;->I:Lp3/c$b;

    .line 9
    iget-object v3, v3, Lp3/c$b;->e:Lp3/c$g;

    .line 10
    invoke-static {v2, p1, v3, v4}, Lp3/c$d;->b(Lp3/c$d;Ljava/lang/String;Ljava/lang/Object;Z)V

    iget-object v2, p0, Lp3/h;->a:Lp3/c$d;

    .line 11
    iget-object v3, v2, Lp3/c$d;->I:Lp3/c$b;

    .line 12
    iget-object v3, v3, Lp3/c$b;->f:Lp3/c$f;

    .line 13
    invoke-static {v2, p1, v3, v4}, Lp3/c$d;->b(Lp3/c$d;Ljava/lang/String;Ljava/lang/Object;Z)V

    :cond_3
    if-ltz v1, :cond_4

    iget-object p1, p0, Lp3/h;->a:Lp3/c$d;

    .line 14
    iget-object v1, p1, Lp3/c$d;->I:Lp3/c$b;

    .line 15
    iget-object v1, v1, Lp3/c$b;->g:Ljava/lang/String;

    .line 16
    iput-object v1, p1, Lp3/c$d;->H:Ljava/lang/String;

    .line 17
    iget-object p0, p0, Lp3/h;->a:Lp3/c$d;

    invoke-static {p0}, Lp3/c$d;->c(Lp3/c$d;)V

    :cond_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
