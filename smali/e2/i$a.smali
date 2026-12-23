.class public Le2/i$a;
.super Lg1/f;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Le2/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Le2/i;


# direct methods
.method public constructor <init>(Le2/i;)V
    .locals 0

    iput-object p1, p0, Le2/i$a;->a:Le2/i;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lg1/f;-><init>(I)V

    return-void
.end method


# virtual methods
.method public b(I)V
    .locals 0

    iget-object p0, p0, Le2/i$a;->a:Le2/i;

    const/4 p1, 0x1

    .line 1
    iput-boolean p1, p0, Le2/i;->d:Z

    .line 2
    iget-object p0, p0, Le2/i;->e:Ljava/lang/ref/WeakReference;

    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le2/i$b;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Le2/i$b;->a()V

    :cond_0
    return-void
.end method

.method public c(Landroid/graphics/Typeface;Z)V
    .locals 0

    if-eqz p2, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Le2/i$a;->a:Le2/i;

    const/4 p1, 0x1

    .line 1
    iput-boolean p1, p0, Le2/i;->d:Z

    .line 2
    iget-object p0, p0, Le2/i;->e:Ljava/lang/ref/WeakReference;

    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le2/i$b;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Le2/i$b;->a()V

    :cond_1
    return-void
.end method
