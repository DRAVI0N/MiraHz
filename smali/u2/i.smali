.class public Lu2/i;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lr2/y;


# instance fields
.field public final synthetic d:Lu2/j;


# direct methods
.method public constructor <init>(Lu2/j;)V
    .locals 0

    iput-object p1, p0, Lu2/i;->d:Lu2/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lr2/h;Ly2/a;)Lr2/x;
    .locals 0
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
    iget-object p1, p2, Ly2/a;->a:Ljava/lang/Class;

    .line 2
    const-class p2, Ljava/lang/Number;

    if-ne p1, p2, :cond_0

    iget-object p0, p0, Lu2/i;->d:Lu2/j;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
