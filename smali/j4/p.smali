.class public final Lj4/p;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final a:Lk1/k;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lk1/k;

    const-string v1, "NO_THREAD_ELEMENTS"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lj4/p;->a:Lk1/k;

    return-void
.end method

.method public static final a(Lt3/f;Ljava/lang/Object;)V
    .locals 4

    sget-object v0, Lj4/p;->a:Lk1/k;

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    instance-of v0, p1, Lj4/s;

    if-eqz v0, :cond_2

    check-cast p1, Lj4/s;

    .line 1
    iget-object v0, p1, Lj4/s;->c:[Lh4/v0;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_3

    :goto_0
    add-int/lit8 v1, v0, -0x1

    iget-object v2, p1, Lj4/s;->c:[Lh4/v0;

    aget-object v2, v2, v0

    invoke-static {v2}, Lx/d;->b(Ljava/lang/Object;)V

    iget-object v3, p1, Lj4/s;->b:[Ljava/lang/Object;

    aget-object v0, v3, v0

    invoke-interface {v2, p0, v0}, Lh4/v0;->j(Lt3/f;Ljava/lang/Object;)V

    if-gez v1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 2
    sget-object v1, Lj4/p$b;->e:Lj4/p$b;

    invoke-interface {p0, v0, v1}, Lt3/f;->fold(Ljava/lang/Object;Lz3/p;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlinx.coroutines.ThreadContextElement<kotlin.Any?>"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Lh4/v0;

    invoke-interface {v0, p0, p1}, Lh4/v0;->j(Lt3/f;Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static final b(Lt3/f;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lj4/p$a;->e:Lj4/p$a;

    invoke-interface {p0, v0, v1}, Lt3/f;->fold(Ljava/lang/Object;Lz3/p;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lx/d;->b(Ljava/lang/Object;)V

    return-object p0
.end method

.method public static final c(Lt3/f;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-nez p1, :cond_0

    invoke-static {p0}, Lj4/p;->b(Lt3/f;)Ljava/lang/Object;

    move-result-object p1

    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-ne p1, v0, :cond_1

    sget-object p0, Lj4/p;->a:Lk1/k;

    goto :goto_0

    :cond_1
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_2

    new-instance v0, Lj4/s;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-direct {v0, p0, p1}, Lj4/s;-><init>(Lt3/f;I)V

    sget-object p1, Lj4/p$c;->e:Lj4/p$c;

    invoke-interface {p0, v0, p1}, Lt3/f;->fold(Ljava/lang/Object;Lz3/p;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_2
    check-cast p1, Lh4/v0;

    invoke-interface {p1, p0}, Lh4/v0;->l(Lt3/f;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    return-object p0
.end method
