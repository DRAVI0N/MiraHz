.class public Lr2/w;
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


# instance fields
.field public final synthetic a:Lr2/x;


# direct methods
.method public constructor <init>(Lr2/x;)V
    .locals 0

    iput-object p1, p0, Lr2/w;->a:Lr2/x;

    invoke-direct {p0}, Lr2/x;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz2/a;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object v0

    sget-object v1, Lz2/b;->l:Lz2/b;

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lz2/a;->r()V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object p0, p0, Lr2/w;->a:Lr2/x;

    invoke-virtual {p0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz2/c;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lz2/c;->i()Lz2/c;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lr2/w;->a:Lr2/x;

    invoke-virtual {p0, p1, p2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
