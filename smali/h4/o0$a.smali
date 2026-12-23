.class public final Lh4/o0$a;
.super Lh4/n0;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh4/o0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final h:Lh4/o0;

.field public final i:Lh4/o0$b;

.field public final j:Lh4/g;

.field public final k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lh4/o0;Lh4/o0$b;Lh4/g;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Lh4/n0;-><init>()V

    iput-object p1, p0, Lh4/o0$a;->h:Lh4/o0;

    iput-object p2, p0, Lh4/o0$a;->i:Lh4/o0$b;

    iput-object p3, p0, Lh4/o0$a;->j:Lh4/g;

    iput-object p4, p0, Lh4/o0$a;->k:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public bridge synthetic e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lh4/o0$a;->m(Ljava/lang/Throwable;)V

    sget-object p0, Lq3/e;->a:Lq3/e;

    return-object p0
.end method

.method public m(Ljava/lang/Throwable;)V
    .locals 3

    iget-object p1, p0, Lh4/o0$a;->h:Lh4/o0;

    iget-object v0, p0, Lh4/o0$a;->i:Lh4/o0$b;

    iget-object v1, p0, Lh4/o0$a;->j:Lh4/g;

    iget-object p0, p0, Lh4/o0$a;->k:Ljava/lang/Object;

    sget-object v2, Lh4/o0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 1
    invoke-virtual {p1, v1}, Lh4/o0;->B(Lj4/h;)Lh4/g;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0, v1, p0}, Lh4/o0;->I(Lh4/o0$b;Lh4/g;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0, p0}, Lh4/o0;->t(Lh4/o0$b;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Lh4/o0;->n(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
