.class public final Ld3/a;
.super Ljava/lang/Object;
.source ""


# instance fields
.field public a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Landroid/graphics/drawable/Drawable;

.field public d:I

.field public e:I

.field public f:I

.field public g:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;III)V
    .locals 1

    const-string v0, "title"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld3/a;->a:Ljava/lang/String;

    iput-object p2, p0, Ld3/a;->b:Ljava/lang/String;

    iput-object p3, p0, Ld3/a;->c:Landroid/graphics/drawable/Drawable;

    iput p6, p0, Ld3/a;->d:I

    const/4 p1, -0x1

    if-ne p4, p1, :cond_0

    move p1, p5

    goto :goto_0

    :cond_0
    move p1, p4

    :goto_0
    iput p1, p0, Ld3/a;->e:I

    iput p4, p0, Ld3/a;->f:I

    iput p5, p0, Ld3/a;->g:I

    return-void
.end method
