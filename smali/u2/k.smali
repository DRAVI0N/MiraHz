.class public Lu2/k;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lr2/y;


# instance fields
.field public final synthetic d:Lr2/v;


# direct methods
.method public constructor <init>(Lr2/v;)V
    .locals 0

    iput-object p1, p0, Lu2/k;->d:Lr2/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lr2/h;Ly2/a;)Lr2/x;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lr2/h;",
            "Ly2/a<",
            "TT;>;)",
            "Lr2/x<",
            "TT;>;"
        }
    .end annotation

    .line 1
    iget-object p2, p2, Ly2/a;->a:Ljava/lang/Class;

    .line 2
    const-class v0, Ljava/lang/Object;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    new-instance p2, Lu2/l;

    iget-object p0, p0, Lu2/k;->d:Lr2/v;

    invoke-direct {p2, p1, p0, v1}, Lu2/l;-><init>(Lr2/h;Lr2/v;Lu2/k;)V

    return-object p2

    :cond_0
    return-object v1
.end method
