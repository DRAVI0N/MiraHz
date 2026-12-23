.class public final Lg4/c;
.super La4/i;
.source ""

# interfaces
.implements Lz3/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/a<",
        "Lg4/a;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic e:Lg4/e;

.field public final synthetic f:Ljava/lang/CharSequence;

.field public final synthetic g:I


# direct methods
.method public constructor <init>(Lg4/e;Ljava/lang/CharSequence;I)V
    .locals 0

    iput-object p1, p0, Lg4/c;->e:Lg4/e;

    iput-object p2, p0, Lg4/c;->f:Ljava/lang/CharSequence;

    iput p3, p0, Lg4/c;->g:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object v0, p0, Lg4/c;->e:Lg4/e;

    iget-object v1, p0, Lg4/c;->f:Ljava/lang/CharSequence;

    iget p0, p0, Lg4/c;->g:I

    invoke-virtual {v0, v1, p0}, Lg4/e;->a(Ljava/lang/CharSequence;I)Lg4/a;

    move-result-object p0

    return-object p0
.end method
