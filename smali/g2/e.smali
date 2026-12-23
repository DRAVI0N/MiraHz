.class public Lg2/e;
.super Lg1/f;
.source ""


# instance fields
.field public final synthetic a:Landroid/text/TextPaint;

.field public final synthetic b:Lg1/f;

.field public final synthetic c:Lg2/f;


# direct methods
.method public constructor <init>(Lg2/f;Landroid/text/TextPaint;Lg1/f;)V
    .locals 0

    iput-object p1, p0, Lg2/e;->c:Lg2/f;

    iput-object p2, p0, Lg2/e;->a:Landroid/text/TextPaint;

    iput-object p3, p0, Lg2/e;->b:Lg1/f;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lg1/f;-><init>(I)V

    return-void
.end method


# virtual methods
.method public b(I)V
    .locals 0

    iget-object p0, p0, Lg2/e;->b:Lg1/f;

    invoke-virtual {p0, p1}, Lg1/f;->b(I)V

    return-void
.end method

.method public c(Landroid/graphics/Typeface;Z)V
    .locals 2

    iget-object v0, p0, Lg2/e;->c:Lg2/f;

    iget-object v1, p0, Lg2/e;->a:Landroid/text/TextPaint;

    invoke-virtual {v0, v1, p1}, Lg2/f;->g(Landroid/text/TextPaint;Landroid/graphics/Typeface;)V

    iget-object p0, p0, Lg2/e;->b:Lg1/f;

    invoke-virtual {p0, p1, p2}, Lg1/f;->c(Landroid/graphics/Typeface;Z)V

    return-void
.end method
