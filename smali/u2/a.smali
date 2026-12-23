.class public final Lu2/a;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lr2/x<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Lr2/y;


# instance fields
.field public final a:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TE;>;"
        }
    .end annotation
.end field

.field public final b:Lr2/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/x<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lu2/a$a;

    invoke-direct {v0}, Lu2/a$a;-><init>()V

    sput-object v0, Lu2/a;->c:Lr2/y;

    return-void
.end method

.method public constructor <init>(Lr2/h;Lr2/x;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lr2/h;",
            "Lr2/x<",
            "TE;>;",
            "Ljava/lang/Class<",
            "TE;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lr2/x;-><init>()V

    new-instance v0, Lu2/p;

    invoke-direct {v0, p1, p2, p3}, Lu2/p;-><init>(Lr2/h;Lr2/x;Ljava/lang/reflect/Type;)V

    iput-object v0, p0, Lu2/a;->b:Lr2/x;

    iput-object p3, p0, Lu2/a;->a:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p1}, Lz2/a;->v()Lz2/b;

    move-result-object v0

    sget-object v1, Lz2/b;->l:Lz2/b;

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lz2/a;->r()V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lz2/a;->a()V

    :goto_0
    invoke-virtual {p1}, Lz2/a;->i()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lu2/a;->b:Lr2/x;

    invoke-virtual {v1, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lz2/a;->e()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget-object p0, p0, Lu2/a;->a:Ljava/lang/Class;

    invoke-static {p0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p1, :cond_2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v1, v2}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-object p0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 4

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lz2/c;->i()Lz2/c;

    return-void

    :cond_0
    invoke-virtual {p1}, Lz2/c;->b()Lz2/c;

    const/4 v0, 0x0

    invoke-static {p2}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_1

    invoke-static {p2, v0}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lu2/a;->b:Lr2/x;

    invoke-virtual {v3, p1, v2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lz2/c;->e()Lz2/c;

    return-void
.end method
