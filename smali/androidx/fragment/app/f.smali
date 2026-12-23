.class public Landroidx/fragment/app/f;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic d:Landroidx/fragment/app/l$d;

.field public final synthetic e:Landroidx/fragment/app/l$d;

.field public final synthetic f:Z


# direct methods
.method public constructor <init>(Landroidx/fragment/app/a;Landroidx/fragment/app/l$d;Landroidx/fragment/app/l$d;ZLr/a;)V
    .locals 0

    iput-object p2, p0, Landroidx/fragment/app/f;->d:Landroidx/fragment/app/l$d;

    iput-object p3, p0, Landroidx/fragment/app/f;->e:Landroidx/fragment/app/l$d;

    iput-boolean p4, p0, Landroidx/fragment/app/f;->f:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Landroidx/fragment/app/f;->d:Landroidx/fragment/app/l$d;

    .line 1
    iget-object v0, v0, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 2
    iget-object v1, p0, Landroidx/fragment/app/f;->e:Landroidx/fragment/app/l$d;

    .line 3
    iget-object v1, v1, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 4
    iget-boolean p0, p0, Landroidx/fragment/app/f;->f:Z

    sget-object v2, Lw0/y;->a:Lw0/b0;

    if-eqz p0, :cond_0

    .line 5
    invoke-virtual {v1}, Lw0/f;->l()V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lw0/f;->l()V

    :goto_0
    return-void
.end method
