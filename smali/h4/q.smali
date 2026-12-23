.class public abstract Lh4/q;
.super Lt3/a;
.source ""

# interfaces
.implements Lt3/e;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lh4/q$a;
    }
.end annotation


# static fields
.field public static final d:Lh4/q$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lh4/q$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lh4/q$a;-><init>(Le2/f;)V

    sput-object v0, Lh4/q;->d:Lh4/q$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Lt3/e$a;->d:Lt3/e$a;

    invoke-direct {p0, v0}, Lt3/a;-><init>(Lt3/f$c;)V

    return-void
.end method


# virtual methods
.method public final e(Lt3/d;)Lt3/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lt3/d<",
            "-TT;>;)",
            "Lt3/d<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lj4/d;

    invoke-direct {v0, p0, p1}, Lj4/d;-><init>(Lh4/q;Lt3/d;)V

    return-object v0
.end method

.method public get(Lt3/f$c;)Lt3/f$b;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lt3/f$b;",
            ">(",
            "Lt3/f$c<",
            "TE;>;)TE;"
        }
    .end annotation

    const-string v0, "this"

    .line 1
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v1, p1, Lt3/b;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast p1, Lt3/b;

    invoke-interface {p0}, Lt3/f$b;->getKey()Lt3/f$c;

    move-result-object v1

    .line 2
    invoke-static {v1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    if-eq v1, p1, :cond_1

    iget-object v0, p1, Lt3/b;->e:Lt3/f$c;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_4

    const-string v0, "element"

    .line 3
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lt3/b;->d:Lz3/l;

    invoke-interface {p1, p0}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lt3/f$b;

    .line 4
    instance-of p1, p0, Lt3/f$b;

    if-eqz p1, :cond_4

    :goto_2
    move-object v2, p0

    goto :goto_3

    :cond_2
    sget-object v0, Lt3/e$a;->d:Lt3/e$a;

    if-ne v0, p1, :cond_3

    goto :goto_2

    :cond_3
    move-object p0, v2

    goto :goto_2

    :cond_4
    :goto_3
    return-object v2
.end method

.method public i(Lt3/d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt3/d<",
            "*>;)V"
        }
    .end annotation

    check-cast p1, Lj4/d;

    invoke-virtual {p1}, Lj4/d;->i()V

    return-void
.end method

.method public abstract k(Lt3/f;Ljava/lang/Runnable;)V
.end method

.method public m(Lt3/f;)Z
    .locals 0

    instance-of p0, p0, Lh4/x0;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public minusKey(Lt3/f$c;)Lt3/f;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt3/f$c<",
            "*>;)",
            "Lt3/f;"
        }
    .end annotation

    const-string v0, "this"

    .line 1
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v1, p1, Lt3/b;

    if-eqz v1, :cond_2

    check-cast p1, Lt3/b;

    invoke-interface {p0}, Lt3/f$b;->getKey()Lt3/f$c;

    move-result-object v1

    .line 2
    invoke-static {v1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    if-eq v1, p1, :cond_1

    iget-object v0, p1, Lt3/b;->e:Lt3/f$c;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_3

    const-string v0, "element"

    .line 3
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lt3/b;->d:Lz3/l;

    invoke-interface {p1, p0}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/f$b;

    if-eqz p1, :cond_3

    .line 4
    :goto_2
    sget-object p0, Lt3/g;->d:Lt3/g;

    goto :goto_3

    :cond_2
    sget-object v0, Lt3/e$a;->d:Lt3/e$a;

    if-ne v0, p1, :cond_3

    goto :goto_2

    :cond_3
    :goto_3
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Le2/f;->f(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
