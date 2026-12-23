.class public Lu2/u$a;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lu2/u;->a(Lr2/h;Ly2/a;)Lr2/x;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr2/x<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/Class;

.field public final synthetic b:Lu2/u;


# direct methods
.method public constructor <init>(Lu2/u;Ljava/lang/Class;)V
    .locals 0

    iput-object p1, p0, Lu2/u$a;->b:Lu2/u;

    iput-object p2, p0, Lu2/u$a;->a:Ljava/lang/Class;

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

    iget-object v0, p0, Lu2/u$a;->b:Lu2/u;

    iget-object v0, v0, Lu2/u;->e:Lr2/x;

    invoke-virtual {v0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lu2/u$a;->a:Ljava/lang/Class;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lr2/n;

    const-string v1, "Expected a "

    invoke-static {v1}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lu2/u$a;->a:Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " but was "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    invoke-direct {v0, p0, p1}, Lr2/n;-><init>(Ljava/lang/String;I)V

    throw v0

    :cond_1
    :goto_0
    return-object p1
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

    iget-object p0, p0, Lu2/u$a;->b:Lu2/u;

    iget-object p0, p0, Lu2/u;->e:Lr2/x;

    invoke-virtual {p0, p1, p2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    return-void
.end method
