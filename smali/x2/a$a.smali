.class public Lx2/a$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lr2/y;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lx2/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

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
    iget-object p0, p2, Ly2/a;->a:Ljava/lang/Class;

    .line 2
    const-class p1, Ljava/sql/Date;

    const/4 p2, 0x0

    if-ne p0, p1, :cond_0

    new-instance p0, Lx2/a;

    invoke-direct {p0, p2}, Lx2/a;-><init>(Lx2/a$a;)V

    move-object p2, p0

    :cond_0
    return-object p2
.end method
