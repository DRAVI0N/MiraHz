.class public Landroidx/fragment/app/a$c;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/fragment/app/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Landroidx/fragment/app/l$d;

.field public final b:Lh0/b;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/l$d;Lh0/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/a$c;->a:Landroidx/fragment/app/l$d;

    iput-object p2, p0, Landroidx/fragment/app/a$c;->b:Lh0/b;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/a$c;->a:Landroidx/fragment/app/l$d;

    iget-object p0, p0, Landroidx/fragment/app/a$c;->b:Lh0/b;

    .line 1
    iget-object v1, v0, Landroidx/fragment/app/l$d;->e:Ljava/util/HashSet;

    invoke-virtual {v1, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    iget-object p0, v0, Landroidx/fragment/app/l$d;->e:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/l$d;->b()V

    :cond_0
    return-void
.end method

.method public b()Z
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/a$c;->a:Landroidx/fragment/app/l$d;

    .line 1
    iget-object v0, v0, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 2
    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    invoke-static {v0}, Landroidx/fragment/app/l$d$c;->c(Landroid/view/View;)Landroidx/fragment/app/l$d$c;

    move-result-object v0

    iget-object p0, p0, Landroidx/fragment/app/a$c;->a:Landroidx/fragment/app/l$d;

    .line 3
    iget-object p0, p0, Landroidx/fragment/app/l$d;->a:Landroidx/fragment/app/l$d$c;

    if-eq v0, p0, :cond_1

    .line 4
    sget-object v1, Landroidx/fragment/app/l$d$c;->e:Landroidx/fragment/app/l$d$c;

    if-eq v0, v1, :cond_0

    if-eq p0, v1, :cond_0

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
