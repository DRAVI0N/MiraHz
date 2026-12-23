.class public abstract Lw0/q;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lw0/q$i;,
        Lw0/q$j;,
        Lw0/q$l;,
        Lw0/q$k;
    }
.end annotation


# instance fields
.field public A:Z

.field public B:Z

.field public C:Z

.field public D:Z

.field public E:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lw0/a;",
            ">;"
        }
    .end annotation
.end field

.field public F:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public G:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lw0/f;",
            ">;"
        }
    .end annotation
.end field

.field public H:Lw0/t;

.field public I:Ljava/lang/Runnable;

.field public final a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lw0/q$k;",
            ">;"
        }
    .end annotation
.end field

.field public b:Z

.field public final c:Ls/e;

.field public d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lw0/a;",
            ">;"
        }
    .end annotation
.end field

.field public e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lw0/f;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lw0/o;

.field public g:Landroidx/activity/OnBackPressedDispatcher;

.field public final h:Lc/b;

.field public final i:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final j:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lw0/c;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final m:Lw0/p;

.field public final n:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lw0/u;",
            ">;"
        }
    .end annotation
.end field

.field public o:I

.field public p:Lw0/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lw0/n<",
            "*>;"
        }
    .end annotation
.end field

.field public q:Lw0/j;

.field public r:Lw0/f;

.field public s:Lw0/f;

.field public t:Lw0/m;

.field public u:Lw0/f0;

.field public v:Le/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/c<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field public w:Le/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/c<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public x:Le/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/c<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public y:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lw0/q$j;",
            ">;"
        }
    .end annotation
.end field

.field public z:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lw0/q;->a:Ljava/util/ArrayList;

    new-instance v0, Ls/e;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ls/e;-><init>(I)V

    iput-object v0, p0, Lw0/q;->c:Ls/e;

    new-instance v0, Lw0/o;

    invoke-direct {v0, p0}, Lw0/o;-><init>(Lw0/q;)V

    iput-object v0, p0, Lw0/q;->f:Lw0/o;

    new-instance v0, Lw0/q$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lw0/q$a;-><init>(Lw0/q;Z)V

    iput-object v0, p0, Lw0/q;->h:Lc/b;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lw0/q;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lw0/q;->j:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lw0/q;->k:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lw0/q;->l:Ljava/util/Map;

    new-instance v0, Lw0/p;

    invoke-direct {v0, p0}, Lw0/p;-><init>(Lw0/q;)V

    iput-object v0, p0, Lw0/q;->m:Lw0/p;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lw0/q;->n:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v0, -0x1

    iput v0, p0, Lw0/q;->o:I

    new-instance v0, Lw0/q$b;

    invoke-direct {v0, p0}, Lw0/q$b;-><init>(Lw0/q;)V

    iput-object v0, p0, Lw0/q;->t:Lw0/m;

    new-instance v0, Lw0/q$c;

    invoke-direct {v0, p0}, Lw0/q$c;-><init>(Lw0/q;)V

    iput-object v0, p0, Lw0/q;->u:Lw0/f0;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lw0/q;->y:Ljava/util/ArrayDeque;

    new-instance v0, Lw0/q$d;

    invoke-direct {v0, p0}, Lw0/q$d;-><init>(Lw0/q;)V

    iput-object v0, p0, Lw0/q;->I:Ljava/lang/Runnable;

    return-void
.end method

.method public static K(I)Z
    .locals 1

    const-string v0, "FragmentManager"

    invoke-static {v0, p0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public A(Z)Z
    .locals 9

    invoke-virtual {p0, p1}, Lw0/q;->z(Z)V

    const/4 p1, 0x0

    const/4 v0, 0x1

    move v1, p1

    :goto_0
    iget-object v2, p0, Lw0/q;->E:Ljava/util/ArrayList;

    iget-object v3, p0, Lw0/q;->F:Ljava/util/ArrayList;

    .line 1
    iget-object v4, p0, Lw0/q;->a:Ljava/util/ArrayList;

    monitor-enter v4

    :try_start_0
    iget-object v5, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move v7, p1

    goto :goto_2

    :cond_0
    :try_start_1
    iget-object v5, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v6, p1

    move v7, v6

    :goto_1
    if-ge v6, v5, :cond_1

    iget-object v8, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lw0/q$k;

    invoke-interface {v8, v2, v3}, Lw0/q$k;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    or-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    :try_start_2
    iget-object v2, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, p0, Lw0/q;->p:Lw0/n;

    .line 2
    iget-object v2, v2, Lw0/n;->f:Landroid/os/Handler;

    .line 3
    iget-object v3, p0, Lw0/q;->I:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_2
    if-eqz v7, :cond_2

    .line 4
    iput-boolean v0, p0, Lw0/q;->b:Z

    :try_start_3
    iget-object v1, p0, Lw0/q;->E:Ljava/util/ArrayList;

    iget-object v2, p0, Lw0/q;->F:Ljava/util/ArrayList;

    invoke-virtual {p0, v1, v2}, Lw0/q;->V(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    invoke-virtual {p0}, Lw0/q;->d()V

    move v1, v0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lw0/q;->d()V

    throw p1

    :cond_2
    invoke-virtual {p0}, Lw0/q;->f0()V

    invoke-virtual {p0}, Lw0/q;->v()V

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->c()V

    return v1

    :catchall_1
    move-exception p1

    .line 5
    :try_start_4
    iget-object v0, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lw0/q;->p:Lw0/n;

    .line 6
    iget-object v0, v0, Lw0/n;->f:Landroid/os/Handler;

    .line 7
    iget-object p0, p0, Lw0/q;->I:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    throw p1

    :catchall_2
    move-exception p0

    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0
.end method

.method public B(Lw0/q$k;Z)V
    .locals 1

    if-eqz p2, :cond_1

    iget-object v0, p0, Lw0/q;->p:Lw0/n;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lw0/q;->C:Z

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0, p2}, Lw0/q;->z(Z)V

    iget-object p2, p0, Lw0/q;->E:Ljava/util/ArrayList;

    iget-object v0, p0, Lw0/q;->F:Ljava/util/ArrayList;

    check-cast p1, Lw0/a;

    invoke-virtual {p1, p2, v0}, Lw0/a;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lw0/q;->b:Z

    :try_start_0
    iget-object p1, p0, Lw0/q;->E:Ljava/util/ArrayList;

    iget-object p2, p0, Lw0/q;->F:Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2}, Lw0/q;->V(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lw0/q;->d()V

    invoke-virtual {p0}, Lw0/q;->f0()V

    invoke-virtual {p0}, Lw0/q;->v()V

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->c()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lw0/q;->d()V

    throw p1
.end method

.method public final C(Ljava/util/ArrayList;Ljava/util/ArrayList;II)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lw0/a;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;II)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lw0/a;

    iget-boolean v5, v5, Lw0/x;->p:Z

    iget-object v6, v0, Lw0/q;->G:Ljava/util/ArrayList;

    if-nez v6, :cond_0

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v0, Lw0/q;->G:Ljava/util/ArrayList;

    goto :goto_0

    :cond_0
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    :goto_0
    iget-object v6, v0, Lw0/q;->G:Ljava/util/ArrayList;

    iget-object v7, v0, Lw0/q;->c:Ls/e;

    invoke-virtual {v7}, Ls/e;->l()Ljava/util/List;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1
    iget-object v6, v0, Lw0/q;->s:Lw0/f;

    const/4 v7, 0x0

    move v8, v3

    :goto_1
    const/4 v9, 0x1

    if-ge v8, v4, :cond_12

    .line 2
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lw0/a;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    const/4 v12, 0x3

    if-nez v11, :cond_c

    iget-object v11, v0, Lw0/q;->G:Ljava/util/ArrayList;

    const/4 v13, 0x0

    .line 3
    :goto_2
    iget-object v14, v10, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-ge v13, v14, :cond_f

    iget-object v14, v10, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lw0/x$a;

    iget v15, v14, Lw0/x$a;->a:I

    if-eq v15, v9, :cond_b

    const/4 v9, 0x2

    const/16 v3, 0x9

    if-eq v15, v9, :cond_4

    if-eq v15, v12, :cond_3

    const/4 v9, 0x6

    if-eq v15, v9, :cond_3

    const/4 v9, 0x7

    if-eq v15, v9, :cond_2

    const/16 v9, 0x8

    if-eq v15, v9, :cond_1

    goto/16 :goto_7

    :cond_1
    iget-object v9, v10, Lw0/x;->a:Ljava/util/ArrayList;

    new-instance v12, Lw0/x$a;

    const/4 v15, 0x1

    invoke-direct {v12, v3, v6, v15}, Lw0/x$a;-><init>(ILw0/f;Z)V

    invoke-virtual {v9, v13, v12}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iput-boolean v15, v14, Lw0/x$a;->c:Z

    add-int/lit8 v13, v13, 0x1

    iget-object v6, v14, Lw0/x$a;->b:Lw0/f;

    goto/16 :goto_7

    :cond_2
    const/4 v9, 0x1

    goto/16 :goto_9

    :cond_3
    iget-object v9, v14, Lw0/x$a;->b:Lw0/f;

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v9, v14, Lw0/x$a;->b:Lw0/f;

    if-ne v9, v6, :cond_9

    iget-object v6, v10, Lw0/x;->a:Ljava/util/ArrayList;

    new-instance v12, Lw0/x$a;

    invoke-direct {v12, v3, v9}, Lw0/x$a;-><init>(ILw0/f;)V

    invoke-virtual {v6, v13, v12}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v13, v13, 0x1

    const/4 v3, 0x1

    const/4 v6, 0x0

    move v9, v3

    goto/16 :goto_a

    :cond_4
    iget-object v3, v14, Lw0/x$a;->b:Lw0/f;

    iget v9, v3, Lw0/f;->A:I

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    const/4 v15, 0x0

    :goto_3
    if-ltz v12, :cond_8

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v2, v16

    check-cast v2, Lw0/f;

    iget v1, v2, Lw0/f;->A:I

    if-ne v1, v9, :cond_7

    if-ne v2, v3, :cond_5

    const/4 v1, 0x1

    move v15, v1

    goto :goto_5

    :cond_5
    if-ne v2, v6, :cond_6

    iget-object v1, v10, Lw0/x;->a:Ljava/util/ArrayList;

    new-instance v6, Lw0/x$a;

    move/from16 v16, v9

    const/4 v9, 0x1

    const/16 v4, 0x9

    invoke-direct {v6, v4, v2, v9}, Lw0/x$a;-><init>(ILw0/f;Z)V

    invoke-virtual {v1, v13, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v13, v13, 0x1

    const/4 v6, 0x0

    goto :goto_4

    :cond_6
    move/from16 v16, v9

    const/4 v9, 0x1

    :goto_4
    new-instance v1, Lw0/x$a;

    const/4 v4, 0x3

    invoke-direct {v1, v4, v2, v9}, Lw0/x$a;-><init>(ILw0/f;Z)V

    iget v4, v14, Lw0/x$a;->d:I

    iput v4, v1, Lw0/x$a;->d:I

    iget v4, v14, Lw0/x$a;->f:I

    iput v4, v1, Lw0/x$a;->f:I

    iget v4, v14, Lw0/x$a;->e:I

    iput v4, v1, Lw0/x$a;->e:I

    iget v4, v14, Lw0/x$a;->g:I

    iput v4, v1, Lw0/x$a;->g:I

    iget-object v4, v10, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v13, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_6

    :cond_7
    :goto_5
    move/from16 v16, v9

    :goto_6
    add-int/lit8 v12, v12, -0x1

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move/from16 v9, v16

    goto :goto_3

    :cond_8
    if-eqz v15, :cond_a

    iget-object v1, v10, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v13, v13, -0x1

    :cond_9
    :goto_7
    const/4 v1, 0x1

    :goto_8
    move v9, v1

    goto :goto_a

    :cond_a
    const/4 v1, 0x1

    iput v1, v14, Lw0/x$a;->a:I

    iput-boolean v1, v14, Lw0/x$a;->c:Z

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_b
    :goto_9
    iget-object v1, v14, Lw0/x$a;->b:Lw0/f;

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_a
    add-int/2addr v13, v9

    const/4 v12, 0x3

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    goto/16 :goto_2

    .line 4
    :cond_c
    iget-object v1, v0, Lw0/q;->G:Ljava/util/ArrayList;

    .line 5
    iget-object v2, v10, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v9

    :goto_b
    if-ltz v2, :cond_f

    iget-object v3, v10, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lw0/x$a;

    iget v4, v3, Lw0/x$a;->a:I

    if-eq v4, v9, :cond_e

    const/4 v9, 0x3

    if-eq v4, v9, :cond_d

    packed-switch v4, :pswitch_data_0

    goto :goto_d

    :pswitch_0
    iget-object v4, v3, Lw0/x$a;->h:Landroidx/lifecycle/c$c;

    iput-object v4, v3, Lw0/x$a;->i:Landroidx/lifecycle/c$c;

    goto :goto_d

    :pswitch_1
    iget-object v3, v3, Lw0/x$a;->b:Lw0/f;

    goto :goto_c

    :pswitch_2
    const/4 v3, 0x0

    :goto_c
    move-object v6, v3

    goto :goto_d

    :cond_d
    :pswitch_3
    iget-object v3, v3, Lw0/x$a;->b:Lw0/f;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_e
    :pswitch_4
    iget-object v3, v3, Lw0/x$a;->b:Lw0/f;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :goto_d
    add-int/lit8 v2, v2, -0x1

    const/4 v9, 0x1

    goto :goto_b

    :cond_f
    if-nez v7, :cond_11

    .line 6
    iget-boolean v1, v10, Lw0/x;->g:Z

    if-eqz v1, :cond_10

    goto :goto_e

    :cond_10
    const/4 v1, 0x0

    goto :goto_f

    :cond_11
    :goto_e
    const/4 v1, 0x1

    :goto_f
    move v7, v1

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    goto/16 :goto_1

    :cond_12
    iget-object v1, v0, Lw0/q;->G:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    if-nez v5, :cond_15

    iget v1, v0, Lw0/q;->o:I

    const/4 v2, 0x1

    if-lt v1, v2, :cond_15

    move/from16 v2, p3

    move/from16 v1, p4

    :goto_10
    move-object/from16 v3, p1

    if-ge v2, v1, :cond_16

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw0/a;

    iget-object v4, v4, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_13
    :goto_11
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_14

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lw0/x$a;

    iget-object v5, v5, Lw0/x$a;->b:Lw0/f;

    if-eqz v5, :cond_13

    iget-object v6, v5, Lw0/f;->v:Lw0/q;

    if-eqz v6, :cond_13

    invoke-virtual {v0, v5}, Lw0/q;->f(Lw0/f;)Landroidx/fragment/app/k;

    move-result-object v5

    iget-object v6, v0, Lw0/q;->c:Ls/e;

    invoke-virtual {v6, v5}, Ls/e;->m(Landroidx/fragment/app/k;)V

    goto :goto_11

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_15
    move-object/from16 v3, p1

    move/from16 v1, p4

    :cond_16
    move/from16 v2, p3

    :goto_12
    if-ge v2, v1, :cond_22

    .line 7
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw0/a;

    move-object/from16 v5, p2

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    const-string v7, "Unknown cmd: "

    if-eqz v6, :cond_1e

    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Lw0/a;->g(I)V

    .line 8
    iget-object v6, v4, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x1

    sub-int/2addr v6, v8

    :goto_13
    if-ltz v6, :cond_21

    iget-object v9, v4, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lw0/x$a;

    iget-object v10, v9, Lw0/x$a;->b:Lw0/f;

    if-eqz v10, :cond_1d

    invoke-virtual {v10, v8}, Lw0/f;->a0(Z)V

    iget v8, v4, Lw0/x;->f:I

    const/16 v11, 0x1004

    const/16 v12, 0x1003

    const/16 v13, 0x2005

    const/16 v14, 0x2002

    const/16 v15, 0x1001

    if-eq v8, v15, :cond_1a

    if-eq v8, v14, :cond_19

    if-eq v8, v13, :cond_1b

    if-eq v8, v12, :cond_18

    if-eq v8, v11, :cond_17

    const/4 v11, 0x0

    goto :goto_14

    :cond_17
    move v11, v13

    goto :goto_14

    :cond_18
    move v11, v12

    goto :goto_14

    :cond_19
    move v11, v15

    goto :goto_14

    :cond_1a
    move v11, v14

    .line 9
    :cond_1b
    :goto_14
    iget-object v8, v10, Lw0/f;->L:Lw0/f$b;

    if-nez v8, :cond_1c

    if-nez v11, :cond_1c

    goto :goto_15

    :cond_1c
    invoke-virtual {v10}, Lw0/f;->f()Lw0/f$b;

    iget-object v8, v10, Lw0/f;->L:Lw0/f$b;

    iput v11, v8, Lw0/f$b;->f:I

    .line 10
    :goto_15
    iget-object v8, v4, Lw0/x;->o:Ljava/util/ArrayList;

    iget-object v11, v4, Lw0/x;->n:Ljava/util/ArrayList;

    .line 11
    invoke-virtual {v10}, Lw0/f;->f()Lw0/f$b;

    iget-object v12, v10, Lw0/f;->L:Lw0/f$b;

    iput-object v8, v12, Lw0/f$b;->g:Ljava/util/ArrayList;

    iput-object v11, v12, Lw0/f$b;->h:Ljava/util/ArrayList;

    .line 12
    :cond_1d
    iget v8, v9, Lw0/x$a;->a:I

    packed-switch v8, :pswitch_data_1

    :pswitch_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {v7}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v9, Lw0/x$a;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_6
    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    iget-object v9, v9, Lw0/x$a;->h:Landroidx/lifecycle/c$c;

    invoke-virtual {v8, v10, v9}, Lw0/q;->a0(Lw0/f;Landroidx/lifecycle/c$c;)V

    goto/16 :goto_17

    :pswitch_7
    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    goto :goto_16

    :pswitch_8
    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    const/4 v10, 0x0

    :goto_16
    invoke-virtual {v8, v10}, Lw0/q;->b0(Lw0/f;)V

    goto/16 :goto_17

    :pswitch_9
    iget v8, v9, Lw0/x$a;->d:I

    iget v11, v9, Lw0/x$a;->e:I

    iget v12, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v8, v11, v12, v9}, Lw0/f;->W(IIII)V

    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    const/4 v9, 0x1

    invoke-virtual {v8, v10, v9}, Lw0/q;->Z(Lw0/f;Z)V

    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v8, v10}, Lw0/q;->g(Lw0/f;)V

    goto :goto_17

    :pswitch_a
    iget v8, v9, Lw0/x$a;->d:I

    iget v11, v9, Lw0/x$a;->e:I

    iget v12, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v8, v11, v12, v9}, Lw0/f;->W(IIII)V

    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v8, v10}, Lw0/q;->c(Lw0/f;)V

    goto :goto_17

    :pswitch_b
    iget v8, v9, Lw0/x$a;->d:I

    iget v11, v9, Lw0/x$a;->e:I

    iget v12, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v8, v11, v12, v9}, Lw0/f;->W(IIII)V

    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    const/4 v9, 0x1

    invoke-virtual {v8, v10, v9}, Lw0/q;->Z(Lw0/f;Z)V

    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v8, v10}, Lw0/q;->J(Lw0/f;)V

    goto :goto_17

    :pswitch_c
    iget v8, v9, Lw0/x$a;->d:I

    iget v11, v9, Lw0/x$a;->e:I

    iget v12, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v8, v11, v12, v9}, Lw0/f;->W(IIII)V

    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v8, v10}, Lw0/q;->d0(Lw0/f;)V

    goto :goto_17

    :pswitch_d
    iget v8, v9, Lw0/x$a;->d:I

    iget v11, v9, Lw0/x$a;->e:I

    iget v12, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v8, v11, v12, v9}, Lw0/f;->W(IIII)V

    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v8, v10}, Lw0/q;->a(Lw0/f;)Landroidx/fragment/app/k;

    goto :goto_17

    :pswitch_e
    iget v8, v9, Lw0/x$a;->d:I

    iget v11, v9, Lw0/x$a;->e:I

    iget v12, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v8, v11, v12, v9}, Lw0/f;->W(IIII)V

    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    const/4 v9, 0x1

    invoke-virtual {v8, v10, v9}, Lw0/q;->Z(Lw0/f;Z)V

    iget-object v8, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v8, v10}, Lw0/q;->U(Lw0/f;)V

    :goto_17
    add-int/lit8 v6, v6, -0x1

    const/4 v8, 0x1

    goto/16 :goto_13

    :cond_1e
    const/4 v6, 0x1

    .line 13
    invoke-virtual {v4, v6}, Lw0/a;->g(I)V

    .line 14
    iget-object v6, v4, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    :goto_18
    if-ge v8, v6, :cond_21

    iget-object v9, v4, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lw0/x$a;

    iget-object v10, v9, Lw0/x$a;->b:Lw0/f;

    if-eqz v10, :cond_20

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Lw0/f;->a0(Z)V

    iget v11, v4, Lw0/x;->f:I

    .line 15
    iget-object v12, v10, Lw0/f;->L:Lw0/f$b;

    if-nez v12, :cond_1f

    if-nez v11, :cond_1f

    goto :goto_19

    :cond_1f
    invoke-virtual {v10}, Lw0/f;->f()Lw0/f$b;

    iget-object v12, v10, Lw0/f;->L:Lw0/f$b;

    iput v11, v12, Lw0/f$b;->f:I

    .line 16
    :goto_19
    iget-object v11, v4, Lw0/x;->n:Ljava/util/ArrayList;

    iget-object v12, v4, Lw0/x;->o:Ljava/util/ArrayList;

    .line 17
    invoke-virtual {v10}, Lw0/f;->f()Lw0/f$b;

    iget-object v13, v10, Lw0/f;->L:Lw0/f$b;

    iput-object v11, v13, Lw0/f$b;->g:Ljava/util/ArrayList;

    iput-object v12, v13, Lw0/f$b;->h:Ljava/util/ArrayList;

    .line 18
    :cond_20
    iget v11, v9, Lw0/x$a;->a:I

    packed-switch v11, :pswitch_data_2

    :pswitch_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {v7}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v9, Lw0/x$a;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_10
    iget-object v11, v4, Lw0/a;->q:Lw0/q;

    iget-object v9, v9, Lw0/x$a;->i:Landroidx/lifecycle/c$c;

    invoke-virtual {v11, v10, v9}, Lw0/q;->a0(Lw0/f;Landroidx/lifecycle/c$c;)V

    goto/16 :goto_1b

    :pswitch_11
    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    const/4 v10, 0x0

    goto :goto_1a

    :pswitch_12
    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    :goto_1a
    invoke-virtual {v9, v10}, Lw0/q;->b0(Lw0/f;)V

    goto/16 :goto_1b

    :pswitch_13
    iget v11, v9, Lw0/x$a;->d:I

    iget v12, v9, Lw0/x$a;->e:I

    iget v13, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v11, v12, v13, v9}, Lw0/f;->W(IIII)V

    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Lw0/q;->Z(Lw0/f;Z)V

    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v9, v10}, Lw0/q;->c(Lw0/f;)V

    goto :goto_1b

    :pswitch_14
    iget v11, v9, Lw0/x$a;->d:I

    iget v12, v9, Lw0/x$a;->e:I

    iget v13, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v11, v12, v13, v9}, Lw0/f;->W(IIII)V

    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v9, v10}, Lw0/q;->g(Lw0/f;)V

    goto :goto_1b

    :pswitch_15
    iget v11, v9, Lw0/x$a;->d:I

    iget v12, v9, Lw0/x$a;->e:I

    iget v13, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v11, v12, v13, v9}, Lw0/f;->W(IIII)V

    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Lw0/q;->Z(Lw0/f;Z)V

    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v9, v10}, Lw0/q;->d0(Lw0/f;)V

    goto :goto_1b

    :pswitch_16
    iget v11, v9, Lw0/x$a;->d:I

    iget v12, v9, Lw0/x$a;->e:I

    iget v13, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v11, v12, v13, v9}, Lw0/f;->W(IIII)V

    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v9, v10}, Lw0/q;->J(Lw0/f;)V

    goto :goto_1b

    :pswitch_17
    iget v11, v9, Lw0/x$a;->d:I

    iget v12, v9, Lw0/x$a;->e:I

    iget v13, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v11, v12, v13, v9}, Lw0/f;->W(IIII)V

    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v9, v10}, Lw0/q;->U(Lw0/f;)V

    goto :goto_1b

    :pswitch_18
    iget v11, v9, Lw0/x$a;->d:I

    iget v12, v9, Lw0/x$a;->e:I

    iget v13, v9, Lw0/x$a;->f:I

    iget v9, v9, Lw0/x$a;->g:I

    invoke-virtual {v10, v11, v12, v13, v9}, Lw0/f;->W(IIII)V

    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Lw0/q;->Z(Lw0/f;Z)V

    iget-object v9, v4, Lw0/a;->q:Lw0/q;

    invoke-virtual {v9, v10}, Lw0/q;->a(Lw0/f;)Landroidx/fragment/app/k;

    :goto_1b
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_18

    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_12

    :cond_22
    move-object/from16 v5, p2

    add-int/lit8 v2, v1, -0x1

    .line 19
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    move/from16 v4, p3

    :goto_1c
    if-ge v4, v1, :cond_27

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lw0/a;

    if-eqz v2, :cond_24

    iget-object v7, v6, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    :goto_1d
    if-ltz v7, :cond_26

    iget-object v8, v6, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lw0/x$a;

    iget-object v8, v8, Lw0/x$a;->b:Lw0/f;

    if-eqz v8, :cond_23

    invoke-virtual {v0, v8}, Lw0/q;->f(Lw0/f;)Landroidx/fragment/app/k;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/fragment/app/k;->k()V

    :cond_23
    add-int/lit8 v7, v7, -0x1

    goto :goto_1d

    :cond_24
    iget-object v6, v6, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_25
    :goto_1e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_26

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lw0/x$a;

    iget-object v7, v7, Lw0/x$a;->b:Lw0/f;

    if-eqz v7, :cond_25

    invoke-virtual {v0, v7}, Lw0/q;->f(Lw0/f;)Landroidx/fragment/app/k;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/fragment/app/k;->k()V

    goto :goto_1e

    :cond_26
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_27
    iget v4, v0, Lw0/q;->o:I

    const/4 v6, 0x1

    invoke-virtual {v0, v4, v6}, Lw0/q;->P(IZ)V

    .line 20
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    move/from16 v6, p3

    :goto_1f
    if-ge v6, v1, :cond_2a

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lw0/a;

    iget-object v7, v7, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_28
    :goto_20
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_29

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lw0/x$a;

    iget-object v8, v8, Lw0/x$a;->b:Lw0/f;

    if-eqz v8, :cond_28

    iget-object v8, v8, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v8, :cond_28

    .line 21
    invoke-virtual/range {p0 .. p0}, Lw0/q;->I()Lw0/f0;

    move-result-object v9

    invoke-static {v8, v9}, Landroidx/fragment/app/l;->g(Landroid/view/ViewGroup;Lw0/f0;)Landroidx/fragment/app/l;

    move-result-object v8

    .line 22
    invoke-virtual {v4, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_29
    add-int/lit8 v6, v6, 0x1

    goto :goto_1f

    .line 23
    :cond_2a
    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/l;

    .line 24
    iput-boolean v2, v4, Landroidx/fragment/app/l;->d:Z

    .line 25
    invoke-virtual {v4}, Landroidx/fragment/app/l;->h()V

    invoke-virtual {v4}, Landroidx/fragment/app/l;->c()V

    goto :goto_21

    :cond_2b
    move/from16 v0, p3

    :goto_22
    if-ge v0, v1, :cond_2d

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lw0/a;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2c

    iget v4, v2, Lw0/a;->s:I

    if-ltz v4, :cond_2c

    const/4 v4, -0x1

    iput v4, v2, Lw0/a;->s:I

    .line 26
    :cond_2c
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    :cond_2d
    return-void

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_e
        :pswitch_5
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_18
        :pswitch_f
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
    .end packed-switch
.end method

.method public D(Ljava/lang/String;)Lw0/f;
    .locals 0

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0, p1}, Ls/e;->f(Ljava/lang/String;)Lw0/f;

    move-result-object p0

    return-object p0
.end method

.method public E(I)Lw0/f;
    .locals 3

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    .line 1
    iget-object v0, p0, Ls/e;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    iget-object v1, p0, Ls/e;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lw0/f;

    if-eqz v1, :cond_0

    iget v2, v1, Lw0/f;->z:I

    if-ne v2, p1, :cond_0

    goto :goto_0

    :cond_1
    iget-object p0, p0, Ls/e;->b:Ljava/lang/Object;

    check-cast p0, Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/k;

    if-eqz v0, :cond_2

    .line 2
    iget-object v1, v0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 3
    iget v0, v1, Lw0/f;->z:I

    if-ne v0, p1, :cond_2

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public F(Ljava/lang/String;)Lw0/f;
    .locals 3

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_1

    .line 1
    iget-object v0, p0, Ls/e;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    iget-object v1, p0, Ls/e;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lw0/f;

    if-eqz v1, :cond_0

    iget-object v2, v1, Lw0/f;->B:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_3

    iget-object p0, p0, Ls/e;->b:Ljava/lang/Object;

    check-cast p0, Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/k;

    if-eqz v0, :cond_2

    .line 2
    iget-object v1, v0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 3
    iget-object v0, v1, Lw0/f;->B:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public final G(Lw0/f;)Landroid/view/ViewGroup;
    .locals 2

    iget-object v0, p1, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget v0, p1, Lw0/f;->A:I

    const/4 v1, 0x0

    if-gtz v0, :cond_1

    return-object v1

    :cond_1
    iget-object v0, p0, Lw0/q;->q:Lw0/j;

    invoke-virtual {v0}, Lw0/j;->g()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lw0/q;->q:Lw0/j;

    iget p1, p1, Lw0/f;->A:I

    invoke-virtual {p0, p1}, Lw0/j;->f(I)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    return-object p0

    :cond_2
    return-object v1
.end method

.method public H()Lw0/m;
    .locals 1

    iget-object v0, p0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    iget-object p0, v0, Lw0/f;->v:Lw0/q;

    invoke-virtual {p0}, Lw0/q;->H()Lw0/m;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p0, p0, Lw0/q;->t:Lw0/m;

    return-object p0
.end method

.method public I()Lw0/f0;
    .locals 1

    iget-object v0, p0, Lw0/q;->r:Lw0/f;

    if-eqz v0, :cond_0

    iget-object p0, v0, Lw0/f;->v:Lw0/q;

    invoke-virtual {p0}, Lw0/q;->I()Lw0/f0;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p0, p0, Lw0/q;->u:Lw0/f0;

    return-object p0
.end method

.method public J(Lw0/f;)V
    .locals 2

    const/4 v0, 0x2

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hide: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, p1, Lw0/f;->C:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lw0/f;->C:Z

    iget-boolean v1, p1, Lw0/f;->M:Z

    xor-int/2addr v0, v1

    iput-boolean v0, p1, Lw0/f;->M:Z

    invoke-virtual {p0, p1}, Lw0/q;->c0(Lw0/f;)V

    :cond_1
    return-void
.end method

.method public final L(Lw0/f;)Z
    .locals 4

    iget-object p0, p1, Lw0/f;->x:Lw0/q;

    .line 1
    iget-object p1, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p1}, Ls/e;->i()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lw0/f;

    if-eqz v2, :cond_1

    invoke-virtual {p0, v2}, Lw0/q;->L(Lw0/f;)Z

    move-result v1

    :cond_1
    if-eqz v1, :cond_0

    move v0, v3

    :cond_2
    return v0
.end method

.method public M(Lw0/f;)Z
    .locals 1

    const/4 p0, 0x1

    if-nez p1, :cond_0

    return p0

    .line 1
    :cond_0
    iget-boolean v0, p1, Lw0/f;->F:Z

    if-eqz v0, :cond_1

    iget-object v0, p1, Lw0/f;->v:Lw0/q;

    if-eqz v0, :cond_2

    iget-object p1, p1, Lw0/f;->y:Lw0/f;

    invoke-virtual {v0, p1}, Lw0/q;->M(Lw0/f;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :cond_2
    :goto_0
    return p0
.end method

.method public N(Lw0/f;)Z
    .locals 3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p1, Lw0/f;->v:Lw0/q;

    .line 1
    iget-object v2, v1, Lw0/q;->s:Lw0/f;

    .line 2
    invoke-virtual {p1, v2}, Lw0/f;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, v1, Lw0/q;->r:Lw0/f;

    invoke-virtual {p0, p1}, Lw0/q;->N(Lw0/f;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public O()Z
    .locals 1

    iget-boolean v0, p0, Lw0/q;->A:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lw0/q;->B:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public P(IZ)V
    .locals 4

    iget-object v0, p0, Lw0/q;->p:Lw0/n;

    if-nez v0, :cond_1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "No activity"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    if-nez p2, :cond_2

    iget p2, p0, Lw0/q;->o:I

    if-ne p1, p2, :cond_2

    return-void

    :cond_2
    iput p1, p0, Lw0/q;->o:I

    iget-object p1, p0, Lw0/q;->c:Ls/e;

    .line 1
    iget-object p2, p1, Ls/e;->a:Ljava/lang/Object;

    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    iget-object v1, p1, Ls/e;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    iget-object v0, v0, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/k;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroidx/fragment/app/k;->k()V

    goto :goto_1

    :cond_4
    iget-object p2, p1, Ls/e;->b:Ljava/lang/Object;

    check-cast p2, Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/k;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroidx/fragment/app/k;->k()V

    .line 2
    iget-object v2, v0, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 3
    iget-boolean v3, v2, Lw0/f;->p:Z

    if-eqz v3, :cond_6

    invoke-virtual {v2}, Lw0/f;->z()Z

    move-result v2

    if-nez v2, :cond_6

    const/4 v1, 0x1

    :cond_6
    if-eqz v1, :cond_5

    invoke-virtual {p1, v0}, Ls/e;->n(Landroidx/fragment/app/k;)V

    goto :goto_2

    .line 4
    :cond_7
    invoke-virtual {p0}, Lw0/q;->e0()V

    iget-boolean p1, p0, Lw0/q;->z:Z

    if-eqz p1, :cond_8

    iget-object p1, p0, Lw0/q;->p:Lw0/n;

    if-eqz p1, :cond_8

    iget p2, p0, Lw0/q;->o:I

    const/4 v0, 0x7

    if-ne p2, v0, :cond_8

    invoke-virtual {p1}, Lw0/n;->k()V

    iput-boolean v1, p0, Lw0/q;->z:Z

    :cond_8
    return-void
.end method

.method public Q()V
    .locals 2

    iget-object v0, p0, Lw0/q;->p:Lw0/n;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lw0/q;->A:Z

    iput-boolean v0, p0, Lw0/q;->B:Z

    iget-object v1, p0, Lw0/q;->H:Lw0/t;

    .line 1
    iput-boolean v0, v1, Lw0/t;->h:Z

    .line 2
    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->l()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    if-eqz v0, :cond_1

    .line 3
    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0}, Lw0/q;->Q()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public R(Landroidx/fragment/app/k;)V
    .locals 2

    .line 1
    iget-object v0, p1, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 2
    iget-boolean v1, v0, Lw0/f;->J:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lw0/q;->b:Z

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lw0/q;->D:Z

    return-void

    :cond_0
    const/4 p0, 0x0

    iput-boolean p0, v0, Lw0/f;->J:Z

    invoke-virtual {p1}, Landroidx/fragment/app/k;->k()V

    :cond_1
    return-void
.end method

.method public S()Z
    .locals 8

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0}, Lw0/q;->A(Z)Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lw0/q;->z(Z)V

    iget-object v1, p0, Lw0/q;->s:Lw0/f;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lw0/f;->i()Lw0/q;

    move-result-object v1

    invoke-virtual {v1}, Lw0/q;->S()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v3, p0, Lw0/q;->E:Ljava/util/ArrayList;

    iget-object v4, p0, Lw0/q;->F:Ljava/util/ArrayList;

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lw0/q;->T(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_1

    iput-boolean v0, p0, Lw0/q;->b:Z

    :try_start_0
    iget-object v0, p0, Lw0/q;->E:Ljava/util/ArrayList;

    iget-object v2, p0, Lw0/q;->F:Ljava/util/ArrayList;

    invoke-virtual {p0, v0, v2}, Lw0/q;->V(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lw0/q;->d()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lw0/q;->d()V

    throw v0

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lw0/q;->f0()V

    invoke-virtual {p0}, Lw0/q;->v()V

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->c()V

    move v0, v1

    :goto_1
    return v0
.end method

.method public T(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;II)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lw0/a;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/lang/String;",
            "II)Z"
        }
    .end annotation

    const/4 v0, 0x1

    and-int/2addr p5, v0

    const/4 v1, 0x0

    if-eqz p5, :cond_0

    move p5, v0

    goto :goto_0

    :cond_0
    move p5, v1

    .line 1
    :goto_0
    iget-object v2, p0, Lw0/q;->d:Ljava/util/ArrayList;

    const/4 v3, -0x1

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_5

    :cond_1
    if-nez p3, :cond_3

    if-gez p4, :cond_3

    if-eqz p5, :cond_2

    move v3, v1

    goto/16 :goto_5

    :cond_2
    iget-object p3, p0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    add-int/2addr v3, p3

    goto :goto_5

    :cond_3
    iget-object v2, p0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v3

    :goto_1
    if-ltz v2, :cond_6

    iget-object v4, p0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw0/a;

    if-eqz p3, :cond_4

    .line 2
    iget-object v5, v4, Lw0/x;->i:Ljava/lang/String;

    .line 3
    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    if-ltz p4, :cond_5

    iget v4, v4, Lw0/a;->s:I

    if-ne p4, v4, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_6
    :goto_2
    if-gez v2, :cond_7

    goto :goto_4

    :cond_7
    if-eqz p5, :cond_b

    :goto_3
    if-lez v2, :cond_a

    iget-object p5, p0, Lw0/q;->d:Ljava/util/ArrayList;

    add-int/lit8 v3, v2, -0x1

    invoke-virtual {p5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lw0/a;

    if-eqz p3, :cond_8

    .line 4
    iget-object v4, p5, Lw0/x;->i:Ljava/lang/String;

    .line 5
    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    :cond_8
    if-ltz p4, :cond_a

    iget p5, p5, Lw0/a;->s:I

    if-ne p4, p5, :cond_a

    :cond_9
    move v2, v3

    goto :goto_3

    :cond_a
    :goto_4
    move v3, v2

    goto :goto_5

    :cond_b
    iget-object p3, p0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    add-int/2addr p3, v3

    if-ne v2, p3, :cond_c

    goto :goto_5

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_d
    :goto_5
    if-gez v3, :cond_e

    return v1

    .line 6
    :cond_e
    iget-object p3, p0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    sub-int/2addr p3, v0

    :goto_6
    if-lt p3, v3, :cond_f

    iget-object p4, p0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lw0/a;

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, -0x1

    goto :goto_6

    :cond_f
    return v0
.end method

.method public U(Lw0/f;)V
    .locals 3

    const/4 v0, 0x2

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "remove: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " nesting="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lw0/f;->u:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p1}, Lw0/f;->z()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iget-boolean v2, p1, Lw0/f;->D:Z

    if-eqz v2, :cond_1

    if-eqz v0, :cond_3

    :cond_1
    iget-object v0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v0, p1}, Ls/e;->p(Lw0/f;)V

    invoke-virtual {p0, p1}, Lw0/q;->L(Lw0/f;)Z

    move-result v0

    if-eqz v0, :cond_2

    iput-boolean v1, p0, Lw0/q;->z:Z

    :cond_2
    iput-boolean v1, p1, Lw0/f;->p:Z

    invoke-virtual {p0, p1}, Lw0/q;->c0(Lw0/f;)V

    :cond_3
    return-void
.end method

.method public final V(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lw0/a;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v0, v1, :cond_6

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_4

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lw0/a;

    iget-boolean v3, v3, Lw0/x;->p:Z

    if-nez v3, :cond_3

    if-eq v2, v1, :cond_1

    invoke-virtual {p0, p1, p2, v2, v1}, Lw0/q;->C(Ljava/util/ArrayList;Ljava/util/ArrayList;II)V

    :cond_1
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2

    :goto_1
    if-ge v2, v0, :cond_2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lw0/a;

    iget-boolean v3, v3, Lw0/x;->p:Z

    if-nez v3, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p1, p2, v1, v2}, Lw0/q;->C(Ljava/util/ArrayList;Ljava/util/ArrayList;II)V

    add-int/lit8 v1, v2, -0x1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-eq v2, v0, :cond_5

    invoke-virtual {p0, p1, p2, v2, v0}, Lw0/q;->C(Ljava/util/ArrayList;Ljava/util/ArrayList;II)V

    :cond_5
    return-void

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Internal error with the back stack records"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public W(Landroid/os/Parcelable;)V
    .locals 18

    move-object/from16 v0, p0

    if-nez p1, :cond_0

    return-void

    :cond_0
    move-object/from16 v1, p1

    check-cast v1, Lw0/s;

    iget-object v2, v1, Lw0/s;->d:Ljava/util/ArrayList;

    if-nez v2, :cond_1

    return-void

    :cond_1
    iget-object v3, v0, Lw0/q;->c:Ls/e;

    .line 1
    iget-object v4, v3, Ls/e;->c:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw0/w;

    iget-object v5, v3, Ls/e;->c:Ljava/lang/Object;

    check-cast v5, Ljava/util/HashMap;

    iget-object v6, v4, Lw0/w;->e:Ljava/lang/String;

    invoke-virtual {v5, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2
    :cond_2
    iget-object v2, v0, Lw0/q;->c:Ls/e;

    .line 3
    iget-object v2, v2, Ls/e;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 4
    iget-object v2, v1, Lw0/s;->e:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const-string v5, "): "

    const/4 v6, 0x2

    const-string v7, "FragmentManager"

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v8, v0, Lw0/q;->c:Ls/e;

    invoke-virtual {v8, v3, v4}, Ls/e;->q(Ljava/lang/String;Lw0/w;)Lw0/w;

    move-result-object v14

    if-eqz v14, :cond_3

    iget-object v3, v0, Lw0/q;->H:Lw0/t;

    iget-object v4, v14, Lw0/w;->e:Ljava/lang/String;

    .line 5
    iget-object v3, v3, Lw0/t;->c:Ljava/util/HashMap;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lw0/f;

    if-eqz v3, :cond_5

    .line 6
    invoke-static {v6}, Lw0/q;->K(I)Z

    move-result v4

    if-eqz v4, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "restoreSaveState: re-attaching retained "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    new-instance v4, Landroidx/fragment/app/k;

    iget-object v8, v0, Lw0/q;->m:Lw0/p;

    iget-object v9, v0, Lw0/q;->c:Ls/e;

    invoke-direct {v4, v8, v9, v3, v14}, Landroidx/fragment/app/k;-><init>(Lw0/p;Ls/e;Lw0/f;Lw0/w;)V

    goto :goto_2

    :cond_5
    new-instance v4, Landroidx/fragment/app/k;

    iget-object v10, v0, Lw0/q;->m:Lw0/p;

    iget-object v11, v0, Lw0/q;->c:Ls/e;

    iget-object v3, v0, Lw0/q;->p:Lw0/n;

    .line 7
    iget-object v3, v3, Lw0/n;->e:Landroid/content/Context;

    .line 8
    invoke-virtual {v3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v12

    invoke-virtual/range {p0 .. p0}, Lw0/q;->H()Lw0/m;

    move-result-object v13

    move-object v9, v4

    invoke-direct/range {v9 .. v14}, Landroidx/fragment/app/k;-><init>(Lw0/p;Ls/e;Ljava/lang/ClassLoader;Lw0/m;Lw0/w;)V

    .line 9
    :goto_2
    iget-object v3, v4, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 10
    iput-object v0, v3, Lw0/f;->v:Lw0/q;

    invoke-static {v6}, Lw0/q;->K(I)Z

    move-result v6

    if-eqz v6, :cond_6

    const-string v6, "restoreSaveState: active ("

    invoke-static {v6}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v3, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    iget-object v3, v0, Lw0/q;->p:Lw0/n;

    .line 11
    iget-object v3, v3, Lw0/n;->e:Landroid/content/Context;

    .line 12
    invoke-virtual {v3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroidx/fragment/app/k;->m(Ljava/lang/ClassLoader;)V

    iget-object v3, v0, Lw0/q;->c:Ls/e;

    invoke-virtual {v3, v4}, Ls/e;->m(Landroidx/fragment/app/k;)V

    iget v3, v0, Lw0/q;->o:I

    .line 13
    iput v3, v4, Landroidx/fragment/app/k;->e:I

    goto/16 :goto_1

    .line 14
    :cond_7
    iget-object v2, v0, Lw0/q;->H:Lw0/t;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    new-instance v3, Ljava/util/ArrayList;

    iget-object v2, v2, Lw0/t;->c:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 16
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lw0/f;

    iget-object v10, v0, Lw0/q;->c:Ls/e;

    iget-object v11, v3, Lw0/f;->i:Ljava/lang/String;

    .line 17
    iget-object v10, v10, Ls/e;->b:Ljava/lang/Object;

    check-cast v10, Ljava/util/HashMap;

    invoke-virtual {v10, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_9

    move v8, v9

    :cond_9
    if-nez v8, :cond_8

    .line 18
    invoke-static {v6}, Lw0/q;->K(I)Z

    move-result v8

    if-eqz v8, :cond_a

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Discarding retained Fragment "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " that was not found in the set of active Fragments "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Lw0/s;->e:Ljava/util/ArrayList;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    iget-object v8, v0, Lw0/q;->H:Lw0/t;

    invoke-virtual {v8, v3}, Lw0/t;->e(Lw0/f;)V

    iput-object v0, v3, Lw0/f;->v:Lw0/q;

    new-instance v8, Landroidx/fragment/app/k;

    iget-object v10, v0, Lw0/q;->m:Lw0/p;

    iget-object v11, v0, Lw0/q;->c:Ls/e;

    invoke-direct {v8, v10, v11, v3}, Landroidx/fragment/app/k;-><init>(Lw0/p;Ls/e;Lw0/f;)V

    .line 19
    iput v9, v8, Landroidx/fragment/app/k;->e:I

    .line 20
    invoke-virtual {v8}, Landroidx/fragment/app/k;->k()V

    iput-boolean v9, v3, Lw0/f;->p:Z

    invoke-virtual {v8}, Landroidx/fragment/app/k;->k()V

    goto :goto_3

    :cond_b
    iget-object v2, v0, Lw0/q;->c:Ls/e;

    iget-object v3, v1, Lw0/s;->f:Ljava/util/ArrayList;

    .line 21
    iget-object v10, v2, Ls/e;->a:Ljava/lang/Object;

    check-cast v10, Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->clear()V

    if-eqz v3, :cond_e

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v2, v10}, Ls/e;->f(Ljava/lang/String;)Lw0/f;

    move-result-object v11

    if-eqz v11, :cond_d

    invoke-static {v6}, Lw0/q;->K(I)Z

    move-result v12

    if-eqz v12, :cond_c

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "restoreSaveState: added ("

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    invoke-virtual {v2, v11}, Ls/e;->a(Lw0/f;)V

    goto :goto_4

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No instantiated fragment for ("

    const-string v2, ")"

    invoke-static {v1, v10, v2}, Ls/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 22
    :cond_e
    iget-object v2, v1, Lw0/s;->g:[Lw0/b;

    if-eqz v2, :cond_15

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v1, Lw0/s;->g:[Lw0/b;

    array-length v3, v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, v0, Lw0/q;->d:Ljava/util/ArrayList;

    move v2, v8

    :goto_5
    iget-object v3, v1, Lw0/s;->g:[Lw0/b;

    array-length v4, v3

    if-ge v2, v4, :cond_16

    aget-object v3, v3, v2

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    new-instance v4, Lw0/a;

    invoke-direct {v4, v0}, Lw0/a;-><init>(Lw0/q;)V

    move v10, v8

    move v11, v10

    .line 24
    :goto_6
    iget-object v12, v3, Lw0/b;->d:[I

    array-length v13, v12

    if-ge v10, v13, :cond_11

    new-instance v13, Lw0/x$a;

    invoke-direct {v13}, Lw0/x$a;-><init>()V

    add-int/lit8 v14, v10, 0x1

    aget v10, v12, v10

    iput v10, v13, Lw0/x$a;->a:I

    invoke-static {v6}, Lw0/q;->K(I)Z

    move-result v10

    if-eqz v10, :cond_f

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Instantiate "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v12, " op #"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " base fragment #"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v3, Lw0/b;->d:[I

    aget v12, v12, v14

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    invoke-static {}, Landroidx/lifecycle/c$c;->values()[Landroidx/lifecycle/c$c;

    move-result-object v10

    iget-object v12, v3, Lw0/b;->f:[I

    aget v12, v12, v11

    aget-object v10, v10, v12

    iput-object v10, v13, Lw0/x$a;->h:Landroidx/lifecycle/c$c;

    invoke-static {}, Landroidx/lifecycle/c$c;->values()[Landroidx/lifecycle/c$c;

    move-result-object v10

    iget-object v12, v3, Lw0/b;->g:[I

    aget v12, v12, v11

    aget-object v10, v10, v12

    iput-object v10, v13, Lw0/x$a;->i:Landroidx/lifecycle/c$c;

    iget-object v10, v3, Lw0/b;->d:[I

    add-int/lit8 v12, v14, 0x1

    aget v14, v10, v14

    if-eqz v14, :cond_10

    move v14, v9

    goto :goto_7

    :cond_10
    move v14, v8

    :goto_7
    iput-boolean v14, v13, Lw0/x$a;->c:Z

    add-int/lit8 v14, v12, 0x1

    aget v12, v10, v12

    iput v12, v13, Lw0/x$a;->d:I

    add-int/lit8 v15, v14, 0x1

    aget v14, v10, v14

    iput v14, v13, Lw0/x$a;->e:I

    add-int/lit8 v16, v15, 0x1

    aget v15, v10, v15

    iput v15, v13, Lw0/x$a;->f:I

    add-int/lit8 v17, v16, 0x1

    aget v10, v10, v16

    iput v10, v13, Lw0/x$a;->g:I

    iput v12, v4, Lw0/x;->b:I

    iput v14, v4, Lw0/x;->c:I

    iput v15, v4, Lw0/x;->d:I

    iput v10, v4, Lw0/x;->e:I

    invoke-virtual {v4, v13}, Lw0/x;->b(Lw0/x$a;)V

    add-int/lit8 v11, v11, 0x1

    move/from16 v10, v17

    goto/16 :goto_6

    :cond_11
    iget v10, v3, Lw0/b;->h:I

    iput v10, v4, Lw0/x;->f:I

    iget-object v10, v3, Lw0/b;->i:Ljava/lang/String;

    iput-object v10, v4, Lw0/x;->i:Ljava/lang/String;

    iput-boolean v9, v4, Lw0/x;->g:Z

    iget v10, v3, Lw0/b;->k:I

    iput v10, v4, Lw0/x;->j:I

    iget-object v10, v3, Lw0/b;->l:Ljava/lang/CharSequence;

    iput-object v10, v4, Lw0/x;->k:Ljava/lang/CharSequence;

    iget v10, v3, Lw0/b;->m:I

    iput v10, v4, Lw0/x;->l:I

    iget-object v10, v3, Lw0/b;->n:Ljava/lang/CharSequence;

    iput-object v10, v4, Lw0/x;->m:Ljava/lang/CharSequence;

    iget-object v10, v3, Lw0/b;->o:Ljava/util/ArrayList;

    iput-object v10, v4, Lw0/x;->n:Ljava/util/ArrayList;

    iget-object v10, v3, Lw0/b;->p:Ljava/util/ArrayList;

    iput-object v10, v4, Lw0/x;->o:Ljava/util/ArrayList;

    iget-boolean v10, v3, Lw0/b;->q:Z

    iput-boolean v10, v4, Lw0/x;->p:Z

    .line 25
    iget v10, v3, Lw0/b;->j:I

    iput v10, v4, Lw0/a;->s:I

    move v10, v8

    :goto_8
    iget-object v11, v3, Lw0/b;->e:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v10, v11, :cond_13

    iget-object v11, v3, Lw0/b;->e:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_12

    iget-object v12, v4, Lw0/x;->a:Ljava/util/ArrayList;

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lw0/x$a;

    .line 26
    iget-object v13, v0, Lw0/q;->c:Ls/e;

    invoke-virtual {v13, v11}, Ls/e;->f(Ljava/lang/String;)Lw0/f;

    move-result-object v11

    .line 27
    iput-object v11, v12, Lw0/x$a;->b:Lw0/f;

    :cond_12
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    :cond_13
    invoke-virtual {v4, v9}, Lw0/a;->g(I)V

    .line 28
    invoke-static {v6}, Lw0/q;->K(I)Z

    move-result v3

    if-eqz v3, :cond_14

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "restoreAllState: back stack #"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " (index "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v4, Lw0/a;->s:I

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Lw0/e0;

    invoke-direct {v3, v7}, Lw0/e0;-><init>(Ljava/lang/String;)V

    new-instance v10, Ljava/io/PrintWriter;

    invoke-direct {v10, v3}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    const-string v3, "  "

    invoke-virtual {v4, v3, v10, v8}, Lw0/a;->j(Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    invoke-virtual {v10}, Ljava/io/PrintWriter;->close()V

    :cond_14
    iget-object v3, v0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_5

    :cond_15
    iput-object v4, v0, Lw0/q;->d:Ljava/util/ArrayList;

    :cond_16
    iget-object v2, v0, Lw0/q;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    iget v3, v1, Lw0/s;->h:I

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    iget-object v2, v1, Lw0/s;->i:Ljava/lang/String;

    if-eqz v2, :cond_17

    .line 29
    iget-object v3, v0, Lw0/q;->c:Ls/e;

    invoke-virtual {v3, v2}, Ls/e;->f(Ljava/lang/String;)Lw0/f;

    move-result-object v2

    .line 30
    iput-object v2, v0, Lw0/q;->s:Lw0/f;

    invoke-virtual {v0, v2}, Lw0/q;->r(Lw0/f;)V

    :cond_17
    iget-object v2, v1, Lw0/s;->j:Ljava/util/ArrayList;

    if-eqz v2, :cond_18

    move v3, v8

    :goto_9
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_18

    iget-object v4, v0, Lw0/q;->j:Ljava/util/Map;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v6, v1, Lw0/s;->k:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lw0/c;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_18
    iget-object v2, v1, Lw0/s;->l:Ljava/util/ArrayList;

    if-eqz v2, :cond_19

    :goto_a
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v8, v3, :cond_19

    iget-object v3, v1, Lw0/s;->m:Ljava/util/ArrayList;

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    iget-object v4, v0, Lw0/q;->p:Lw0/n;

    .line 31
    iget-object v4, v4, Lw0/n;->e:Landroid/content/Context;

    .line 32
    invoke-virtual {v4}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    iget-object v4, v0, Lw0/q;->k:Ljava/util/Map;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    :cond_19
    new-instance v2, Ljava/util/ArrayDeque;

    iget-object v1, v1, Lw0/s;->n:Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayDeque;-><init>(Ljava/util/Collection;)V

    iput-object v2, v0, Lw0/q;->y:Ljava/util/ArrayDeque;

    return-void
.end method

.method public X()Landroid/os/Parcelable;
    .locals 12

    .line 1
    invoke-virtual {p0}, Lw0/q;->e()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/l;

    .line 2
    iget-boolean v4, v1, Landroidx/fragment/app/l;->e:Z

    if-eqz v4, :cond_0

    invoke-static {v3}, Lw0/q;->K(I)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "FragmentManager"

    const-string v4, "SpecialEffectsController: Forcing postponed operations"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iput-boolean v2, v1, Landroidx/fragment/app/l;->e:Z

    invoke-virtual {v1}, Landroidx/fragment/app/l;->c()V

    goto :goto_0

    .line 3
    :cond_2
    invoke-virtual {p0}, Lw0/q;->x()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lw0/q;->A(Z)Z

    iput-boolean v0, p0, Lw0/q;->A:Z

    iget-object v1, p0, Lw0/q;->H:Lw0/t;

    .line 4
    iput-boolean v0, v1, Lw0/t;->h:Z

    .line 5
    iget-object v0, p0, Lw0/q;->c:Ls/e;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    new-instance v1, Ljava/util/ArrayList;

    iget-object v4, v0, Ls/e;->b:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->size()I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v0, v0, Ls/e;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/k;

    if-eqz v4, :cond_3

    .line 7
    iget-object v5, v4, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 8
    invoke-virtual {v4}, Landroidx/fragment/app/k;->o()V

    iget-object v4, v5, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Lw0/q;->K(I)Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Saved state of "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v5, Lw0/f;->e:Landroid/os/Bundle;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "FragmentManager"

    invoke-static {v5, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 9
    :cond_4
    iget-object v0, p0, Lw0/q;->c:Ls/e;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    new-instance v4, Ljava/util/ArrayList;

    iget-object v0, v0, Ls/e;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 11
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_6

    invoke-static {v3}, Lw0/q;->K(I)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "FragmentManager"

    const-string v0, "saveAllState: no fragments!"

    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    return-object v5

    :cond_6
    iget-object v0, p0, Lw0/q;->c:Ls/e;

    .line 12
    iget-object v6, v0, Ls/e;->a:Ljava/lang/Object;

    check-cast v6, Ljava/util/ArrayList;

    monitor-enter v6

    :try_start_0
    iget-object v7, v0, Ls/e;->a:Ljava/lang/Object;

    check-cast v7, Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_7

    monitor-exit v6

    move-object v7, v5

    goto :goto_3

    :cond_7
    new-instance v7, Ljava/util/ArrayList;

    iget-object v8, v0, Ls/e;->a:Ljava/lang/Object;

    check-cast v8, Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v0, v0, Ls/e;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lw0/f;

    iget-object v9, v8, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Lw0/q;->K(I)Z

    move-result v9

    if-eqz v9, :cond_8

    const-string v9, "FragmentManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "saveAllState: adding fragment ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v8, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "): "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_9
    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    :goto_3
    iget-object v0, p0, Lw0/q;->d:Ljava/util/ArrayList;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_b

    new-array v5, v0, [Lw0/b;

    :goto_4
    if-ge v2, v0, :cond_b

    new-instance v6, Lw0/b;

    iget-object v8, p0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lw0/a;

    invoke-direct {v6, v8}, Lw0/b;-><init>(Lw0/a;)V

    aput-object v6, v5, v2

    invoke-static {v3}, Lw0/q;->K(I)Z

    move-result v6

    if-eqz v6, :cond_a

    const-string v6, "FragmentManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "saveAllState: adding back stack #"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ": "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_b
    new-instance v0, Lw0/s;

    invoke-direct {v0}, Lw0/s;-><init>()V

    iput-object v4, v0, Lw0/s;->d:Ljava/util/ArrayList;

    iput-object v1, v0, Lw0/s;->e:Ljava/util/ArrayList;

    iput-object v7, v0, Lw0/s;->f:Ljava/util/ArrayList;

    iput-object v5, v0, Lw0/s;->g:[Lw0/b;

    iget-object v1, p0, Lw0/q;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iput v1, v0, Lw0/s;->h:I

    iget-object v1, p0, Lw0/q;->s:Lw0/f;

    if-eqz v1, :cond_c

    iget-object v1, v1, Lw0/f;->i:Ljava/lang/String;

    iput-object v1, v0, Lw0/s;->i:Ljava/lang/String;

    :cond_c
    iget-object v1, v0, Lw0/s;->j:Ljava/util/ArrayList;

    iget-object v2, p0, Lw0/q;->j:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v0, Lw0/s;->k:Ljava/util/ArrayList;

    iget-object v2, p0, Lw0/q;->j:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v0, Lw0/s;->l:Ljava/util/ArrayList;

    iget-object v2, p0, Lw0/q;->k:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v0, Lw0/s;->m:Ljava/util/ArrayList;

    iget-object v2, p0, Lw0/q;->k:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, Ljava/util/ArrayList;

    iget-object p0, p0, Lw0/q;->y:Ljava/util/ArrayDeque;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lw0/s;->n:Ljava/util/ArrayList;

    return-object v0

    :catchall_0
    move-exception p0

    .line 14
    :try_start_1
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public Y()V
    .locals 3

    iget-object v0, p0, Lw0/q;->a:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    iget-object v1, p0, Lw0/q;->p:Lw0/n;

    .line 1
    iget-object v1, v1, Lw0/n;->f:Landroid/os/Handler;

    .line 2
    iget-object v2, p0, Lw0/q;->I:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lw0/q;->p:Lw0/n;

    .line 3
    iget-object v1, v1, Lw0/n;->f:Landroid/os/Handler;

    .line 4
    iget-object v2, p0, Lw0/q;->I:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Lw0/q;->f0()V

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public Z(Lw0/f;Z)V
    .locals 0

    invoke-virtual {p0, p1}, Lw0/q;->G(Lw0/f;)Landroid/view/ViewGroup;

    move-result-object p0

    if-eqz p0, :cond_0

    instance-of p1, p0, Lw0/k;

    if-eqz p1, :cond_0

    check-cast p0, Lw0/k;

    xor-int/lit8 p1, p2, 0x1

    invoke-virtual {p0, p1}, Lw0/k;->setDrawDisappearingViewsLast(Z)V

    :cond_0
    return-void
.end method

.method public a(Lw0/f;)Landroidx/fragment/app/k;
    .locals 3

    iget-object v0, p1, Lw0/f;->P:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {p1, v0}, Lx0/b;->d(Lw0/f;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x2

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "add: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-virtual {p0, p1}, Lw0/q;->f(Lw0/f;)Landroidx/fragment/app/k;

    move-result-object v0

    iput-object p0, p1, Lw0/f;->v:Lw0/q;

    iget-object v1, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v1, v0}, Ls/e;->m(Landroidx/fragment/app/k;)V

    iget-boolean v1, p1, Lw0/f;->D:Z

    if-nez v1, :cond_3

    iget-object v1, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v1, p1}, Ls/e;->a(Lw0/f;)V

    const/4 v1, 0x0

    iput-boolean v1, p1, Lw0/f;->p:Z

    iget-object v2, p1, Lw0/f;->I:Landroid/view/View;

    if-nez v2, :cond_2

    iput-boolean v1, p1, Lw0/f;->M:Z

    :cond_2
    invoke-virtual {p0, p1}, Lw0/q;->L(Lw0/f;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    iput-boolean p1, p0, Lw0/q;->z:Z

    :cond_3
    return-object v0
.end method

.method public a0(Lw0/f;Landroidx/lifecycle/c$c;)V
    .locals 2

    iget-object v0, p1, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lw0/q;->D(Ljava/lang/String;)Lw0/f;

    move-result-object v0

    invoke-virtual {p1, v0}, Lw0/f;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lw0/f;->w:Lw0/n;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lw0/f;->v:Lw0/q;

    if-ne v0, p0, :cond_1

    :cond_0
    iput-object p2, p1, Lw0/f;->Q:Landroidx/lifecycle/c$c;

    return-void

    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Fragment "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not an active fragment of FragmentManager "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public b(Lw0/n;Lw0/j;Lw0/f;)V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SyntheticAccessor"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lw0/n<",
            "*>;",
            "Lw0/j;",
            "Lw0/f;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lw0/q;->p:Lw0/n;

    if-nez v0, :cond_c

    iput-object p1, p0, Lw0/q;->p:Lw0/n;

    iput-object p2, p0, Lw0/q;->q:Lw0/j;

    iput-object p3, p0, Lw0/q;->r:Lw0/f;

    if-eqz p3, :cond_0

    new-instance p2, Lw0/q$e;

    invoke-direct {p2, p0, p3}, Lw0/q$e;-><init>(Lw0/q;Lw0/f;)V

    goto :goto_0

    .line 1
    :cond_0
    instance-of p2, p1, Lw0/u;

    if-eqz p2, :cond_1

    move-object p2, p1

    check-cast p2, Lw0/u;

    .line 2
    :goto_0
    iget-object v0, p0, Lw0/q;->n:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 3
    :cond_1
    iget-object p2, p0, Lw0/q;->r:Lw0/f;

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Lw0/q;->f0()V

    :cond_2
    instance-of p2, p1, Lc/c;

    if-eqz p2, :cond_5

    move-object p2, p1

    check-cast p2, Lc/c;

    invoke-interface {p2}, Lc/c;->c()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    iput-object v0, p0, Lw0/q;->g:Landroidx/activity/OnBackPressedDispatcher;

    if-eqz p3, :cond_3

    move-object p2, p3

    :cond_3
    iget-object v1, p0, Lw0/q;->h:Lc/b;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    invoke-interface {p2}, Lz0/h;->a()Landroidx/lifecycle/c;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Landroidx/lifecycle/e;

    .line 5
    iget-object v2, v2, Landroidx/lifecycle/e;->b:Landroidx/lifecycle/c$c;

    .line 6
    sget-object v3, Landroidx/lifecycle/c$c;->d:Landroidx/lifecycle/c$c;

    if-ne v2, v3, :cond_4

    goto :goto_1

    :cond_4
    new-instance v2, Landroidx/activity/OnBackPressedDispatcher$LifecycleOnBackPressedCancellable;

    invoke-direct {v2, v0, p2, v1}, Landroidx/activity/OnBackPressedDispatcher$LifecycleOnBackPressedCancellable;-><init>(Landroidx/activity/OnBackPressedDispatcher;Landroidx/lifecycle/c;Lc/b;)V

    .line 7
    iget-object p2, v1, Lc/b;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p2, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_1
    if-eqz p3, :cond_7

    .line 8
    iget-object p1, p3, Lw0/f;->v:Lw0/q;

    .line 9
    iget-object p1, p1, Lw0/q;->H:Lw0/t;

    .line 10
    iget-object p2, p1, Lw0/t;->d:Ljava/util/HashMap;

    iget-object v0, p3, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lw0/t;

    if-nez p2, :cond_6

    new-instance p2, Lw0/t;

    iget-boolean v0, p1, Lw0/t;->f:Z

    invoke-direct {p2, v0}, Lw0/t;-><init>(Z)V

    iget-object p1, p1, Lw0/t;->d:Ljava/util/HashMap;

    iget-object v0, p3, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    :cond_6
    iput-object p2, p0, Lw0/q;->H:Lw0/t;

    goto :goto_3

    :cond_7
    instance-of p2, p1, Lz0/s;

    if-eqz p2, :cond_8

    check-cast p1, Lz0/s;

    invoke-interface {p1}, Lz0/s;->h()Lz0/r;

    move-result-object p1

    .line 12
    new-instance p2, Lz0/q;

    sget-object v0, Lw0/t;->i:Lz0/q$b;

    invoke-direct {p2, p1, v0}, Lz0/q;-><init>(Lz0/r;Lz0/q$b;)V

    const-class p1, Lw0/t;

    invoke-virtual {p2, p1}, Lz0/q;->a(Ljava/lang/Class;)Lz0/o;

    move-result-object p1

    check-cast p1, Lw0/t;

    goto :goto_2

    .line 13
    :cond_8
    new-instance p1, Lw0/t;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lw0/t;-><init>(Z)V

    :goto_2
    iput-object p1, p0, Lw0/q;->H:Lw0/t;

    :goto_3
    iget-object p1, p0, Lw0/q;->H:Lw0/t;

    invoke-virtual {p0}, Lw0/q;->O()Z

    move-result p2

    .line 14
    iput-boolean p2, p1, Lw0/t;->h:Z

    .line 15
    iget-object p1, p0, Lw0/q;->c:Ls/e;

    iget-object p2, p0, Lw0/q;->H:Lw0/t;

    .line 16
    iput-object p2, p1, Ls/e;->d:Ljava/lang/Object;

    .line 17
    iget-object p1, p0, Lw0/q;->p:Lw0/n;

    instance-of p2, p1, Ld1/b;

    if-eqz p2, :cond_9

    if-nez p3, :cond_9

    check-cast p1, Ld1/b;

    invoke-interface {p1}, Ld1/b;->d()Landroidx/savedstate/a;

    move-result-object p1

    new-instance p2, Lw0/g;

    invoke-direct {p2, p0}, Lw0/g;-><init>(Lw0/q;)V

    const-string v0, "android:support:fragments"

    invoke-virtual {p1, v0, p2}, Landroidx/savedstate/a;->b(Ljava/lang/String;Landroidx/savedstate/a$b;)V

    invoke-virtual {p1, v0}, Landroidx/savedstate/a;->a(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lw0/q;->W(Landroid/os/Parcelable;)V

    :cond_9
    iget-object p1, p0, Lw0/q;->p:Lw0/n;

    instance-of p2, p1, Le/d;

    if-eqz p2, :cond_b

    check-cast p1, Le/d;

    invoke-interface {p1}, Le/d;->e()Landroidx/activity/result/a;

    move-result-object p1

    if-eqz p3, :cond_a

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p3, Lw0/f;->i:Ljava/lang/String;

    const-string v0, ":"

    invoke-static {p2, p3, v0}, Ls/b;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_4

    :cond_a
    const-string p2, ""

    :goto_4
    const-string p3, "FragmentManager:"

    invoke-static {p3, p2}, Ll/f;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "StartActivityForResult"

    invoke-static {p2, p3}, Ll/f;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lf/c;

    invoke-direct {v0}, Lf/c;-><init>()V

    new-instance v1, Lw0/q$f;

    invoke-direct {v1, p0}, Lw0/q$f;-><init>(Lw0/q;)V

    invoke-virtual {p1, p3, v0, v1}, Landroidx/activity/result/a;->b(Ljava/lang/String;Lf/a;Le/b;)Le/c;

    move-result-object p3

    iput-object p3, p0, Lw0/q;->v:Le/c;

    const-string p3, "StartIntentSenderForResult"

    invoke-static {p2, p3}, Ll/f;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lw0/q$i;

    invoke-direct {v0}, Lw0/q$i;-><init>()V

    new-instance v1, Lw0/q$g;

    invoke-direct {v1, p0}, Lw0/q$g;-><init>(Lw0/q;)V

    invoke-virtual {p1, p3, v0, v1}, Landroidx/activity/result/a;->b(Ljava/lang/String;Lf/a;Le/b;)Le/c;

    move-result-object p3

    iput-object p3, p0, Lw0/q;->w:Le/c;

    const-string p3, "RequestPermissions"

    invoke-static {p2, p3}, Ll/f;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lf/b;

    invoke-direct {p3}, Lf/b;-><init>()V

    new-instance v0, Lw0/q$h;

    invoke-direct {v0, p0}, Lw0/q$h;-><init>(Lw0/q;)V

    invoke-virtual {p1, p2, p3, v0}, Landroidx/activity/result/a;->b(Ljava/lang/String;Lf/a;Le/b;)Le/c;

    move-result-object p1

    iput-object p1, p0, Lw0/q;->x:Le/c;

    :cond_b
    return-void

    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Already attached"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public b0(Lw0/f;)V
    .locals 3

    if-eqz p1, :cond_1

    iget-object v0, p1, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lw0/q;->D(Ljava/lang/String;)Lw0/f;

    move-result-object v0

    invoke-virtual {p1, v0}, Lw0/f;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lw0/f;->w:Lw0/n;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lw0/f;->v:Lw0/q;

    if-ne v0, p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Fragment "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not an active fragment of FragmentManager "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lw0/q;->s:Lw0/f;

    iput-object p1, p0, Lw0/q;->s:Lw0/f;

    invoke-virtual {p0, v0}, Lw0/q;->r(Lw0/f;)V

    iget-object p1, p0, Lw0/q;->s:Lw0/f;

    invoke-virtual {p0, p1}, Lw0/q;->r(Lw0/f;)V

    return-void
.end method

.method public c(Lw0/f;)V
    .locals 4

    const/4 v0, 0x2

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v1

    const-string v2, "FragmentManager"

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "attach: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v1, p1, Lw0/f;->D:Z

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    iput-boolean v1, p1, Lw0/f;->D:Z

    iget-boolean v1, p1, Lw0/f;->o:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v1, p1}, Ls/e;->a(Lw0/f;)V

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "add from attach: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-virtual {p0, p1}, Lw0/q;->L(Lw0/f;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    iput-boolean p1, p0, Lw0/q;->z:Z

    :cond_2
    return-void
.end method

.method public final c0(Lw0/f;)V
    .locals 2

    invoke-virtual {p0, p1}, Lw0/q;->G(Lw0/f;)Landroid/view/ViewGroup;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Lw0/f;->k()I

    move-result v0

    invoke-virtual {p1}, Lw0/f;->m()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1}, Lw0/f;->q()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p1}, Lw0/f;->r()I

    move-result v1

    add-int/2addr v1, v0

    if-lez v1, :cond_2

    const v0, 0x7f090204

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0, p1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lw0/f;

    .line 1
    iget-object p1, p1, Lw0/f;->L:Lw0/f$b;

    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    iget-boolean p1, p1, Lw0/f$b;->a:Z

    .line 2
    :goto_0
    invoke-virtual {p0, p1}, Lw0/f;->a0(Z)V

    :cond_2
    return-void
.end method

.method public final d()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lw0/q;->b:Z

    iget-object v0, p0, Lw0/q;->F:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object p0, p0, Lw0/q;->E:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public d0(Lw0/f;)V
    .locals 1

    const/4 p0, 0x2

    invoke-static {p0}, Lw0/q;->K(I)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "show: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FragmentManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean p0, p1, Lw0/f;->C:Z

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    iput-boolean p0, p1, Lw0/f;->C:Z

    iget-boolean p0, p1, Lw0/f;->M:Z

    xor-int/lit8 p0, p0, 0x1

    iput-boolean p0, p1, Lw0/f;->M:Z

    :cond_1
    return-void
.end method

.method public final e()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroidx/fragment/app/l;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v1}, Ls/e;->h()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/k;

    .line 1
    iget-object v2, v2, Landroidx/fragment/app/k;->c:Lw0/f;

    .line 2
    iget-object v2, v2, Lw0/f;->H:Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lw0/q;->I()Lw0/f0;

    move-result-object v3

    invoke-static {v2, v3}, Landroidx/fragment/app/l;->g(Landroid/view/ViewGroup;Lw0/f0;)Landroidx/fragment/app/l;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final e0()V
    .locals 2

    iget-object v0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v0}, Ls/e;->h()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/k;

    invoke-virtual {p0, v1}, Lw0/q;->R(Landroidx/fragment/app/k;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public f(Lw0/f;)Landroidx/fragment/app/k;
    .locals 3

    iget-object v0, p0, Lw0/q;->c:Ls/e;

    iget-object v1, p1, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ls/e;->k(Ljava/lang/String;)Landroidx/fragment/app/k;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Landroidx/fragment/app/k;

    iget-object v1, p0, Lw0/q;->m:Lw0/p;

    iget-object v2, p0, Lw0/q;->c:Ls/e;

    invoke-direct {v0, v1, v2, p1}, Landroidx/fragment/app/k;-><init>(Lw0/p;Ls/e;Lw0/f;)V

    iget-object p1, p0, Lw0/q;->p:Lw0/n;

    .line 1
    iget-object p1, p1, Lw0/n;->e:Landroid/content/Context;

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/fragment/app/k;->m(Ljava/lang/ClassLoader;)V

    iget p0, p0, Lw0/q;->o:I

    .line 3
    iput p0, v0, Landroidx/fragment/app/k;->e:I

    return-object v0
.end method

.method public final f0()V
    .locals 4

    iget-object v0, p0, Lw0/q;->a:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    iget-object p0, p0, Lw0/q;->h:Lc/b;

    .line 1
    iput-boolean v2, p0, Lc/b;->a:Z

    .line 2
    monitor-exit v0

    return-void

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lw0/q;->h:Lc/b;

    .line 3
    iget-object v1, p0, Lw0/q;->d:Ljava/util/ArrayList;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-lez v1, :cond_2

    .line 4
    iget-object v1, p0, Lw0/q;->r:Lw0/f;

    invoke-virtual {p0, v1}, Lw0/q;->N(Lw0/f;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    .line 5
    :goto_1
    iput-boolean v2, v0, Lc/b;->a:Z

    return-void

    :catchall_0
    move-exception p0

    .line 6
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public g(Lw0/f;)V
    .locals 4

    const/4 v0, 0x2

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v1

    const-string v2, "FragmentManager"

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "detach: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v1, p1, Lw0/f;->D:Z

    if-nez v1, :cond_3

    const/4 v1, 0x1

    iput-boolean v1, p1, Lw0/f;->D:Z

    iget-boolean v3, p1, Lw0/f;->o:Z

    if-eqz v3, :cond_3

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "remove from detach: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v0, p1}, Ls/e;->p(Lw0/f;)V

    invoke-virtual {p0, p1}, Lw0/q;->L(Lw0/f;)Z

    move-result v0

    if-eqz v0, :cond_2

    iput-boolean v1, p0, Lw0/q;->z:Z

    :cond_2
    invoke-virtual {p0, p1}, Lw0/q;->c0(Lw0/f;)V

    :cond_3
    return-void
.end method

.method public h(Landroid/content/res/Configuration;)V
    .locals 1

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->l()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    if-eqz v0, :cond_0

    .line 1
    invoke-virtual {v0, p1}, Lw0/f;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0, p1}, Lw0/q;->h(Landroid/content/res/Configuration;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public i(Landroid/view/MenuItem;)Z
    .locals 4

    iget v0, p0, Lw0/q;->o:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->l()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    if-eqz v0, :cond_1

    .line 1
    iget-boolean v3, v0, Lw0/f;->C:Z

    if-nez v3, :cond_2

    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0, p1}, Lw0/q;->i(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    return v1

    :cond_3
    return v2
.end method

.method public j()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lw0/q;->A:Z

    iput-boolean v0, p0, Lw0/q;->B:Z

    iget-object v1, p0, Lw0/q;->H:Lw0/t;

    .line 1
    iput-boolean v0, v1, Lw0/t;->h:Z

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Lw0/q;->u(I)V

    return-void
.end method

.method public k(Landroid/view/Menu;Landroid/view/MenuInflater;)Z
    .locals 7

    iget v0, p0, Lw0/q;->o:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    const/4 v0, 0x0

    iget-object v3, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v3}, Ls/e;->l()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v2

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lw0/f;

    if-eqz v5, :cond_1

    invoke-virtual {p0, v5}, Lw0/q;->M(Lw0/f;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1
    iget-boolean v6, v5, Lw0/f;->C:Z

    if-nez v6, :cond_2

    iget-object v6, v5, Lw0/f;->x:Lw0/q;

    invoke-virtual {v6, p1, p2}, Lw0/q;->k(Landroid/view/Menu;Landroid/view/MenuInflater;)Z

    move-result v6

    or-int/2addr v6, v2

    goto :goto_1

    :cond_2
    move v6, v2

    :goto_1
    if-eqz v6, :cond_1

    if-nez v0, :cond_3

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_3
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v4, v1

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lw0/q;->e:Ljava/util/ArrayList;

    if-eqz p1, :cond_7

    :goto_2
    iget-object p1, p0, Lw0/q;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v2, p1, :cond_7

    iget-object p1, p0, Lw0/q;->e:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw0/f;

    if-eqz v0, :cond_5

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    :cond_5
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_7
    iput-object v0, p0, Lw0/q;->e:Ljava/util/ArrayList;

    return v4
.end method

.method public l()V
    .locals 6

    const/4 v0, 0x1

    iput-boolean v0, p0, Lw0/q;->C:Z

    invoke-virtual {p0, v0}, Lw0/q;->A(Z)Z

    invoke-virtual {p0}, Lw0/q;->x()V

    .line 1
    iget-object v1, p0, Lw0/q;->p:Lw0/n;

    instance-of v2, v1, Lz0/s;

    if-eqz v2, :cond_0

    iget-object v0, p0, Lw0/q;->c:Ls/e;

    .line 2
    iget-object v0, v0, Ls/e;->d:Ljava/lang/Object;

    check-cast v0, Lw0/t;

    .line 3
    iget-boolean v0, v0, Lw0/t;->g:Z

    goto :goto_0

    .line 4
    :cond_0
    iget-object v1, v1, Lw0/n;->e:Landroid/content/Context;

    .line 5
    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v1

    xor-int/2addr v0, v1

    :cond_1
    :goto_0
    if-eqz v0, :cond_4

    iget-object v0, p0, Lw0/q;->j:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lw0/c;

    iget-object v1, v1, Lw0/c;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lw0/q;->c:Ls/e;

    .line 6
    iget-object v3, v3, Ls/e;->d:Ljava/lang/Object;

    check-cast v3, Lw0/t;

    .line 7
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x3

    .line 8
    invoke-static {v4}, Lw0/q;->K(I)Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Clearing non-config state for saved state of Fragment "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "FragmentManager"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    invoke-virtual {v3, v2}, Lw0/t;->d(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    const/4 v0, -0x1

    .line 9
    invoke-virtual {p0, v0}, Lw0/q;->u(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lw0/q;->p:Lw0/n;

    iput-object v0, p0, Lw0/q;->q:Lw0/j;

    iput-object v0, p0, Lw0/q;->r:Lw0/f;

    iget-object v1, p0, Lw0/q;->g:Landroidx/activity/OnBackPressedDispatcher;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lw0/q;->h:Lc/b;

    .line 10
    iget-object v1, v1, Lc/b;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/a;

    invoke-interface {v2}, Lc/a;->cancel()V

    goto :goto_2

    .line 11
    :cond_5
    iput-object v0, p0, Lw0/q;->g:Landroidx/activity/OnBackPressedDispatcher;

    :cond_6
    iget-object v0, p0, Lw0/q;->v:Le/c;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Le/c;->d()V

    iget-object v0, p0, Lw0/q;->w:Le/c;

    invoke-virtual {v0}, Le/c;->d()V

    iget-object p0, p0, Lw0/q;->x:Le/c;

    invoke-virtual {p0}, Le/c;->d()V

    :cond_7
    return-void
.end method

.method public m()V
    .locals 1

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->l()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lw0/f;->R()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public n(Z)V
    .locals 1

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->l()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    if-eqz v0, :cond_0

    .line 1
    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0, p1}, Lw0/q;->n(Z)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public o()V
    .locals 1

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->i()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lw0/f;->y()Z

    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0}, Lw0/q;->o()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public p(Landroid/view/MenuItem;)Z
    .locals 4

    iget v0, p0, Lw0/q;->o:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->l()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    if-eqz v0, :cond_1

    .line 1
    iget-boolean v3, v0, Lw0/f;->C:Z

    if-nez v3, :cond_2

    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0, p1}, Lw0/q;->p(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    return v1

    :cond_3
    return v2
.end method

.method public q(Landroid/view/Menu;)V
    .locals 2

    iget v0, p0, Lw0/q;->o:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->l()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    if-eqz v0, :cond_1

    .line 1
    iget-boolean v1, v0, Lw0/f;->C:Z

    if-nez v1, :cond_1

    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0, p1}, Lw0/q;->q(Landroid/view/Menu;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final r(Lw0/f;)V
    .locals 1

    if-eqz p1, :cond_1

    iget-object v0, p1, Lw0/f;->i:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lw0/q;->D(Ljava/lang/String;)Lw0/f;

    move-result-object p0

    invoke-virtual {p1, p0}, Lw0/f;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 1
    iget-object p0, p1, Lw0/f;->v:Lw0/q;

    invoke-virtual {p0, p1}, Lw0/q;->N(Lw0/f;)Z

    move-result p0

    iget-object v0, p1, Lw0/f;->n:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v0, p0, :cond_1

    :cond_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    iput-object p0, p1, Lw0/f;->n:Ljava/lang/Boolean;

    iget-object p0, p1, Lw0/f;->x:Lw0/q;

    .line 2
    invoke-virtual {p0}, Lw0/q;->f0()V

    iget-object p1, p0, Lw0/q;->s:Lw0/f;

    invoke-virtual {p0, p1}, Lw0/q;->r(Lw0/f;)V

    :cond_1
    return-void
.end method

.method public s(Z)V
    .locals 1

    iget-object p0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {p0}, Ls/e;->l()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/f;

    if-eqz v0, :cond_0

    .line 1
    iget-object v0, v0, Lw0/f;->x:Lw0/q;

    invoke-virtual {v0, p1}, Lw0/q;->s(Z)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public t(Landroid/view/Menu;)Z
    .locals 5

    iget v0, p0, Lw0/q;->o:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v0}, Ls/e;->l()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lw0/f;

    if-eqz v3, :cond_1

    invoke-virtual {p0, v3}, Lw0/q;->M(Lw0/f;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3, p1}, Lw0/f;->S(Landroid/view/Menu;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v1, v2

    goto :goto_0

    :cond_2
    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "FragmentManager{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lw0/q;->r:Lw0/f;

    const-string v2, "}"

    const-string v3, "{"

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lw0/q;->r:Lw0/f;

    :goto_0
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lw0/q;->p:Lw0/n;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lw0/q;->p:Lw0/n;

    goto :goto_0

    :cond_1
    const-string p0, "null"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    const-string p0, "}}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u(I)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p0, Lw0/q;->b:Z

    iget-object v2, p0, Lw0/q;->c:Ls/e;

    .line 1
    iget-object v2, v2, Ls/e;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/k;

    if-eqz v3, :cond_0

    .line 2
    iput p1, v3, Landroidx/fragment/app/k;->e:I

    goto :goto_0

    .line 3
    :cond_1
    invoke-virtual {p0, p1, v1}, Lw0/q;->P(IZ)V

    invoke-virtual {p0}, Lw0/q;->e()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/l;

    invoke-virtual {v2}, Landroidx/fragment/app/l;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_2
    iput-boolean v1, p0, Lw0/q;->b:Z

    invoke-virtual {p0, v0}, Lw0/q;->A(Z)Z

    return-void

    :catchall_0
    move-exception p1

    iput-boolean v1, p0, Lw0/q;->b:Z

    throw p1
.end method

.method public final v()V
    .locals 1

    iget-boolean v0, p0, Lw0/q;->D:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lw0/q;->D:Z

    invoke-virtual {p0}, Lw0/q;->e0()V

    :cond_0
    return-void
.end method

.method public w(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 4

    const-string v0, "    "

    invoke-static {p1, v0}, Ll/f;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lw0/q;->c:Ls/e;

    invoke-virtual {v1, p1, p2, p3, p4}, Ls/e;->e(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    iget-object p2, p0, Lw0/q;->e:Ljava/util/ArrayList;

    const/4 p4, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_0

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "Fragments Created Menus:"

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move v1, p4

    :goto_0
    if-ge v1, p2, :cond_0

    iget-object v2, p0, Lw0/q;->e:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lw0/f;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v3, "  #"

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(I)V

    const-string v3, ": "

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2}, Lw0/f;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lw0/q;->d:Ljava/util/ArrayList;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_1

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "Back Stack:"

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move v1, p4

    :goto_1
    if-ge v1, p2, :cond_1

    iget-object v2, p0, Lw0/q;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lw0/a;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v3, "  #"

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(I)V

    const-string v3, ": "

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2}, Lw0/a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 1
    invoke-virtual {v2, v0, p3, v3}, Lw0/a;->j(Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 2
    :cond_1
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Back Stack Index: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lw0/q;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object p2, p0, Lw0/q;->a:Ljava/util/ArrayList;

    monitor-enter p2

    :try_start_0
    iget-object v0, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "Pending Actions:"

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_2
    if-ge p4, v0, :cond_2

    iget-object v1, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lw0/q$k;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v2, "  #"

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(I)V

    const-string v2, ": "

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_2

    :cond_2
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "FragmentManager misc state:"

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mHost="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lw0/q;->p:Lw0/n;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mContainer="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lw0/q;->q:Lw0/j;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    iget-object p2, p0, Lw0/q;->r:Lw0/f;

    if-eqz p2, :cond_3

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mParent="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lw0/q;->r:Lw0/f;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_3
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mCurState="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget p2, p0, Lw0/q;->o:I

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(I)V

    const-string p2, " mStateSaved="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p2, p0, Lw0/q;->A:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Z)V

    const-string p2, " mStopped="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p2, p0, Lw0/q;->B:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Z)V

    const-string p2, " mDestroyed="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p2, p0, Lw0/q;->C:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Z)V

    iget-boolean p2, p0, Lw0/q;->z:Z

    if-eqz p2, :cond_4

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p1, "  mNeedMenuInvalidate="

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p0, p0, Lw0/q;->z:Z

    invoke-virtual {p3, p0}, Ljava/io/PrintWriter;->println(Z)V

    :cond_4
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public final x()V
    .locals 1

    invoke-virtual {p0}, Lw0/q;->e()Ljava/util/Set;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/l;

    invoke-virtual {v0}, Landroidx/fragment/app/l;->e()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public y(Lw0/q$k;Z)V
    .locals 2

    if-nez p2, :cond_3

    iget-object v0, p0, Lw0/q;->p:Lw0/n;

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lw0/q;->C:Z

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "FragmentManager has been destroyed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "FragmentManager has not been attached to a host."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1
    :cond_1
    invoke-virtual {p0}, Lw0/q;->O()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Can not perform this action after onSaveInstanceState"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2
    :cond_3
    :goto_0
    iget-object v0, p0, Lw0/q;->a:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lw0/q;->p:Lw0/n;

    if-nez v1, :cond_5

    if-eqz p2, :cond_4

    monitor-exit v0

    return-void

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Activity has been destroyed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    iget-object p2, p0, Lw0/q;->a:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lw0/q;->Y()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final z(Z)V
    .locals 2

    iget-boolean v0, p0, Lw0/q;->b:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lw0/q;->p:Lw0/n;

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lw0/q;->C:Z

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "FragmentManager has been destroyed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "FragmentManager has not been attached to a host."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lw0/q;->p:Lw0/n;

    .line 1
    iget-object v1, v1, Lw0/n;->f:Landroid/os/Handler;

    .line 2
    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_5

    if-nez p1, :cond_3

    .line 3
    invoke-virtual {p0}, Lw0/q;->O()Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Can not perform this action after onSaveInstanceState"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 4
    :cond_3
    :goto_0
    iget-object p1, p0, Lw0/q;->E:Ljava/util/ArrayList;

    if-nez p1, :cond_4

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lw0/q;->E:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lw0/q;->F:Ljava/util/ArrayList;

    :cond_4
    return-void

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Must be called from main thread of fragment host"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "FragmentManager is already executing transactions"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
