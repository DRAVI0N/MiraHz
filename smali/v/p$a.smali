.class public Lv/p$a;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lv/p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(Lv/p;Lu/e;Ls/f;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iget-object p0, p2, Lu/e;->I:Lu/d;

    invoke-virtual {p3, p0}, Ls/f;->o(Ljava/lang/Object;)I

    iget-object p0, p2, Lu/e;->J:Lu/d;

    invoke-virtual {p3, p0}, Ls/f;->o(Ljava/lang/Object;)I

    iget-object p0, p2, Lu/e;->K:Lu/d;

    invoke-virtual {p3, p0}, Ls/f;->o(Ljava/lang/Object;)I

    iget-object p0, p2, Lu/e;->L:Lu/d;

    invoke-virtual {p3, p0}, Ls/f;->o(Ljava/lang/Object;)I

    iget-object p0, p2, Lu/e;->M:Lu/d;

    invoke-virtual {p3, p0}, Ls/f;->o(Ljava/lang/Object;)I

    return-void
.end method
