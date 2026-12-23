.class public Lw0/t$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lz0/q$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lw0/t;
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
.method public a(Ljava/lang/Class;)Lz0/o;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lz0/o;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    new-instance p0, Lw0/t;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lw0/t;-><init>(Z)V

    return-object p0
.end method
