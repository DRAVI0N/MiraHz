.class public final Lh4/o0$c;
.super Lj4/h$a;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lh4/o0;->m(Ljava/lang/Object;Lh4/r0;Lh4/n0;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lh4/o0;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lj4/h;Lh4/o0;Ljava/lang/Object;)V
    .locals 0

    iput-object p2, p0, Lh4/o0$c;->d:Lh4/o0;

    iput-object p3, p0, Lh4/o0$c;->e:Ljava/lang/Object;

    invoke-direct {p0, p1}, Lj4/h$a;-><init>(Lj4/h;)V

    return-void
.end method


# virtual methods
.method public c(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lj4/h;

    .line 1
    iget-object p1, p0, Lh4/o0$c;->d:Lh4/o0;

    invoke-virtual {p1}, Lh4/o0;->v()Ljava/lang/Object;

    move-result-object p1

    iget-object p0, p0, Lh4/o0$c;->e:Ljava/lang/Object;

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    sget-object p0, Lj4/g;->a:Ljava/lang/Object;

    :goto_1
    return-object p0
.end method
