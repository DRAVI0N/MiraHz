.class public final Lh3/b;
.super La4/i;
.source ""

# interfaces
.implements Lz3/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/l<",
        "Lg4/a;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# static fields
.field public static final e:Lh3/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lh3/b;

    invoke-direct {v0}, Lh3/b;-><init>()V

    sput-object v0, Lh3/b;->e:Lh3/b;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lg4/a;

    const-string p0, "it"

    .line 1
    invoke-static {p1, p0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lg4/a;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Lg4/a;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string p1, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    invoke-static {p0, p1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
