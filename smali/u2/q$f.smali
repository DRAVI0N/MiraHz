.class public Lu2/q$f;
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
        "Ljava/lang/String;",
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
    sget-object v0, Lz2/b;->k:Lz2/b;

    if-ne p0, v0, :cond_1

    invoke-virtual {p1}, Lz2/a;->l()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lz2/a;->t()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Ljava/lang/String;

    .line 1
    invoke-virtual {p1, p2}, Lz2/c;->q(Ljava/lang/String;)Lz2/c;

    return-void
.end method
