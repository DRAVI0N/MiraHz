.class public Lv/g;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lv/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lv/g$a;
    }
.end annotation


# instance fields
.field public a:Lv/d;

.field public b:Z

.field public c:Z

.field public d:Lv/q;

.field public e:Lv/g$a;

.field public f:I

.field public g:I

.field public h:I

.field public i:Lv/h;

.field public j:Z

.field public k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lv/d;",
            ">;"
        }
    .end annotation
.end field

.field public l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lv/g;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lv/q;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lv/g;->a:Lv/d;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lv/g;->b:Z

    iput-boolean v1, p0, Lv/g;->c:Z

    sget-object v2, Lv/g$a;->d:Lv/g$a;

    iput-object v2, p0, Lv/g;->e:Lv/g$a;

    const/4 v2, 0x1

    iput v2, p0, Lv/g;->h:I

    iput-object v0, p0, Lv/g;->i:Lv/h;

    iput-boolean v1, p0, Lv/g;->j:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lv/g;->k:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lv/g;->l:Ljava/util/List;

    iput-object p1, p0, Lv/g;->d:Lv/q;

    return-void
.end method


# virtual methods
.method public a(Lv/d;)V
    .locals 5

    iget-object p1, p0, Lv/g;->l:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/g;

    iget-boolean v0, v0, Lv/g;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lv/g;->c:Z

    iget-object v0, p0, Lv/g;->a:Lv/d;

    if-eqz v0, :cond_2

    invoke-interface {v0, p0}, Lv/d;->a(Lv/d;)V

    :cond_2
    iget-boolean v0, p0, Lv/g;->b:Z

    if-eqz v0, :cond_3

    iget-object p1, p0, Lv/g;->d:Lv/q;

    invoke-virtual {p1, p0}, Lv/q;->a(Lv/d;)V

    return-void

    :cond_3
    const/4 v0, 0x0

    const/4 v1, 0x0

    iget-object v2, p0, Lv/g;->l:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lv/g;

    instance-of v4, v3, Lv/h;

    if-eqz v4, :cond_4

    goto :goto_0

    :cond_4
    add-int/lit8 v1, v1, 0x1

    move-object v0, v3

    goto :goto_0

    :cond_5
    if-eqz v0, :cond_8

    if-ne v1, p1, :cond_8

    iget-boolean p1, v0, Lv/g;->j:Z

    if-eqz p1, :cond_8

    iget-object p1, p0, Lv/g;->i:Lv/h;

    if-eqz p1, :cond_7

    iget-boolean v1, p1, Lv/g;->j:Z

    if-eqz v1, :cond_6

    iget v1, p0, Lv/g;->h:I

    iget p1, p1, Lv/g;->g:I

    mul-int/2addr v1, p1

    iput v1, p0, Lv/g;->f:I

    goto :goto_1

    :cond_6
    return-void

    :cond_7
    :goto_1
    iget p1, v0, Lv/g;->g:I

    iget v0, p0, Lv/g;->f:I

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lv/g;->c(I)V

    :cond_8
    iget-object p1, p0, Lv/g;->a:Lv/d;

    if-eqz p1, :cond_9

    invoke-interface {p1, p0}, Lv/d;->a(Lv/d;)V

    :cond_9
    return-void
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, Lv/g;->l:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lv/g;->k:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv/g;->j:Z

    iput v0, p0, Lv/g;->g:I

    iput-boolean v0, p0, Lv/g;->c:Z

    iput-boolean v0, p0, Lv/g;->b:Z

    return-void
.end method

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

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lv/g;->d:Lv/q;

    iget-object v1, v1, Lv/q;->b:Lu/e;

    .line 1
    iget-object v1, v1, Lu/e;->i0:Ljava/lang/String;

    .line 2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lv/g;->e:Lv/g$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lv/g;->j:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lv/g;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "unresolved"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ") <t="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lv/g;->l:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":d="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lv/g;->k:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ">"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
