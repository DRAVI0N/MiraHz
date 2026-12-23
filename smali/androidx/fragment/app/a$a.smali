.class public Landroidx/fragment/app/a$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/fragment/app/a;->b(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Ljava/util/List;

.field public final synthetic e:Landroidx/fragment/app/l$d;

.field public final synthetic f:Landroidx/fragment/app/a;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/a;Ljava/util/List;Landroidx/fragment/app/l$d;)V
    .locals 0

    iput-object p1, p0, Landroidx/fragment/app/a$a;->f:Landroidx/fragment/app/a;

    iput-object p2, p0, Landroidx/fragment/app/a$a;->d:Ljava/util/List;

    iput-object p3, p0, Landroidx/fragment/app/a$a;->e:Landroidx/fragment/app/l$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/a$a;->d:Ljava/util/List;

    iget-object v1, p0, Landroidx/fragment/app/a$a;->e:Landroidx/fragment/app/l$d;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/fragment/app/a$a;->d:Ljava/util/List;

    iget-object v1, p0, Landroidx/fragment/app/a$a;->e:Landroidx/fragment/app/l$d;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Landroidx/fragment/app/a$a;->f:Landroidx/fragment/app/a;

    iget-object p0, p0, Landroidx/fragment/app/a$a;->e:Landroidx/fragment/app/l$d;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 2
    iget-object v0, v0, Lw0/f;->I:Landroid/view/View;

    .line 3
    iget-object p0, p0, Landroidx/fragment/app/l$d;->a:Landroidx/fragment/app/l$d$c;

    .line 4
    invoke-virtual {p0, v0}, Landroidx/fragment/app/l$d$c;->a(Landroid/view/View;)V

    :cond_0
    return-void
.end method
