.class public final Ls3/b;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static a(ZZLjava/lang/ClassLoader;Ljava/lang/String;ILz3/a;I)Ljava/lang/Thread;
    .locals 0

    and-int/lit8 p2, p6, 0x1

    const/4 p3, 0x1

    if-eqz p2, :cond_0

    move p0, p3

    :cond_0
    and-int/lit8 p2, p6, 0x2

    if-eqz p2, :cond_1

    const/4 p1, 0x0

    :cond_1
    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_2

    const/4 p4, -0x1

    .line 1
    :cond_2
    new-instance p2, Ls3/a;

    invoke-direct {p2, p5}, Ls3/a;-><init>(Lz3/a;)V

    if-eqz p1, :cond_3

    invoke-virtual {p2, p3}, Ljava/lang/Thread;->setDaemon(Z)V

    :cond_3
    if-lez p4, :cond_4

    invoke-virtual {p2, p4}, Ljava/lang/Thread;->setPriority(I)V

    :cond_4
    if-eqz p0, :cond_5

    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    :cond_5
    return-object p2
.end method
