.class public Landroidx/fragment/app/a$d;
.super Landroidx/fragment/app/a$c;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/fragment/app/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public final c:Ljava/lang/Object;

.field public final d:Z

.field public final e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/l$d;Lh0/b;ZZ)V
    .locals 2

    invoke-direct {p0, p1, p2}, Landroidx/fragment/app/a$c;-><init>(Landroidx/fragment/app/l$d;Lh0/b;)V

    .line 1
    iget-object p2, p1, Landroidx/fragment/app/l$d;->a:Landroidx/fragment/app/l$d$c;

    .line 2
    sget-object v0, Landroidx/fragment/app/l$d$c;->e:Landroidx/fragment/app/l$d$c;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_4

    if-eqz p3, :cond_1

    .line 3
    iget-object p2, p1, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 4
    iget-object p2, p2, Lw0/f;->L:Lw0/f$b;

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p2, p2, Lw0/f$b;->j:Ljava/lang/Object;

    sget-object v0, Lw0/f;->X:Ljava/lang/Object;

    if-ne p2, v0, :cond_2

    goto :goto_0

    .line 5
    :cond_1
    iget-object p2, p1, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 6
    iget-object p2, p2, Lw0/f;->L:Lw0/f$b;

    :goto_0
    move-object p2, v1

    .line 7
    :cond_2
    iput-object p2, p0, Landroidx/fragment/app/a$d;->c:Ljava/lang/Object;

    if-eqz p3, :cond_3

    .line 8
    iget-object p2, p1, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 9
    iget-object p2, p2, Lw0/f;->L:Lw0/f$b;

    goto :goto_2

    .line 10
    :cond_3
    iget-object p2, p1, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 11
    iget-object p2, p2, Lw0/f;->L:Lw0/f$b;

    goto :goto_2

    :cond_4
    if-eqz p3, :cond_6

    .line 12
    iget-object p2, p1, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 13
    iget-object p2, p2, Lw0/f;->L:Lw0/f$b;

    if-nez p2, :cond_5

    goto :goto_1

    :cond_5
    iget-object p2, p2, Lw0/f$b;->i:Ljava/lang/Object;

    sget-object v0, Lw0/f;->X:Ljava/lang/Object;

    if-ne p2, v0, :cond_7

    goto :goto_1

    .line 14
    :cond_6
    iget-object p2, p1, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 15
    iget-object p2, p2, Lw0/f;->L:Lw0/f$b;

    :goto_1
    move-object p2, v1

    .line 16
    :cond_7
    iput-object p2, p0, Landroidx/fragment/app/a$d;->c:Ljava/lang/Object;

    :goto_2
    const/4 p2, 0x1

    iput-boolean p2, p0, Landroidx/fragment/app/a$d;->d:Z

    if-eqz p4, :cond_b

    if-eqz p3, :cond_a

    .line 17
    iget-object p1, p1, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 18
    iget-object p1, p1, Lw0/f;->L:Lw0/f$b;

    if-nez p1, :cond_8

    goto :goto_3

    :cond_8
    iget-object p1, p1, Lw0/f$b;->k:Ljava/lang/Object;

    sget-object p2, Lw0/f;->X:Ljava/lang/Object;

    if-ne p1, p2, :cond_9

    goto :goto_3

    :cond_9
    move-object v1, p1

    goto :goto_3

    .line 19
    :cond_a
    iget-object p1, p1, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 20
    iget-object p1, p1, Lw0/f;->L:Lw0/f$b;

    .line 21
    :cond_b
    :goto_3
    iput-object v1, p0, Landroidx/fragment/app/a$d;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;)Lw0/b0;
    .locals 3

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    sget-object v0, Lw0/y;->a:Lw0/b0;

    .line 1
    instance-of v1, p1, Landroid/transition/Transition;

    if-eqz v1, :cond_1

    return-object v0

    .line 2
    :cond_1
    sget-object v0, Lw0/y;->b:Lw0/b0;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lw0/b0;->e(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Transition "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " for fragment "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    iget-object p0, p0, Landroidx/fragment/app/a$c;->a:Landroidx/fragment/app/l$d;

    .line 4
    iget-object p0, p0, Landroidx/fragment/app/l$d;->c:Lw0/f;

    .line 5
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is not a valid framework Transition or AndroidX Transition"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
