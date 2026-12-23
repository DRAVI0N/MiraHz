.class public Lp3/c$d$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lp3/c$j;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lp3/c$d;-><init>(Lp3/c$a;Lp3/c$n;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lp3/c$a;

.field public final synthetic b:Lp3/c$n;

.field public final synthetic c:Lp3/c$d;


# direct methods
.method public constructor <init>(Lp3/c$d;Lp3/c$a;Lp3/c$n;)V
    .locals 0

    iput-object p1, p0, Lp3/c$d$a;->c:Lp3/c$d;

    iput-object p2, p0, Lp3/c$d$a;->a:Lp3/c$a;

    iput-object p3, p0, Lp3/c$d$a;->b:Lp3/c$n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public d(IILjava/util/List;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 p1, 0x1

    const/4 p4, 0x0

    if-nez p2, :cond_6

    iget-object v0, p0, Lp3/c$d$a;->c:Lp3/c$d;

    .line 1
    iget-object v0, v0, Lp3/c$d;->e:Ljava/lang/String;

    .line 2
    invoke-static {v0}, Lp3/c$q;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez p3, :cond_0

    goto :goto_1

    .line 3
    :cond_0
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    move v1, p4

    :cond_1
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "uid="

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    if-eqz v0, :cond_3

    const-string p3, "uid=0"

    invoke-virtual {v2, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    move v1, p4

    goto :goto_3

    :cond_3
    :goto_2
    move v1, p1

    goto :goto_3

    :cond_4
    const-string v3, "-BOC-"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v1, p1

    goto :goto_0

    :cond_5
    :goto_3
    if-nez v1, :cond_6

    const/4 p2, -0x4

    .line 4
    iget-object p3, p0, Lp3/c$d$a;->c:Lp3/c$d;

    .line 5
    iput-boolean p1, p3, Lp3/c$d;->v:Z

    .line 6
    iget-object p3, p0, Lp3/c$d$a;->c:Lp3/c$d;

    .line 7
    invoke-virtual {p3, p4}, Lp3/c$d;->d(Z)V

    .line 8
    :cond_6
    iget-object p3, p0, Lp3/c$d$a;->c:Lp3/c$d;

    iget-object v0, p0, Lp3/c$d$a;->a:Lp3/c$a;

    .line 9
    iget v0, v0, Lp3/c$a;->h:I

    .line 10
    iput v0, p3, Lp3/c$d;->j:I

    .line 11
    iget-object v0, p0, Lp3/c$d$a;->b:Lp3/c$n;

    if-eqz v0, :cond_9

    iget-object v1, p3, Lp3/c$d;->d:Landroid/os/Handler;

    if-eqz v1, :cond_7

    invoke-virtual {p3}, Lp3/c$d;->m()V

    iget-object p1, p0, Lp3/c$d$a;->c:Lp3/c$d;

    iget-object p1, p1, Lp3/c$d;->d:Landroid/os/Handler;

    new-instance p3, Lp3/c$d$a$a;

    invoke-direct {p3, p0, p2}, Lp3/c$d$a$a;-><init>(Lp3/c$d$a;I)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    :cond_7
    if-nez p2, :cond_8

    goto :goto_4

    :cond_8
    move p1, p4

    :goto_4
    invoke-interface {v0, p1, p2}, Lp3/c$n;->b(ZI)V

    :cond_9
    :goto_5
    return-void
.end method
