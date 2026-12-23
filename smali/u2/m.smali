.class public Lu2/m;
.super Lu2/n$b;
.source ""


# instance fields
.field public final synthetic d:Ljava/lang/reflect/Field;

.field public final synthetic e:Z

.field public final synthetic f:Lr2/x;

.field public final synthetic g:Lr2/h;

.field public final synthetic h:Ly2/a;

.field public final synthetic i:Z


# direct methods
.method public constructor <init>(Lu2/n;Ljava/lang/String;ZZLjava/lang/reflect/Field;ZLr2/x;Lr2/h;Ly2/a;Z)V
    .locals 0

    iput-object p5, p0, Lu2/m;->d:Ljava/lang/reflect/Field;

    iput-boolean p6, p0, Lu2/m;->e:Z

    iput-object p7, p0, Lu2/m;->f:Lr2/x;

    iput-object p8, p0, Lu2/m;->g:Lr2/h;

    iput-object p9, p0, Lu2/m;->h:Ly2/a;

    iput-boolean p10, p0, Lu2/m;->i:Z

    invoke-direct {p0, p2, p3, p4}, Lu2/n$b;-><init>(Ljava/lang/String;ZZ)V

    return-void
.end method


# virtual methods
.method public a(Lz2/a;Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lu2/m;->f:Lr2/x;

    invoke-virtual {v0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    iget-boolean v0, p0, Lu2/m;->i:Z

    if-nez v0, :cond_1

    :cond_0
    iget-object p0, p0, Lu2/m;->d:Ljava/lang/reflect/Field;

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lu2/m;->d:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    iget-boolean v0, p0, Lu2/m;->e:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lu2/m;->f:Lr2/x;

    goto :goto_0

    :cond_0
    new-instance v0, Lu2/p;

    iget-object v1, p0, Lu2/m;->g:Lr2/h;

    iget-object v2, p0, Lu2/m;->f:Lr2/x;

    iget-object p0, p0, Lu2/m;->h:Ly2/a;

    .line 1
    iget-object p0, p0, Ly2/a;->b:Ljava/lang/reflect/Type;

    .line 2
    invoke-direct {v0, v1, v2, p0}, Lu2/p;-><init>(Lr2/h;Lr2/x;Ljava/lang/reflect/Type;)V

    move-object p0, v0

    :goto_0
    invoke-virtual {p0, p1, p2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    return-void
.end method

.method public c(Ljava/lang/Object;)Z
    .locals 2

    iget-boolean v0, p0, Lu2/n$b;->b:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Lu2/m;->d:Ljava/lang/reflect/Field;

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method
