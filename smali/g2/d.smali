.class public Lg2/d;
.super Ld0/e$c;
.source ""


# instance fields
.field public final synthetic a:Lg1/f;

.field public final synthetic b:Lg2/f;


# direct methods
.method public constructor <init>(Lg2/f;Lg1/f;)V
    .locals 0

    iput-object p1, p0, Lg2/d;->b:Lg2/f;

    iput-object p2, p0, Lg2/d;->a:Lg1/f;

    invoke-direct {p0}, Ld0/e$c;-><init>()V

    return-void
.end method


# virtual methods
.method public d(I)V
    .locals 2

    iget-object v0, p0, Lg2/d;->b:Lg2/f;

    const/4 v1, 0x1

    .line 1
    iput-boolean v1, v0, Lg2/f;->m:Z

    .line 2
    iget-object p0, p0, Lg2/d;->a:Lg1/f;

    invoke-virtual {p0, p1}, Lg1/f;->b(I)V

    return-void
.end method

.method public e(Landroid/graphics/Typeface;)V
    .locals 2

    iget-object v0, p0, Lg2/d;->b:Lg2/f;

    iget v1, v0, Lg2/f;->d:I

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 1
    iput-object p1, v0, Lg2/f;->n:Landroid/graphics/Typeface;

    .line 2
    iget-object p1, p0, Lg2/d;->b:Lg2/f;

    const/4 v0, 0x1

    .line 3
    iput-boolean v0, p1, Lg2/f;->m:Z

    .line 4
    iget-object p0, p0, Lg2/d;->a:Lg1/f;

    .line 5
    iget-object p1, p1, Lg2/f;->n:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    .line 6
    invoke-virtual {p0, p1, v0}, Lg1/f;->c(Landroid/graphics/Typeface;Z)V

    return-void
.end method
