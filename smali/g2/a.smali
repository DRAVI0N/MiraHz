.class public final Lg2/a;
.super Lg1/f;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lg2/a$a;
    }
.end annotation


# instance fields
.field public final a:Landroid/graphics/Typeface;

.field public final b:Lg2/a$a;

.field public c:Z


# direct methods
.method public constructor <init>(Lg2/a$a;Landroid/graphics/Typeface;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lg1/f;-><init>(I)V

    iput-object p2, p0, Lg2/a;->a:Landroid/graphics/Typeface;

    iput-object p1, p0, Lg2/a;->b:Lg2/a$a;

    return-void
.end method


# virtual methods
.method public b(I)V
    .locals 1

    iget-object p1, p0, Lg2/a;->a:Landroid/graphics/Typeface;

    .line 1
    iget-boolean v0, p0, Lg2/a;->c:Z

    if-nez v0, :cond_0

    iget-object p0, p0, Lg2/a;->b:Lg2/a$a;

    invoke-interface {p0, p1}, Lg2/a$a;->a(Landroid/graphics/Typeface;)V

    :cond_0
    return-void
.end method

.method public c(Landroid/graphics/Typeface;Z)V
    .locals 0

    .line 1
    iget-boolean p2, p0, Lg2/a;->c:Z

    if-nez p2, :cond_0

    iget-object p0, p0, Lg2/a;->b:Lg2/a$a;

    invoke-interface {p0, p1}, Lg2/a$a;->a(Landroid/graphics/Typeface;)V

    :cond_0
    return-void
.end method
