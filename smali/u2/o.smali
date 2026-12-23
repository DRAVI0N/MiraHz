.class public final Lu2/o;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lu2/o$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lr2/x<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final a:Lr2/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/t<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lr2/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/l<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final c:Lr2/h;

.field public final d:Ly2/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ly2/a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final e:Lu2/o$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lu2/o<",
            "TT;>.b;"
        }
    .end annotation
.end field

.field public f:Lr2/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/x<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lr2/t;Lr2/l;Lr2/h;Ly2/a;Lr2/y;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lr2/t<",
            "TT;>;",
            "Lr2/l<",
            "TT;>;",
            "Lr2/h;",
            "Ly2/a<",
            "TT;>;",
            "Lr2/y;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Lr2/x;-><init>()V

    new-instance p5, Lu2/o$b;

    const/4 v0, 0x0

    invoke-direct {p5, p0, v0}, Lu2/o$b;-><init>(Lu2/o;Lu2/o$a;)V

    iput-object p5, p0, Lu2/o;->e:Lu2/o$b;

    iput-object p1, p0, Lu2/o;->a:Lr2/t;

    iput-object p2, p0, Lu2/o;->b:Lr2/l;

    iput-object p3, p0, Lu2/o;->c:Lr2/h;

    iput-object p4, p0, Lu2/o;->d:Ly2/a;

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz2/a;",
            ")TT;"
        }
    .end annotation

    iget-object v0, p0, Lu2/o;->b:Lr2/l;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1
    iget-object v0, p0, Lu2/o;->f:Lr2/x;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lu2/o;->c:Lr2/h;

    iget-object v2, p0, Lu2/o;->d:Ly2/a;

    invoke-virtual {v0, v1, v2}, Lr2/h;->c(Lr2/y;Ly2/a;)Lr2/x;

    move-result-object v0

    iput-object v0, p0, Lu2/o;->f:Lr2/x;

    .line 2
    :goto_0
    invoke-virtual {v0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 3
    :try_start_0
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Lz2/d; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    sget-object v3, Lu2/q;->A:Lr2/x;

    check-cast v3, Lu2/q$s;

    .line 4
    invoke-virtual {v3, p1}, Lu2/q$s;->c(Lz2/a;)Lr2/m;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lz2/d; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p0

    .line 5
    new-instance p1, Lr2/n;

    invoke-direct {p1, p0, v2}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p1

    :catch_2
    move-exception p0

    new-instance p1, Lr2/n;

    invoke-direct {p1, p0, v0}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p1

    :catch_3
    move-exception p0

    new-instance p1, Lr2/n;

    invoke-direct {p1, p0, v2}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p1

    :catch_4
    move-exception p1

    move v0, v2

    :goto_1
    if-eqz v0, :cond_3

    sget-object p1, Lr2/o;->a:Lr2/o;

    .line 6
    :goto_2
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    instance-of v0, p1, Lr2/o;

    if-eqz v0, :cond_2

    return-object v1

    .line 8
    :cond_2
    iget-object v0, p0, Lu2/o;->b:Lr2/l;

    iget-object v1, p0, Lu2/o;->d:Ly2/a;

    .line 9
    iget-object v1, v1, Ly2/a;->b:Ljava/lang/reflect/Type;

    .line 10
    iget-object p0, p0, Lu2/o;->e:Lu2/o$b;

    invoke-interface {v0, p1, v1, p0}, Lr2/l;->a(Lr2/m;Ljava/lang/reflect/Type;Lr2/k;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 11
    :cond_3
    new-instance p0, Lr2/n;

    invoke-direct {p0, p1, v2}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz2/c;",
            "TT;)V"
        }
    .end annotation

    iget-object v0, p0, Lu2/o;->a:Lr2/t;

    if-nez v0, :cond_1

    .line 1
    iget-object v0, p0, Lu2/o;->f:Lr2/x;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lu2/o;->c:Lr2/h;

    const/4 v1, 0x0

    iget-object v2, p0, Lu2/o;->d:Ly2/a;

    invoke-virtual {v0, v1, v2}, Lr2/h;->c(Lr2/y;Ly2/a;)Lr2/x;

    move-result-object v0

    iput-object v0, p0, Lu2/o;->f:Lr2/x;

    .line 2
    :goto_0
    invoke-virtual {v0, p1, p2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    return-void

    :cond_1
    if-nez p2, :cond_2

    invoke-virtual {p1}, Lz2/c;->i()Lz2/c;

    return-void

    :cond_2
    iget-object v1, p0, Lu2/o;->d:Ly2/a;

    .line 3
    iget-object v1, v1, Ly2/a;->b:Ljava/lang/reflect/Type;

    .line 4
    iget-object p0, p0, Lu2/o;->e:Lu2/o$b;

    invoke-interface {v0, p2, v1, p0}, Lr2/t;->a(Ljava/lang/Object;Ljava/lang/reflect/Type;Lr2/s;)Lr2/m;

    move-result-object p0

    .line 5
    sget-object p2, Lu2/q;->A:Lr2/x;

    check-cast p2, Lu2/q$s;

    .line 6
    invoke-virtual {p2, p1, p0}, Lu2/q$s;->d(Lz2/c;Lr2/m;)V

    return-void
.end method
