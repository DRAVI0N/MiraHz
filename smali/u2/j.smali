.class public final Lu2/j;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr2/x<",
        "Ljava/lang/Number;",
        ">;"
    }
.end annotation


# static fields
.field public static final b:Lr2/y;


# instance fields
.field public final a:Lr2/v;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    sget-object v0, Lr2/u;->e:Lr2/u;

    .line 1
    new-instance v1, Lu2/j;

    invoke-direct {v1, v0}, Lu2/j;-><init>(Lr2/v;)V

    new-instance v0, Lu2/i;

    invoke-direct {v0, v1}, Lu2/i;-><init>(Lu2/j;)V

    .line 2
    sput-object v0, Lu2/j;->b:Lr2/y;

    return-void
.end method

.method public constructor <init>(Lr2/v;)V
    .locals 0

    invoke-direct {p0}, Lr2/x;-><init>()V

    iput-object p1, p0, Lu2/j;->a:Lr2/v;

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_1

    const/16 p0, 0x8

    if-ne v1, p0, :cond_0

    invoke-virtual {p1}, Lz2/a;->r()V

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance p0, Lr2/n;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Expecting number, got: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lr2/n;-><init>(Ljava/lang/String;I)V

    throw p0

    :cond_1
    iget-object p0, p0, Lu2/j;->a:Lr2/v;

    invoke-interface {p0, p1}, Lr2/v;->a(Lz2/a;)Ljava/lang/Number;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Ljava/lang/Number;

    .line 1
    invoke-virtual {p1, p2}, Lz2/c;->p(Ljava/lang/Number;)Lz2/c;

    return-void
.end method
