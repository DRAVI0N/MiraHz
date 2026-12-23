.class public Lw0/q$l;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lw0/q$k;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lw0/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "l"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final synthetic c:Lw0/q;


# direct methods
.method public constructor <init>(Lw0/q;Ljava/lang/String;II)V
    .locals 0

    iput-object p1, p0, Lw0/q$l;->c:Lw0/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p3, p0, Lw0/q$l;->a:I

    iput p4, p0, Lw0/q$l;->b:I

    return-void
.end method


# virtual methods
.method public a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lw0/a;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    iget-object v0, p0, Lw0/q$l;->c:Lw0/q;

    iget-object v0, v0, Lw0/q;->s:Lw0/f;

    if-eqz v0, :cond_0

    iget v1, p0, Lw0/q$l;->a:I

    if-gez v1, :cond_0

    invoke-virtual {v0}, Lw0/f;->i()Lw0/q;

    move-result-object v0

    invoke-virtual {v0}, Lw0/q;->S()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object v0, p0, Lw0/q$l;->c:Lw0/q;

    const/4 v3, 0x0

    iget v4, p0, Lw0/q$l;->a:I

    iget v5, p0, Lw0/q$l;->b:I

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lw0/q;->T(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;II)Z

    move-result p0

    return p0
.end method
