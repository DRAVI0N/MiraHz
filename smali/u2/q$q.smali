.class public Lu2/q$q;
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
        "Ljava/util/Calendar;",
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
    .locals 8

    .line 1
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object p0

    sget-object v0, Lz2/b;->l:Lz2/b;

    if-ne p0, v0, :cond_0

    invoke-virtual {p1}, Lz2/a;->r()V

    const/4 p0, 0x0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {p1}, Lz2/a;->b()V

    const/4 p0, 0x0

    move v1, p0

    move v2, v1

    move v3, v2

    move v4, v3

    move v5, v4

    move v6, v5

    :cond_1
    :goto_0
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object p0

    sget-object v0, Lz2/b;->g:Lz2/b;

    if-eq p0, v0, :cond_7

    invoke-virtual {p1}, Lz2/a;->p()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lz2/a;->n()I

    move-result v0

    const-string v7, "year"

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move v1, v0

    goto :goto_0

    :cond_2
    const-string v7, "month"

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    move v2, v0

    goto :goto_0

    :cond_3
    const-string v7, "dayOfMonth"

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    move v3, v0

    goto :goto_0

    :cond_4
    const-string v7, "hourOfDay"

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    move v4, v0

    goto :goto_0

    :cond_5
    const-string v7, "minute"

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    move v5, v0

    goto :goto_0

    :cond_6
    const-string v7, "second"

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    move v6, v0

    goto :goto_0

    :cond_7
    invoke-virtual {p1}, Lz2/a;->f()V

    new-instance p0, Ljava/util/GregorianCalendar;

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Ljava/util/GregorianCalendar;-><init>(IIIIII)V

    :goto_1
    return-object p0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 2

    check-cast p2, Ljava/util/Calendar;

    if-nez p2, :cond_0

    .line 1
    invoke-virtual {p1}, Lz2/c;->i()Lz2/c;

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lz2/c;->c()Lz2/c;

    const-string p0, "year"

    invoke-virtual {p1, p0}, Lz2/c;->g(Ljava/lang/String;)Lz2/c;

    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Lz2/c;->n(J)Lz2/c;

    const-string p0, "month"

    invoke-virtual {p1, p0}, Lz2/c;->g(Ljava/lang/String;)Lz2/c;

    const/4 p0, 0x2

    invoke-virtual {p2, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Lz2/c;->n(J)Lz2/c;

    const-string p0, "dayOfMonth"

    invoke-virtual {p1, p0}, Lz2/c;->g(Ljava/lang/String;)Lz2/c;

    const/4 p0, 0x5

    invoke-virtual {p2, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Lz2/c;->n(J)Lz2/c;

    const-string p0, "hourOfDay"

    invoke-virtual {p1, p0}, Lz2/c;->g(Ljava/lang/String;)Lz2/c;

    const/16 p0, 0xb

    invoke-virtual {p2, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Lz2/c;->n(J)Lz2/c;

    const-string p0, "minute"

    invoke-virtual {p1, p0}, Lz2/c;->g(Ljava/lang/String;)Lz2/c;

    const/16 p0, 0xc

    invoke-virtual {p2, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Lz2/c;->n(J)Lz2/c;

    const-string p0, "second"

    invoke-virtual {p1, p0}, Lz2/c;->g(Ljava/lang/String;)Lz2/c;

    const/16 p0, 0xd

    invoke-virtual {p2, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Lz2/c;->n(J)Lz2/c;

    invoke-virtual {p1}, Lz2/c;->f()Lz2/c;

    :goto_0
    return-void
.end method
