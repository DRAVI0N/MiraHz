.class public final Lu2/l;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr2/x<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Lr2/y;


# instance fields
.field public final a:Lr2/h;

.field public final b:Lr2/v;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    sget-object v0, Lr2/u;->d:Lr2/u;

    .line 1
    new-instance v1, Lu2/k;

    invoke-direct {v1, v0}, Lu2/k;-><init>(Lr2/v;)V

    .line 2
    sput-object v1, Lu2/l;->c:Lr2/y;

    return-void
.end method

.method public constructor <init>(Lr2/h;Lr2/v;Lu2/k;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lr2/x;-><init>()V

    iput-object p1, p0, Lu2/l;->a:Lr2/h;

    iput-object p2, p0, Lu2/l;->b:Lr2/v;

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_6

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    const/4 p0, 0x7

    if-eq v0, p0, :cond_1

    const/16 p0, 0x8

    if-ne v0, p0, :cond_0

    invoke-virtual {p1}, Lz2/a;->r()V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_1
    invoke-virtual {p1}, Lz2/a;->l()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object p0, p0, Lu2/l;->b:Lr2/v;

    invoke-interface {p0, p1}, Lr2/v;->a(Lz2/a;)Ljava/lang/Number;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-virtual {p1}, Lz2/a;->t()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    new-instance v0, Lt2/r;

    invoke-direct {v0}, Lt2/r;-><init>()V

    invoke-virtual {p1}, Lz2/a;->b()V

    :goto_0
    invoke-virtual {p1}, Lz2/a;->i()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Lz2/a;->p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1}, Lu2/l;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lt2/r;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Lz2/a;->f()V

    return-object v0

    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lz2/a;->a()V

    :goto_1
    invoke-virtual {p1}, Lz2/a;->i()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p0, p1}, Lu2/l;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_7
    invoke-virtual {p1}, Lz2/a;->e()V

    return-object v0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 2

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lz2/c;->i()Lz2/c;

    return-void

    :cond_0
    iget-object p0, p0, Lu2/l;->a:Lr2/h;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1
    new-instance v1, Ly2/a;

    invoke-direct {v1, v0}, Ly2/a;-><init>(Ljava/lang/reflect/Type;)V

    .line 2
    invoke-virtual {p0, v1}, Lr2/h;->b(Ly2/a;)Lr2/x;

    move-result-object p0

    .line 3
    instance-of v0, p0, Lu2/l;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lz2/c;->c()Lz2/c;

    invoke-virtual {p1}, Lz2/c;->f()Lz2/c;

    return-void

    :cond_1
    invoke-virtual {p0, p1, p2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    return-void
.end method
