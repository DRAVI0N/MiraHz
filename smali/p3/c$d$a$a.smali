.class public Lp3/c$d$a$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lp3/c$d$a;->d(IILjava/util/List;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Lp3/c$d$a;


# direct methods
.method public constructor <init>(Lp3/c$d$a;I)V
    .locals 0

    iput-object p1, p0, Lp3/c$d$a$a;->e:Lp3/c$d$a;

    iput p2, p0, Lp3/c$d$a$a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lp3/c$d$a$a;->e:Lp3/c$d$a;

    iget-object v0, v0, Lp3/c$d$a;->b:Lp3/c$n;

    iget v1, p0, Lp3/c$d$a$a;->d:I

    if-nez v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0, v2, v1}, Lp3/c$n;->b(ZI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lp3/c$d$a$a;->e:Lp3/c$d$a;

    iget-object p0, p0, Lp3/c$d$a;->c:Lp3/c$d;

    invoke-virtual {p0}, Lp3/c$d;->e()V

    return-void

    :catchall_0
    move-exception v0

    iget-object p0, p0, Lp3/c$d$a$a;->e:Lp3/c$d$a;

    iget-object p0, p0, Lp3/c$d$a;->c:Lp3/c$d;

    invoke-virtual {p0}, Lp3/c$d;->e()V

    throw v0
.end method
