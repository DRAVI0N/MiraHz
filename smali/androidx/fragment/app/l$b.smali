.class public Landroidx/fragment/app/l$b;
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

    iput-object p1, p0, Landroidx/fragment/app/l$b;->e:Landroidx/fragment/app/l;

    iput-object p2, p0, Landroidx/fragment/app/l$b;->d:Landroidx/fragment/app/l$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l$b;->e:Landroidx/fragment/app/l;

    iget-object v0, v0, Landroidx/fragment/app/l;->b:Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/fragment/app/l$b;->d:Landroidx/fragment/app/l$c;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Landroidx/fragment/app/l$b;->e:Landroidx/fragment/app/l;

    iget-object v0, v0, Landroidx/fragment/app/l;->c:Ljava/util/ArrayList;

    iget-object p0, p0, Landroidx/fragment/app/l$b;->d:Landroidx/fragment/app/l$c;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
