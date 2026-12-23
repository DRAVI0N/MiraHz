.class public abstract Lj4/h$a;
.super Lj4/c;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lj4/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lj4/c<",
        "Lj4/h;",
        ">;"
    }
.end annotation


# instance fields
.field public final b:Lj4/h;

.field public c:Lj4/h;


# direct methods
.method public constructor <init>(Lj4/h;)V
    .locals 0

    invoke-direct {p0}, Lj4/c;-><init>()V

    iput-object p1, p0, Lj4/h$a;->b:Lj4/h;

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Lj4/h;

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    .line 1
    iget-object v0, p0, Lj4/h$a;->b:Lj4/h;

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lj4/h$a;->c:Lj4/h;

    :goto_1
    if-eqz v0, :cond_2

    sget-object v1, Lj4/h;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p1, p0, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    iget-object p1, p0, Lj4/h$a;->b:Lj4/h;

    iget-object p0, p0, Lj4/h$a;->c:Lj4/h;

    invoke-static {p0}, Lx/d;->b(Ljava/lang/Object;)V

    .line 2
    invoke-virtual {p1, p0}, Lj4/h;->g(Lj4/h;)V

    :cond_2
    return-void
.end method
