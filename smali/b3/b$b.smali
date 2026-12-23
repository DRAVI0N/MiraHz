.class public final Lb3/b$b;
.super La4/i;
.source ""

# interfaces
.implements Lz3/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb3/b;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/a<",
        "Lq3/e;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic e:Landroid/view/ViewGroup;

.field public final synthetic f:Ld3/b;

.field public final synthetic g:Lc3/d;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Ld3/b;Lc3/d;)V
    .locals 0

    iput-object p1, p0, Lb3/b$b;->e:Landroid/view/ViewGroup;

    iput-object p2, p0, Lb3/b$b;->f:Ld3/b;

    iput-object p3, p0, Lb3/b$b;->g:Lc3/d;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 8

    .line 1
    iget-object v0, p0, Lb3/b$b;->e:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "parent.resources"

    invoke-static {v0, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lb3/b$b;->f:Ld3/b;

    .line 2
    iget v1, v1, Ld3/b;->f:I

    const-string v2, "res"

    .line 3
    invoke-static {v0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 4
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    const/16 v6, 0xc8

    if-gt v4, v6, :cond_0

    if-le v5, v6, :cond_1

    :cond_0
    div-int/lit8 v4, v4, 0x2

    div-int/lit8 v5, v5, 0x2

    :goto_0
    div-int v7, v4, v3

    if-lt v7, v6, :cond_1

    div-int v7, v5, v3

    if-lt v7, v6, :cond_1

    mul-int/lit8 v3, v3, 0x2

    goto :goto_0

    .line 5
    :cond_1
    iput v3, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v3, 0x0

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v1, "Options().run {\n        \u2026esId, this)\n            }"

    invoke-static {v0, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    iget-object v1, p0, Lb3/b$b;->e:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.rrs.dravion.views.TabActivity"

    invoke-static {v1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v1, Lcom/rrs/dravion/views/TabActivity;

    iget-object p0, p0, Lb3/b$b;->g:Lc3/d;

    new-instance v2, Lx0/a;

    invoke-direct {v2, p0, v0}, Lx0/a;-><init>(Lc3/d;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    sget-object p0, Lq3/e;->a:Lq3/e;

    return-object p0
.end method
