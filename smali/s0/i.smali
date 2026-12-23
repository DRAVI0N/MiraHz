.class public final Ls0/i;
.super Ls0/e;
.source ""


# direct methods
.method public constructor <init>(Ls0/d;)V
    .locals 0

    invoke-direct {p0, p1}, Ls0/e;-><init>(Ls0/d;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .locals 9
    .param p2    # Ljava/lang/CharSequence;
        .annotation build Landroid/annotation/SuppressLint;
            value = {
                "UnknownNullness"
            }
        .end annotation
    .end param

    move-object/from16 v7, p9

    invoke-static {}, Landroidx/emoji2/text/b;->a()Landroidx/emoji2/text/b;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    .line 1
    iget-object v0, v0, Ls0/e;->e:Ls0/d;

    move/from16 v1, p7

    int-to-float v5, v1

    .line 2
    iget-object v1, v0, Ls0/d;->b:Landroidx/emoji2/text/f;

    .line 3
    iget-object v1, v1, Landroidx/emoji2/text/f;->d:Landroid/graphics/Typeface;

    .line 4
    invoke-virtual/range {p9 .. p9}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v1, v0, Ls0/d;->a:I

    mul-int/lit8 v2, v1, 0x2

    iget-object v0, v0, Ls0/d;->b:Landroidx/emoji2/text/f;

    .line 5
    iget-object v1, v0, Landroidx/emoji2/text/f;->b:[C

    const/4 v3, 0x2

    move-object v0, p1

    move v4, p5

    move-object/from16 v6, p9

    .line 6
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method
