.class public final synthetic Lg4/d;
.super La4/h;
.source ""

# interfaces
.implements Lz3/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/h;",
        "Lz3/l<",
        "Lg4/a;",
        "Lg4/a;",
        ">;"
    }
.end annotation


# static fields
.field public static final l:Lg4/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lg4/d;

    invoke-direct {v0}, Lg4/d;-><init>()V

    sput-object v0, Lg4/d;->l:Lg4/d;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const-class v2, Lg4/a;

    const/4 v1, 0x1

    const-string v3, "next"

    const-string v4, "next()Lkotlin/text/MatchResult;"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, La4/h;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lg4/a;

    const-string p0, "p0"

    .line 1
    invoke-static {p1, p0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lg4/a;->next()Lg4/a;

    move-result-object p0

    return-object p0
.end method
