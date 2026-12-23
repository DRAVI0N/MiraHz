.class public Ll/h$a;
.super Ll0/y;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ll/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public a:Z

.field public b:I

.field public final synthetic c:Ll/h;


# direct methods
.method public constructor <init>(Ll/h;)V
    .locals 0

    iput-object p1, p0, Ll/h$a;->c:Ll/h;

    invoke-direct {p0}, Ll0/y;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Ll/h$a;->a:Z

    iput p1, p0, Ll/h$a;->b:I

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 1

    iget p1, p0, Ll/h$a;->b:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ll/h$a;->b:I

    iget-object v0, p0, Ll/h$a;->c:Ll/h;

    iget-object v0, v0, Ll/h;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Ll/h$a;->c:Ll/h;

    iget-object p1, p1, Ll/h;->d:Ll0/x;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ll0/x;->a(Landroid/view/View;)V

    :cond_0
    const/4 p1, 0x0

    .line 1
    iput p1, p0, Ll/h$a;->b:I

    iput-boolean p1, p0, Ll/h$a;->a:Z

    iget-object p0, p0, Ll/h$a;->c:Ll/h;

    .line 2
    iput-boolean p1, p0, Ll/h;->e:Z

    :cond_1
    return-void
.end method

.method public b(Landroid/view/View;)V
    .locals 0

    iget-boolean p1, p0, Ll/h$a;->a:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Ll/h$a;->a:Z

    iget-object p0, p0, Ll/h$a;->c:Ll/h;

    iget-object p0, p0, Ll/h;->d:Ll0/x;

    if-eqz p0, :cond_1

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ll0/x;->b(Landroid/view/View;)V

    :cond_1
    return-void
.end method
