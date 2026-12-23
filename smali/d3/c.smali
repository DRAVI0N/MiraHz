.class public final Ld3/c;
.super Ljava/lang/Object;
.source ""


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/CharSequence;

.field public final c:I

.field public final d:Ljava/lang/Integer;

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/CharSequence;ILjava/lang/Integer;Ljava/lang/String;)V
    .locals 1

    const-string v0, "title"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "description"

    invoke-static {p2, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld3/c;->a:Ljava/lang/String;

    iput-object p2, p0, Ld3/c;->b:Ljava/lang/CharSequence;

    iput p3, p0, Ld3/c;->c:I

    iput-object p4, p0, Ld3/c;->d:Ljava/lang/Integer;

    iput-object p5, p0, Ld3/c;->e:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/CharSequence;ILjava/lang/Integer;Ljava/lang/String;I)V
    .locals 6

    and-int/lit8 p5, p6, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    move-object v4, p4

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v5}, Ld3/c;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;ILjava/lang/Integer;Ljava/lang/String;)V

    return-void
.end method
