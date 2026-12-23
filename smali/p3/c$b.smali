.class public Lp3/c$b;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lp3/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field public static i:I


# instance fields
.field public final a:[Ljava/lang/String;

.field public final b:I

.field public final c:Lp3/c$k;

.field public final d:Lp3/c$j;

.field public final e:Lp3/c$g;

.field public final f:Lp3/c$f;

.field public final g:Ljava/lang/String;

.field public volatile h:Lp3/b;


# direct methods
.method public constructor <init>(Ljava/lang/Object;ILp3/c$m;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lp3/c$b;->h:Lp3/b;

    instance-of v1, p1, Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    new-array v1, v3, [Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    aput-object p1, v1, v2

    iput-object v1, p0, Lp3/c$b;->a:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    instance-of v1, p1, Ljava/util/List;

    if-eqz v1, :cond_1

    check-cast p1, Ljava/util/List;

    new-array v1, v2, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lp3/c$b;->a:[Ljava/lang/String;

    goto :goto_0

    :cond_1
    instance-of v1, p1, [Ljava/lang/String;

    if-eqz v1, :cond_7

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lp3/c$b;->a:[Ljava/lang/String;

    :goto_0
    iput p2, p0, Lp3/c$b;->b:I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v1, v3, [Ljava/lang/Object;

    sget v4, Lp3/c$b;->i:I

    add-int/2addr v4, v3

    sput v4, Lp3/c$b;->i:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "-%08x"

    invoke-static {p2, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lp3/c$b;->g:Ljava/lang/String;

    if-eqz p3, :cond_6

    instance-of p1, p3, Lp3/c$f;

    if-eqz p1, :cond_2

    check-cast p3, Lp3/c$f;

    move-object p2, p3

    move-object p1, v0

    move-object p3, p1

    goto :goto_2

    :cond_2
    instance-of p1, p3, Lp3/c$g;

    if-eqz p1, :cond_3

    check-cast p3, Lp3/c$g;

    move-object p1, p3

    move-object p2, v0

    goto :goto_1

    :cond_3
    instance-of p1, p3, Lp3/c$j;

    if-eqz p1, :cond_4

    check-cast p3, Lp3/c$j;

    move-object p1, v0

    move-object p2, p1

    goto :goto_2

    :cond_4
    instance-of p1, p3, Lp3/c$k;

    if-eqz p1, :cond_5

    check-cast p3, Lp3/c$k;

    move-object p1, v0

    move-object p2, p1

    move-object v0, p3

    goto :goto_1

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "OnResult is not a supported callback interface"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    move-object p1, v0

    move-object p2, p1

    :goto_1
    move-object p3, p2

    :goto_2
    iput-object v0, p0, Lp3/c$b;->c:Lp3/c$k;

    iput-object p3, p0, Lp3/c$b;->d:Lp3/c$j;

    iput-object p1, p0, Lp3/c$b;->e:Lp3/c$g;

    iput-object p2, p0, Lp3/c$b;->f:Lp3/c$f;

    return-void

    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "commands parameter must be of type String, List<String> or String[]"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
