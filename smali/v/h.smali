.class public Lv/h;
.super Lv/g;
.source ""


# instance fields
.field public m:I


# direct methods
.method public constructor <init>(Lv/q;)V
    .locals 0

    invoke-direct {p0, p1}, Lv/g;-><init>(Lv/q;)V

    instance-of p1, p1, Lv/m;

    if-eqz p1, :cond_0

    sget-object p1, Lv/g$a;->e:Lv/g$a;

    goto :goto_0

    :cond_0
    sget-object p1, Lv/g$a;->f:Lv/g$a;

    :goto_0
    iput-object p1, p0, Lv/g;->e:Lv/g$a;

    return-void
.end method


# virtual methods
.method public c(I)V
    .locals 1

    iget-boolean v0, p0, Lv/g;->j:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lv/g;->j:Z

    iput p1, p0, Lv/g;->g:I

    iget-object p0, p0, Lv/g;->k:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv/d;

    invoke-interface {p1, p1}, Lv/d;->a(Lv/d;)V

    goto :goto_0

    :cond_1
    return-void
.end method
