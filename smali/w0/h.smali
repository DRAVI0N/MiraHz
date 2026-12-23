.class public final synthetic Lw0/h;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ld/b;


# instance fields
.field public final synthetic a:Lw0/i;


# direct methods
.method public synthetic constructor <init>(Lw0/i;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw0/h;->a:Lw0/i;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)V
    .locals 1

    iget-object p0, p0, Lw0/h;->a:Lw0/i;

    .line 1
    iget-object p0, p0, Lw0/i;->l:Lw0/l;

    .line 2
    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p1, p0, Lw0/n;->g:Lw0/q;

    const/4 v0, 0x0

    invoke-virtual {p1, p0, p0, v0}, Lw0/q;->b(Lw0/n;Lw0/j;Lw0/f;)V

    return-void
.end method
