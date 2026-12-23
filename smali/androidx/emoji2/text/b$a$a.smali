.class public Landroidx/emoji2/text/b$a$a;
.super Landroidx/emoji2/text/b$h;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/emoji2/text/b$a;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/emoji2/text/b$a;


# direct methods
.method public constructor <init>(Landroidx/emoji2/text/b$a;)V
    .locals 0

    iput-object p1, p0, Landroidx/emoji2/text/b$a$a;->a:Landroidx/emoji2/text/b$a;

    invoke-direct {p0}, Landroidx/emoji2/text/b$h;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Throwable;)V
    .locals 0

    iget-object p0, p0, Landroidx/emoji2/text/b$a$a;->a:Landroidx/emoji2/text/b$a;

    iget-object p0, p0, Landroidx/emoji2/text/b$b;->a:Landroidx/emoji2/text/b;

    invoke-virtual {p0, p1}, Landroidx/emoji2/text/b;->f(Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Landroidx/emoji2/text/f;)V
    .locals 7

    iget-object p0, p0, Landroidx/emoji2/text/b$a$a;->a:Landroidx/emoji2/text/b$a;

    if-nez p1, :cond_0

    .line 1
    iget-object p0, p0, Landroidx/emoji2/text/b$b;->a:Landroidx/emoji2/text/b;

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "metadataRepo cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroidx/emoji2/text/b;->f(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    iput-object p1, p0, Landroidx/emoji2/text/b$a;->c:Landroidx/emoji2/text/f;

    new-instance p1, Landroidx/emoji2/text/d;

    iget-object v2, p0, Landroidx/emoji2/text/b$a;->c:Landroidx/emoji2/text/f;

    new-instance v3, Landroidx/emoji2/text/b$i;

    invoke-direct {v3}, Landroidx/emoji2/text/b$i;-><init>()V

    iget-object v0, p0, Landroidx/emoji2/text/b$b;->a:Landroidx/emoji2/text/b;

    .line 2
    iget-object v4, v0, Landroidx/emoji2/text/b;->i:Landroidx/emoji2/text/b$d;

    const/4 v5, 0x0

    .line 3
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v6, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Landroidx/emoji2/text/d;-><init>(Landroidx/emoji2/text/f;Landroidx/emoji2/text/b$i;Landroidx/emoji2/text/b$d;Z[I)V

    iput-object p1, p0, Landroidx/emoji2/text/b$a;->b:Landroidx/emoji2/text/d;

    iget-object p0, p0, Landroidx/emoji2/text/b$b;->a:Landroidx/emoji2/text/b;

    invoke-virtual {p0}, Landroidx/emoji2/text/b;->g()V

    :goto_0
    return-void
.end method
