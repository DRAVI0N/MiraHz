.class public Landroidx/fragment/app/i;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic d:Landroidx/fragment/app/a$d;

.field public final synthetic e:Landroidx/fragment/app/l$d;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/a;Landroidx/fragment/app/a$d;Landroidx/fragment/app/l$d;)V
    .locals 0

    iput-object p2, p0, Landroidx/fragment/app/i;->d:Landroidx/fragment/app/a$d;

    iput-object p3, p0, Landroidx/fragment/app/i;->e:Landroidx/fragment/app/l$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Landroidx/fragment/app/i;->d:Landroidx/fragment/app/a$d;

    invoke-virtual {v0}, Landroidx/fragment/app/a$c;->a()V

    const/4 v0, 0x2

    invoke-static {v0}, Lw0/q;->K(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Transition for operation "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Landroidx/fragment/app/i;->e:Landroidx/fragment/app/l$d;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "has completed"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FragmentManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
