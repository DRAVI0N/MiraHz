.class public Lp3/c$o;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lp3/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "o"
.end annotation


# static fields
.field public static final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lp3/c$s;",
            ">;>;"
        }
    .end annotation
.end field

.field public static b:I

.field public static final c:Lp3/c$p;

.field public static final d:Lp3/c$p;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lp3/c$o;->a:Ljava/util/Map;

    const/4 v0, 0x4

    sput v0, Lp3/c$o;->b:I

    const-string v0, "sh"

    invoke-static {v0}, Lp3/c$o;->c(Ljava/lang/String;)Lp3/c$p;

    move-result-object v0

    sput-object v0, Lp3/c$o;->c:Lp3/c$p;

    const-string v0, "su"

    invoke-static {v0}, Lp3/c$o;->c(Ljava/lang/String;)Lp3/c$p;

    move-result-object v0

    sput-object v0, Lp3/c$o;->d:Lp3/c$p;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lp3/c$s;)V
    .locals 2

    .line 1
    const-class v0, Lp3/c$o;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, v1}, Lp3/c$o;->b(Lp3/c$s;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static b(Lp3/c$s;Z)V
    .locals 14

    sget-object v0, Lp3/c$o;->a:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    move-object v1, v0

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    array-length v0, v1

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_9

    aget-object v4, v1, v3

    sget-object v5, Lp3/c$o;->a:Ljava/util/Map;

    check-cast v5, Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    if-nez v5, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {v5}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    invoke-static {v4}, Lp3/c$q;->a(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_1

    sget v7, Lp3/c$o;->b:I

    goto :goto_1

    :cond_1
    move v7, v8

    :goto_1
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v8

    move v10, v2

    move v11, v10

    :goto_2
    if-ltz v9, :cond_5

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lp3/c$s;

    invoke-virtual {v12}, Lp3/c$d;->g()Z

    move-result v13

    if-eqz v13, :cond_3

    if-eq v12, p0, :cond_3

    if-eqz p1, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v10, v10, 0x1

    .line 1
    iget-boolean v12, v12, Lp3/c$s;->R:Z

    if-nez v12, :cond_4

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 2
    :cond_3
    :goto_3
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    sget-object v13, Lp3/c$o;->a:Ljava/util/Map;

    monitor-enter v13

    :try_start_1
    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    monitor-exit v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_4

    .line 3
    invoke-virtual {v12, v2}, Lp3/c$s;->p(Z)V

    :cond_4
    :goto_4
    add-int/lit8 v9, v9, -0x1

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 4
    :try_start_2
    monitor-exit v13
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_5
    if-le v10, v7, :cond_7

    if-le v11, v8, :cond_7

    add-int/lit8 v11, v11, -0x1

    sub-int/2addr v10, v7

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v8

    :goto_5
    if-ltz v9, :cond_7

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lp3/c$s;

    .line 5
    iget-boolean v11, v10, Lp3/c$s;->R:Z

    if-nez v11, :cond_6

    .line 6
    invoke-virtual {v10}, Lp3/c$d;->f()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    sget-object v11, Lp3/c$o;->a:Ljava/util/Map;

    monitor-enter v11

    :try_start_3
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    monitor-exit v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 7
    invoke-virtual {v10, v8}, Lp3/c$s;->p(Z)V

    add-int/lit8 v7, v7, -0x1

    if-nez v7, :cond_6

    goto :goto_6

    :catchall_1
    move-exception p0

    .line 8
    :try_start_4
    monitor-exit v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0

    :cond_6
    add-int/lit8 v9, v9, -0x1

    goto :goto_5

    :cond_7
    :goto_6
    sget-object v6, Lp3/c$o;->a:Ljava/util/Map;

    monitor-enter v6

    :try_start_5
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-nez v5, :cond_8

    move-object v5, v6

    check-cast v5, Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    monitor-exit v6

    :goto_7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :catchall_2
    move-exception p0

    monitor-exit v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0

    :cond_9
    return-void

    :catchall_3
    move-exception p0

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    throw p0
.end method

.method public static c(Ljava/lang/String;)Lp3/c$p;
    .locals 3

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "SH"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lp3/c$o;->c:Lp3/c$p;

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SU"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lp3/c$o;->d:Lp3/c$p;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    new-instance v0, Lp3/c$p;

    invoke-direct {v0, p0}, Lp3/c$p;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
