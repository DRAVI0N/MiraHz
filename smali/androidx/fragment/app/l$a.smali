.class public Landroidx/fragment/app/l$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/fragment/app/l;->a(Landroidx/fragment/app/l$d$c;Landroidx/fragment/app/l$d$b;Landroidx/fragment/app/k;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Landroidx/fragment/app/l$c;

.field public final synthetic e:Landroidx/fragment/app/l;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/l;Landroidx/fragment/app/l$c;)V
    .locals 0

    iput-object p1, p0, Landroidx/fragment/app/l$a;->e:Landroidx/fragment/app/l;

    iput-object p2, p0, Landroidx/fragment/app/l$a;->d:Landroidx/fragment/app/l$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l$a;->e:Landroidx/fragment/app/l;

    iget-object v0, v0, Landroidx/fragment/app/l;->b:Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/fragment/app/l$a;->d:Landroidx/fragment/app/l$c;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/fragment/app/l$a;->d:Landroidx/fragment/app/l$c;

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/l$d;->a:Landroidx/fragment/app/l$d$c;

    .line 2
    iget-object p0, p0, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 3
    iget-object p0, p0, Lw0/f;->I:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroidx/fragment/app/l$d$c;->a(Landroid/view/View;)V

    :cond_0
    return-void
.end method
