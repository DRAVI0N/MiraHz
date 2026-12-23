.class public final Lu2/p;
.super Lr2/x;
.source ""


# annotations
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
.field public final a:Lr2/h;

.field public final b:Lr2/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/x<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final c:Ljava/lang/reflect/Type;


# direct methods
.method public constructor <init>(Lr2/h;Lr2/x;Ljava/lang/reflect/Type;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lr2/h;",
            "Lr2/x<",
            "TT;>;",
            "Ljava/lang/reflect/Type;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Lr2/x;-><init>()V

    iput-object p1, p0, Lu2/p;->a:Lr2/h;

    iput-object p2, p0, Lu2/p;->b:Lr2/x;

    iput-object p3, p0, Lu2/p;->c:Ljava/lang/reflect/Type;

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz2/a;",
            ")TT;"
        }
    .end annotation

    iget-object p0, p0, Lu2/p;->b:Lr2/x;

    invoke-virtual {p0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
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

    iget-object v0, p0, Lu2/p;->b:Lr2/x;

    iget-object v1, p0, Lu2/p;->c:Ljava/lang/reflect/Type;

    if-eqz p2, :cond_1

    .line 1
    const-class v2, Ljava/lang/Object;

    if-eq v1, v2, :cond_0

    instance-of v2, v1, Ljava/lang/reflect/TypeVariable;

    if-nez v2, :cond_0

    instance-of v2, v1, Ljava/lang/Class;

    if-eqz v2, :cond_1

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 2
    :cond_1
    iget-object v2, p0, Lu2/p;->c:Ljava/lang/reflect/Type;

    if-eq v1, v2, :cond_3

    iget-object v0, p0, Lu2/p;->a:Lr2/h;

    .line 3
    new-instance v2, Ly2/a;

    invoke-direct {v2, v1}, Ly2/a;-><init>(Ljava/lang/reflect/Type;)V

    .line 4
    invoke-virtual {v0, v2}, Lr2/h;->b(Ly2/a;)Lr2/x;

    move-result-object v0

    instance-of v1, v0, Lu2/n$a;

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lu2/p;->b:Lr2/x;

    instance-of v1, p0, Lu2/n$a;

    if-nez v1, :cond_3

    move-object v0, p0

    :cond_3
    :goto_0
    invoke-virtual {v0, p1, p2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    return-void
.end method
