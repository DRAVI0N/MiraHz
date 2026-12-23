.class public final Lh3/c;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static b:Lh3/c;


# instance fields
.field public a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Le2/f;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lh3/c;->a:Ljava/util/List;

    .line 2
    invoke-virtual {p1}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object p2

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p2

    :goto_0
    invoke-virtual {p0, p2, p1}, Lh3/c;->d([Landroid/view/Display$Mode;Landroid/content/Context;)V

    const p2, 0x7f100057

    invoke-virtual {p1, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v1, Lr2/h;

    invoke-direct {v1}, Lr2/h;-><init>()V

    const v2, 0x7f1000c3

    invoke-virtual {p1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lh3/c;->a:Ljava/util/List;

    if-nez p0, :cond_1

    .line 3
    sget-object p0, Lr2/o;->a:Lr2/o;

    .line 4
    new-instance v2, Ljava/io/StringWriter;

    invoke-direct {v2}, Ljava/io/StringWriter;-><init>()V

    .line 5
    :try_start_0
    new-instance v3, Lz2/c;

    invoke-direct {v3, v2}, Lz2/c;-><init>(Ljava/io/Writer;)V

    .line 6
    iput-boolean v0, v3, Lz2/c;->l:Z

    .line 7
    invoke-virtual {v1, p0, v3}, Lr2/h;->e(Lr2/m;Lz2/c;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8
    invoke-virtual {v2}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 9
    new-instance p1, Lr2/n;

    invoke-direct {p1, p0, v0}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p1

    .line 10
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 11
    new-instance v3, Ljava/io/StringWriter;

    invoke-direct {v3}, Ljava/io/StringWriter;-><init>()V

    .line 12
    :try_start_1
    new-instance v4, Lz2/c;

    invoke-direct {v4, v3}, Lz2/c;-><init>(Ljava/io/Writer;)V

    .line 13
    iput-boolean v0, v4, Lz2/c;->l:Z

    .line 14
    invoke-virtual {v1, p0, v2, v4}, Lr2/h;->d(Ljava/lang/Object;Ljava/lang/reflect/Type;Lz2/c;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 15
    invoke-virtual {v3}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    .line 16
    :goto_1
    invoke-interface {p2, p1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :catch_1
    move-exception p0

    .line 17
    new-instance p1, Lr2/n;

    invoke-direct {p1, p0, v0}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p1
.end method

.method public constructor <init>(Landroid/content/Context;Le2/f;)V
    .locals 5

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lh3/c;->a:Ljava/util/List;

    const p2, 0x7f100057

    .line 19
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    new-instance v1, Lr2/h;

    invoke-direct {v1}, Lr2/h;-><init>()V

    const v2, 0x7f1000c3

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v2, "[]"

    invoke-interface {p2, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-class p2, Ljava/util/List;

    const/4 v2, 0x0

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 20
    :cond_0
    new-instance v3, Ljava/io/StringReader;

    invoke-direct {v3, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 21
    new-instance p1, Lz2/a;

    invoke-direct {p1, v3}, Lz2/a;-><init>(Ljava/io/Reader;)V

    .line 22
    iput-boolean v0, p1, Lz2/a;->e:Z

    const/4 v3, 0x1

    .line 23
    iput-boolean v3, p1, Lz2/a;->e:Z

    .line 24
    :try_start_0
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/AssertionError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    :try_start_1
    new-instance v4, Ly2/a;

    invoke-direct {v4, p2}, Ly2/a;-><init>(Ljava/lang/reflect/Type;)V

    .line 26
    invoke-virtual {v1, v4}, Lr2/h;->b(Ly2/a;)Lr2/x;

    move-result-object p2

    invoke-virtual {p2, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/AssertionError; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p2

    move v1, v0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto/16 :goto_4

    :catch_1
    move-exception p0

    :try_start_2
    new-instance p2, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AssertionError (GSON 2.8.9): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/AssertionError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, p0}, Ljava/lang/AssertionError;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw p2

    :catch_2
    move-exception p0

    new-instance p2, Lr2/n;

    invoke-direct {p2, p0, v3}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p2

    :catch_3
    move-exception p0

    new-instance p2, Lr2/n;

    invoke-direct {p2, p0, v3}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_4
    move-exception p2

    move v1, v3

    :goto_0
    if-eqz v1, :cond_4

    .line 27
    :goto_1
    iput-boolean v0, p1, Lz2/a;->e:Z

    if-eqz v2, :cond_2

    .line 28
    :try_start_3
    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object p1

    sget-object p2, Lz2/b;->m:Lz2/b;

    if-ne p1, p2, :cond_1

    goto :goto_2

    :cond_1
    new-instance p0, Lr2/n;

    const-string p1, "JSON document was not fully consumed."

    invoke-direct {p0, p1, v0}, Lr2/n;-><init>(Ljava/lang/String;I)V

    throw p0
    :try_end_3
    .catch Lz2/d; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_5

    :catch_5
    move-exception p0

    new-instance p1, Lr2/n;

    invoke-direct {p1, p0, v0}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p1

    :catch_6
    move-exception p0

    new-instance p1, Lr2/n;

    invoke-direct {p1, p0, v3}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p1

    :cond_2
    :goto_2
    const-string p1, "gson.fromJson<List<Int>>\u2026:class.java\n            )"

    .line 29
    invoke-static {v2, p1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    new-instance p1, Ljava/util/ArrayList;

    const/16 p2, 0xa

    invoke-static {v2, p2}, Lr3/d;->v(Ljava/lang/Iterable;I)I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 30
    :cond_3
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 31
    iput-object p2, p0, Lh3/c;->a:Ljava/util/List;

    return-void

    .line 32
    :cond_4
    :try_start_4
    new-instance p0, Lr2/n;

    invoke-direct {p0, p2, v3}, Lr2/n;-><init>(Ljava/lang/Throwable;I)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 33
    :goto_4
    iput-boolean v0, p1, Lz2/a;->e:Z

    .line 34
    throw p0
.end method


# virtual methods
.method public final a(I)I
    .locals 2

    iget-object v0, p0, Lh3/c;->a:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne p1, v0, :cond_0

    const p0, 0x7f060067

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lh3/c;->a:Ljava/util/List;

    invoke-static {p0}, Lr3/g;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-ne p1, p0, :cond_1

    const p0, 0x7f060063

    goto :goto_0

    :cond_1
    if-gtz p1, :cond_2

    const p0, 0x7f06001d

    goto :goto_0

    :cond_2
    const p0, 0x7f06008a

    :goto_0
    return p0
.end method

.method public final b()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lh3/c;->a:Ljava/util/List;

    invoke-static {p0}, Lr3/g;->A(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final c(ILandroid/content/Context;)Ljava/lang/String;
    .locals 0

    if-lez p1, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "Hz"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const p0, 0x7f100029

    invoke-virtual {p2, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "context.getString(R.string.auto_refresh_rate)"

    invoke-static {p0, p1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final d([Landroid/view/Display$Mode;Landroid/content/Context;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/16 v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-nez v0, :cond_1

    iget-object v0, v1, Lh3/c;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v1, Lh3/c;->a:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void

    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lh3/c;->a:Ljava/util/List;

    const/4 v3, 0x0

    move v4, v3

    .line 1
    :goto_0
    array-length v5, v0

    const/4 v6, 0x1

    if-ge v4, v5, :cond_2

    move v5, v6

    goto :goto_1

    :cond_2
    move v5, v3

    :goto_1
    if-eqz v5, :cond_4

    add-int/lit8 v5, v4, 0x1

    .line 2
    :try_start_0
    aget-object v4, v0, v4
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3
    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v4

    float-to-int v4, v4

    iget-object v6, v1, Lh3/c;->a:Ljava/util/List;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, v1, Lh3/c;->a:Ljava/util/List;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    move v4, v5

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v1, v0

    .line 4
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-virtual {v1}, Ljava/lang/ArrayIndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5
    :cond_4
    iget-object v0, v1, Lh3/c;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v4, "<this>"

    const-string v5, "DISPLAY_HELPER"

    const/4 v7, 0x0

    const/4 v8, 0x2

    if-gt v0, v6, :cond_8

    # Fix99: root check and legacy su display probe removed; keep detected modes.
    move-object/from16 v9, p2

    goto :cond_9

    :cond_8
    move-object/from16 v9, p2

    .line 16
    :cond_9
    :goto_5
    iget-object v0, v1, Lh3/c;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gt v0, v6, :cond_18

    .line 17
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, La3/b;->a:Landroid/content/Context;

    .line 18
    sget-object v9, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 19
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    move-object v11, v10

    goto :goto_8

    :cond_a
    invoke-virtual {v10}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    array-length v12, v0

    move v13, v3

    move v14, v6

    :goto_6
    if-ge v13, v12, :cond_d

    aget-char v15, v0, v13

    if-eqz v14, :cond_b

    invoke-static {v15}, Ljava/lang/Character;->isLetter(C)Z

    move-result v16

    if-eqz v16, :cond_b

    invoke-static {v15}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v14, v3

    goto :goto_7

    :cond_b
    invoke-static {v15}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v16

    if-eqz v16, :cond_c

    move v14, v6

    :cond_c
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_7
    add-int/lit8 v13, v13, 0x1

    goto :goto_6

    :cond_d
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    .line 20
    :goto_8
    sget-object v0, La3/b;->a:Landroid/content/Context;

    if-eqz v0, :cond_e

    :goto_9
    move-object v12, v0

    goto :goto_a

    :cond_e
    :try_start_2
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v12, "currentApplication"

    new-array v13, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v12, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v7, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_9

    :catch_2
    :try_start_3
    const-string v0, "android.app.AppGlobals"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v12, "getInitialApplication"

    new-array v13, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v12, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v7, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_9

    :goto_a
    const-string v0, "device_names"

    .line 21
    invoke-virtual {v12, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v13

    new-array v0, v8, [Ljava/lang/Object;

    aput-object v9, v0, v3

    aput-object v10, v0, v6

    const-string v3, "%s:%s"

    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v13, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    :try_start_4
    new-instance v6, La3/b$b;

    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v14, v7}, La3/b$b;-><init>(Lorg/json/JSONObject;La3/b$a;)V
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_3

    goto/16 :goto_d

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_f
    :try_start_5
    new-instance v6, La3/a;

    invoke-direct {v6, v12}, La3/a;-><init>(Landroid/content/Context;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    :try_start_6
    invoke-virtual {v6, v9, v10}, La3/a;->b(Ljava/lang/String;Ljava/lang/String;)La3/b$b;

    move-result-object v0

    if-eqz v0, :cond_10

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    const-string v14, "manufacturer"

    iget-object v15, v0, La3/b$b;->a:Ljava/lang/String;

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v14, "codename"

    iget-object v15, v0, La3/b$b;->c:Ljava/lang/String;

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v14, "model"

    iget-object v15, v0, La3/b$b;->d:Ljava/lang/String;

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v14, "market_name"

    iget-object v15, v0, La3/b$b;->b:Ljava/lang/String;

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v13, v3, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v13}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    move-object v6, v0

    goto :goto_d

    :cond_10
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_c

    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_8
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object v6, v0

    :try_start_9
    invoke-virtual {v3, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v3
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    :catch_4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_c
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    new-instance v6, La3/b$b;

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-direct {v6, v0, v9, v9, v10}, La3/b$b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_d

    :cond_11
    new-instance v6, La3/b$b;

    invoke-direct {v6, v7, v7, v9, v10}, La3/b$b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :goto_d
    iget-object v0, v6, La3/b$b;->b:Ljava/lang/String;

    if-nez v0, :cond_12

    goto :goto_e

    :cond_12
    move-object v11, v0

    :goto_e
    const-string v0, "Manual detection for "

    .line 23
    invoke-static {v0, v11}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lh3/a;->a:Lh3/a$a;

    const-string v0, "deviceName"

    invoke-static {v11, v0}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    sget-object v0, Lh3/a;->b:Ljava/util/List;

    .line 25
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lq3/b;

    .line 26
    iget-object v6, v3, Lq3/b;->e:Ljava/lang/Object;

    .line 27
    check-cast v6, Ljava/lang/Iterable;

    instance-of v9, v6, Ljava/util/Collection;

    if-eqz v9, :cond_14

    move-object v9, v6

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_14

    goto :goto_f

    :cond_14
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_15
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_16

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v10, v12}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v12, 0x0

    invoke-static {v10, v9, v12, v8}, Lg4/i;->q(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZI)Z

    move-result v9

    if-eqz v9, :cond_15

    const/4 v6, 0x1

    goto :goto_10

    :cond_16
    :goto_f
    const/4 v6, 0x0

    :goto_10
    if-eqz v6, :cond_13

    .line 28
    iget-object v0, v3, Lq3/b;->d:Ljava/lang/Object;

    .line 29
    check-cast v0, Ljava/util/List;

    goto :goto_11

    :cond_17
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    invoke-static {v0}, Le2/f;->m([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 30
    :goto_11
    iput-object v0, v1, Lh3/c;->a:Ljava/util/List;

    goto :goto_12

    .line 31
    :catch_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "DeviceName must be initialized before usage."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 32
    :cond_18
    :goto_12
    invoke-static {}, Lg3/d;->c()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-static {}, Lg3/d;->a()Ljava/lang/Integer;

    move-result-object v0

    const/16 v3, 0xc

    if-nez v0, :cond_19

    goto :goto_15

    :cond_19
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_1e

    :cond_1a
    iget-object v0, v1, Lh3/c;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v8, :cond_1e

    new-array v0, v8, [Ljava/lang/Integer;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    iget-object v2, v1, Lh3/c;->a:Ljava/util/List;

    .line 33
    invoke-static {v2, v4}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1b

    goto :goto_14

    :cond_1b
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    :goto_13
    move-object v7, v3

    :cond_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    invoke-interface {v7, v3}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v6

    if-gez v6, :cond_1c

    goto :goto_13

    .line 34
    :cond_1d
    :goto_14
    invoke-static {v7}, Lx/d;->b(Ljava/lang/Object;)V

    check-cast v7, Ljava/lang/Integer;

    const/4 v2, 0x1

    aput-object v7, v0, v2

    invoke-static {v0}, Le2/f;->m([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lh3/c;->a:Ljava/util/List;

    goto :goto_16

    :cond_1e
    :goto_15
    const/4 v2, 0x1

    :goto_16
    iget-object v0, v1, Lh3/c;->a:Ljava/util/List;

    .line 35
    invoke-static {v0, v4}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v2, :cond_1f

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 36
    :cond_1f
    iget-object v0, v1, Lh3/c;->a:Ljava/util/List;

    const-string v1, "Detected modes: "

    invoke-static {v1, v0}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
