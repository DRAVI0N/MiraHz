.class public Lu0/f$c;
.super Lu0/f$b;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lu0/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Lu0/f$a;


# direct methods
.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 1

    invoke-direct {p0}, Lu0/f$b;-><init>()V

    new-instance v0, Lu0/f$a;

    invoke-direct {v0, p1}, Lu0/f$a;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, Lu0/f$c;->a:Lu0/f$a;

    return-void
.end method


# virtual methods
.method public a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;
    .locals 1

    invoke-virtual {p0}, Lu0/f$c;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    iget-object p0, p0, Lu0/f$c;->a:Lu0/f$a;

    invoke-virtual {p0, p1}, Lu0/f$a;->a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;

    move-result-object p0

    return-object p0
.end method

.method public b()Z
    .locals 0

    iget-object p0, p0, Lu0/f$c;->a:Lu0/f$a;

    .line 1
    iget-boolean p0, p0, Lu0/f$a;->c:Z

    return p0
.end method

.method public c(Z)V
    .locals 1

    invoke-virtual {p0}, Lu0/f$c;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lu0/f$c;->a:Lu0/f$a;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_1

    .line 1
    iget-object p1, p0, Lu0/f$a;->a:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getTransformationMethod()Landroid/text/method/TransformationMethod;

    move-result-object p1

    invoke-virtual {p0, p1}, Lu0/f$a;->e(Landroid/text/method/TransformationMethod;)Landroid/text/method/TransformationMethod;

    move-result-object p1

    iget-object p0, p0, Lu0/f$a;->a:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :cond_1
    return-void
.end method

.method public d(Z)V
    .locals 1

    invoke-virtual {p0}, Lu0/f$c;->f()Z

    move-result v0

    iget-object p0, p0, Lu0/f$c;->a:Lu0/f$a;

    if-eqz v0, :cond_0

    .line 1
    iput-boolean p1, p0, Lu0/f$a;->c:Z

    goto :goto_0

    .line 2
    :cond_0
    invoke-virtual {p0, p1}, Lu0/f$a;->d(Z)V

    :goto_0
    return-void
.end method

.method public e(Landroid/text/method/TransformationMethod;)Landroid/text/method/TransformationMethod;
    .locals 1

    invoke-virtual {p0}, Lu0/f$c;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    iget-object p0, p0, Lu0/f$c;->a:Lu0/f$a;

    invoke-virtual {p0, p1}, Lu0/f$a;->e(Landroid/text/method/TransformationMethod;)Landroid/text/method/TransformationMethod;

    move-result-object p0

    return-object p0
.end method

.method public final f()Z
    .locals 0

    invoke-static {}, Landroidx/emoji2/text/b;->c()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
