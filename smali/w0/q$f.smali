.class public Lw0/q$f;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Le/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lw0/q;->b(Lw0/n;Lw0/j;Lw0/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Le/b<",
        "Le/a;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lw0/q;


# direct methods
.method public constructor <init>(Lw0/q;)V
    .locals 0

    iput-object p1, p0, Lw0/q$f;->a:Lw0/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Le/a;

    .line 1
    iget-object v0, p0, Lw0/q$f;->a:Lw0/q;

    iget-object v0, v0, Lw0/q;->y:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw0/q$j;

    if-nez v0, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "No Activities were started for result for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lw0/q$j;->d:Ljava/lang/String;

    iget v0, v0, Lw0/q$j;->e:I

    iget-object p0, p0, Lw0/q$f;->a:Lw0/q;

    .line 2
    iget-object p0, p0, Lw0/q;->c:Ls/e;

    .line 3
    invoke-virtual {p0, v1}, Ls/e;->g(Ljava/lang/String;)Lw0/f;

    move-result-object p0

    if-nez p0, :cond_1

    const-string p0, "Activity result delivered for unknown Fragment "

    invoke-static {p0, v1}, Ll/f;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string p1, "FragmentManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 4
    :cond_1
    iget v1, p1, Le/a;->d:I

    .line 5
    iget-object p1, p1, Le/a;->e:Landroid/content/Intent;

    .line 6
    invoke-virtual {p0, v0, v1, p1}, Lw0/f;->B(IILandroid/content/Intent;)V

    :goto_1
    return-void
.end method
