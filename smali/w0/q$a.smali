.class public Lw0/q$a;
.super Lc/b;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lw0/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic c:Lw0/q;


# direct methods
.method public constructor <init>(Lw0/q;Z)V
    .locals 0

    iput-object p1, p0, Lw0/q$a;->c:Lw0/q;

    invoke-direct {p0, p2}, Lc/b;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object p0, p0, Lw0/q$a;->c:Lw0/q;

    const/4 v0, 0x1

    .line 1
    invoke-virtual {p0, v0}, Lw0/q;->A(Z)Z

    iget-object v0, p0, Lw0/q;->h:Lc/b;

    .line 2
    iget-boolean v0, v0, Lc/b;->a:Z

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p0}, Lw0/q;->S()Z

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lw0/q;->g:Landroidx/activity/OnBackPressedDispatcher;

    invoke-virtual {p0}, Landroidx/activity/OnBackPressedDispatcher;->a()V

    :goto_0
    return-void
.end method
