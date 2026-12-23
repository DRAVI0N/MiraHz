.class public Lp3/g;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lp3/i$a;


# instance fields
.field public final synthetic a:Lp3/c$d;


# direct methods
.method public constructor <init>(Lp3/c$d;)V
    .locals 0

    iput-object p1, p0, Lp3/g;->a:Lp3/c$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lp3/g;->a:Lp3/c$d;

    .line 1
    iget-object v0, v0, Lp3/c$d;->I:Lp3/c$b;

    if-eqz v0, :cond_1

    .line 2
    iget-object v0, v0, Lp3/c$b;->f:Lp3/c$f;

    if-eqz v0, :cond_1

    const-string v0, "inputstream"

    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lp3/g;->a:Lp3/c$d;

    .line 4
    iget-object p0, p0, Lp3/c$d;->m:Lp3/i;

    if-eqz p0, :cond_0

    .line 5
    invoke-virtual {p0}, Lp3/i;->b()V

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lp3/g;->a:Lp3/c$d;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lp3/g;->a:Lp3/c$d;

    .line 6
    iget-object v1, v1, Lp3/c$d;->I:Lp3/c$b;

    if-nez v1, :cond_2

    .line 7
    monitor-exit v0

    return-void

    :cond_2
    iget-object v1, p0, Lp3/g;->a:Lp3/c$d;

    .line 8
    iget-object v1, v1, Lp3/c$d;->I:Lp3/c$b;

    .line 9
    iget-object v1, v1, Lp3/c$b;->g:Ljava/lang/String;

    .line 10
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_3

    move-object v1, p1

    move-object p1, v2

    goto :goto_0

    :cond_3
    if-lez v1, :cond_4

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    move-object v1, p1

    move-object p1, v4

    goto :goto_0

    :cond_4
    move-object v1, v2

    :goto_0
    if-eqz p1, :cond_5

    iget-object v4, p0, Lp3/g;->a:Lp3/c$d;

    invoke-static {v4, p1, v3}, Lp3/c$d;->a(Lp3/c$d;Ljava/lang/String;Z)V

    iget-object v4, p0, Lp3/g;->a:Lp3/c$d;

    .line 11
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    invoke-static {v4, p1, v2, v3}, Lp3/c$d;->b(Lp3/c$d;Ljava/lang/String;Ljava/lang/Object;Z)V

    iget-object v2, p0, Lp3/g;->a:Lp3/c$d;

    .line 13
    iget-object v4, v2, Lp3/c$d;->I:Lp3/c$b;

    .line 14
    iget-object v4, v4, Lp3/c$b;->e:Lp3/c$g;

    .line 15
    invoke-static {v2, p1, v4, v3}, Lp3/c$d;->b(Lp3/c$d;Ljava/lang/String;Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    if-eqz v1, :cond_6

    :try_start_1
    iget-object p1, p0, Lp3/g;->a:Lp3/c$d;

    .line 16
    iget-object v2, p1, Lp3/c$d;->I:Lp3/c$b;

    .line 17
    iget-object v2, v2, Lp3/c$b;->g:Ljava/lang/String;

    .line 18
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xa

    invoke-static {v1, v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 19
    iput v1, p1, Lp3/c$d;->F:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 20
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    iget-object p1, p0, Lp3/g;->a:Lp3/c$d;

    .line 21
    iget-object v1, p1, Lp3/c$d;->I:Lp3/c$b;

    .line 22
    iget-object v1, v1, Lp3/c$b;->g:Ljava/lang/String;

    .line 23
    iput-object v1, p1, Lp3/c$d;->G:Ljava/lang/String;

    .line 24
    iget-object p0, p0, Lp3/g;->a:Lp3/c$d;

    invoke-static {p0}, Lp3/c$d;->c(Lp3/c$d;)V

    :cond_6
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method
