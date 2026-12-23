.class public Lu2/q$g;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lu2/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr2/x<",
        "Ljava/math/BigDecimal;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lr2/x;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object p0

    sget-object v0, Lz2/b;->l:Lz2/b;

    if-ne p0, v0, :cond_0

    invoke-virtual {p1}, Lz2/a;->r()V

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance p0, Ljava/math/BigDecimal;

    invoke-virtual {p1}, Lz2/a;->t()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Lr2/n;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p1
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Ljava/math/BigDecimal;

    .line 1
    invoke-virtual {p1, p2}, Lz2/c;->p(Ljava/lang/Number;)Lz2/c;

    return-void
.end method
