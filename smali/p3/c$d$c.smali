.class public Lp3/c$d$c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lp3/c$d;->j(Lp3/c$b;ILjava/util/List;Ljava/util/List;Ljava/io/InputStream;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Ljava/io/InputStream;

.field public final synthetic e:Lp3/c$b;

.field public final synthetic f:I

.field public final synthetic g:Ljava/util/List;

.field public final synthetic h:Ljava/util/List;

.field public final synthetic i:Lp3/c$d;


# direct methods
.method public constructor <init>(Lp3/c$d;Ljava/io/InputStream;Lp3/c$b;ILjava/util/List;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lp3/c$d$c;->i:Lp3/c$d;

    iput-object p2, p0, Lp3/c$d$c;->d:Ljava/io/InputStream;

    iput-object p3, p0, Lp3/c$d$c;->e:Lp3/c$b;

    iput p4, p0, Lp3/c$d$c;->f:I

    iput-object p5, p0, Lp3/c$d$c;->g:Ljava/util/List;

    iput-object p6, p0, Lp3/c$d$c;->h:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lp3/c$d$c;->d:Ljava/io/InputStream;

    if-nez v0, :cond_6

    iget-object v0, p0, Lp3/c$d$c;->e:Lp3/c$b;

    .line 1
    iget-object v1, v0, Lp3/c$b;->c:Lp3/c$k;

    if-eqz v1, :cond_1

    .line 2
    iget v0, v0, Lp3/c$b;->b:I

    .line 3
    iget v2, p0, Lp3/c$d$c;->f:I

    iget-object v3, p0, Lp3/c$d$c;->g:Ljava/util/List;

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lp3/c$d$c;->i:Lp3/c$d;

    .line 4
    iget-object v3, v3, Lp3/c$d;->E:Ljava/util/List;

    .line 5
    :goto_0
    invoke-interface {v1, v0, v2, v3}, Lp3/c$k;->a(IILjava/util/List;)V

    :cond_1
    iget-object v0, p0, Lp3/c$d$c;->e:Lp3/c$b;

    .line 6
    iget-object v1, v0, Lp3/c$b;->d:Lp3/c$j;

    if-eqz v1, :cond_4

    .line 7
    iget v0, v0, Lp3/c$b;->b:I

    .line 8
    iget v2, p0, Lp3/c$d$c;->f:I

    iget-object v3, p0, Lp3/c$d$c;->g:Ljava/util/List;

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    iget-object v3, p0, Lp3/c$d$c;->i:Lp3/c$d;

    .line 9
    iget-object v3, v3, Lp3/c$d;->E:Ljava/util/List;

    .line 10
    :goto_1
    iget-object v4, p0, Lp3/c$d$c;->h:Ljava/util/List;

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    iget-object v4, p0, Lp3/c$d$c;->i:Lp3/c$d;

    .line 11
    iget-object v4, v4, Lp3/c$d;->E:Ljava/util/List;

    .line 12
    :goto_2
    invoke-interface {v1, v0, v2, v3, v4}, Lp3/c$j;->d(IILjava/util/List;Ljava/util/List;)V

    :cond_4
    iget-object v0, p0, Lp3/c$d$c;->e:Lp3/c$b;

    .line 13
    iget-object v1, v0, Lp3/c$b;->e:Lp3/c$g;

    if-eqz v1, :cond_5

    .line 14
    iget v0, v0, Lp3/c$b;->b:I

    .line 15
    iget v2, p0, Lp3/c$d$c;->f:I

    invoke-interface {v1, v0, v2}, Lp3/c$l;->c(II)V

    :cond_5
    iget-object v0, p0, Lp3/c$d$c;->e:Lp3/c$b;

    .line 16
    iget-object v1, v0, Lp3/c$b;->f:Lp3/c$f;

    if-eqz v1, :cond_7

    .line 17
    iget v0, v0, Lp3/c$b;->b:I

    .line 18
    iget v2, p0, Lp3/c$d$c;->f:I

    invoke-interface {v1, v0, v2}, Lp3/c$l;->c(II)V

    goto :goto_3

    :cond_6
    iget-object v1, p0, Lp3/c$d$c;->e:Lp3/c$b;

    .line 19
    iget-object v1, v1, Lp3/c$b;->f:Lp3/c$f;

    if-eqz v1, :cond_7

    .line 20
    invoke-interface {v1, v0}, Lp3/c$e;->a(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    :goto_3
    iget-object p0, p0, Lp3/c$d$c;->i:Lp3/c$d;

    invoke-virtual {p0}, Lp3/c$d;->e()V

    return-void

    :catchall_0
    move-exception v0

    iget-object p0, p0, Lp3/c$d$c;->i:Lp3/c$d;

    invoke-virtual {p0}, Lp3/c$d;->e()V

    throw v0
.end method
