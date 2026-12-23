.class public Lh/c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroidx/savedstate/a$b;


# instance fields
.field public final synthetic a:Lh/e;


# direct methods
.method public constructor <init>(Lh/e;)V
    .locals 0

    iput-object p1, p0, Lh/c;->a:Lh/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Landroid/os/Bundle;
    .locals 1

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iget-object p0, p0, Lh/c;->a:Lh/e;

    invoke-virtual {p0}, Lh/e;->r()Lh/g;

    move-result-object p0

    invoke-virtual {p0, v0}, Lh/g;->p(Landroid/os/Bundle;)V

    return-object v0
.end method
