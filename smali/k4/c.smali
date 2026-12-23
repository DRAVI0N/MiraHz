.class public Lk4/c;
.super Lh4/e0;
.source ""


# instance fields
.field public final e:I

.field public final f:I

.field public final g:J

.field public final h:Ljava/lang/String;

.field public i:Lk4/a;


# direct methods
.method public constructor <init>(IILjava/lang/String;I)V
    .locals 6

    and-int/lit8 p3, p4, 0x1

    if-eqz p3, :cond_0

    sget p1, Lk4/l;->b:I

    :cond_0
    move v1, p1

    and-int/lit8 p1, p4, 0x2

    if-eqz p1, :cond_1

    sget p2, Lk4/l;->c:I

    :cond_1
    move v2, p2

    and-int/lit8 p1, p4, 0x4

    if-eqz p1, :cond_2

    const-string p1, "DefaultDispatcher"

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    move-object v5, p1

    .line 1
    sget-wide v3, Lk4/l;->d:J

    .line 2
    invoke-direct {p0}, Lh4/e0;-><init>()V

    iput v1, p0, Lk4/c;->e:I

    iput v2, p0, Lk4/c;->f:I

    iput-wide v3, p0, Lk4/c;->g:J

    iput-object v5, p0, Lk4/c;->h:Ljava/lang/String;

    .line 3
    new-instance p1, Lk4/a;

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lk4/a;-><init>(IIJLjava/lang/String;)V

    .line 4
    iput-object p1, p0, Lk4/c;->i:Lk4/a;

    return-void
.end method


# virtual methods
.method public k(Lt3/f;Ljava/lang/Runnable;)V
    .locals 1

    :try_start_0
    iget-object p0, p0, Lk4/c;->i:Lk4/a;

    sget-object p1, Lk4/a;->k:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    .line 1
    sget-object p1, Lk4/g;->d:Lk4/g;

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0}, Lk4/a;->d(Ljava/lang/Runnable;Lk4/j;Z)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2
    :catch_0
    sget-object p0, Lh4/t;->j:Lh4/t;

    .line 3
    invoke-virtual {p0, p2}, Lh4/a0;->v(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method
