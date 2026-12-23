.class public final Lcom/rrs/dravion/ui/DravionPermissionsUi;
.super Ljava/lang/Object;
.source "DravionPermissionsUi.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Dravion"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method public static styleShizukuBlock(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .registers 18

    .line 23
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_144

    :try_start_6
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-nez v2, :cond_e

    goto/16 :goto_144

    .line 24
    :cond_e
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 25
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-nez v2, :cond_1d

    return-void

    .line 26
    :cond_1d
    check-cast v1, Landroid/widget/LinearLayout;

    .line 27
    const-string v2, "dr_card_bg"

    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->drawableId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 28
    const/16 v2, 0x12

    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v4, v5, v6, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 30
    const-string v2, "colorOnBackground"

    const v4, -0xe4e0ea

    const/4 v5, 0x0

    invoke-static {v0, v2, v5, v4}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v2

    .line 31
    const-string v4, "drMuted"

    const v6, -0xa59dae

    invoke-static {v0, v4, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v4

    .line 32
    # Fix26: resolve app colorPrimary by name so preset/dynamic/custom
    # accents apply (android:colorPrimary bypassed the accent overlay).
    const-string v6, "colorPrimary"

    const v7, -0xb09bd0

    const/4 v8, 0x0

    invoke-static {v0, v6, v8, v7}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v6

    .line 33
    const-string v7, "colorOnPrimary"

    const/4 v9, -0x1

    invoke-static {v0, v7, v5, v9}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v7

    .line 34
    const-string v10, "drOutline"

    const v11, -0xc5bfd0

    invoke-static {v0, v10, v5, v11}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v10

    .line 36
    move v11, v5

    :goto_6c
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v12

    if-ge v11, v12, :cond_13a

    .line 37
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    .line 38
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v13, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 40
    if-nez v11, :cond_80

    move v14, v5

    goto :goto_82

    :cond_80
    const/16 v14, 0x8

    :goto_82
    invoke-static {v0, v14}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 41
    instance-of v14, v12, Landroid/widget/TextView;

    const/16 v15, 0x2bc

    const/4 v9, 0x2

    if-eqz v14, :cond_ca

    instance-of v14, v12, Landroid/widget/Button;

    if-nez v14, :cond_ca

    .line 42
    check-cast v12, Landroid/widget/TextView;

    .line 43
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    invoke-virtual {v12, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 45
    if-nez v11, :cond_ae

    .line 46
    const/high16 v13, 0x41900000    # 18.0f

    invoke-virtual {v12, v9, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 47
    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 48
    invoke-static {v0, v5, v15}, Lcom/rrs/dravion/ui/DravionUi;->font(Landroid/content/Context;ZI)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto/16 :goto_134

    .line 50
    :cond_ae
    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v12, v9, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 51
    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    const/16 v13, 0x190

    invoke-static {v0, v3, v13}, Lcom/rrs/dravion/ui/DravionUi;->font(Landroid/content/Context;ZI)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 53
    invoke-static {v0, v9}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v9

    int-to-float v9, v9

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v12, v9, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    goto :goto_134

    .line 55
    :cond_ca
    instance-of v14, v12, Landroid/widget/Button;

    if-eqz v14, :cond_134

    .line 56
    check-cast v12, Landroid/widget/Button;

    .line 57
    invoke-virtual {v12, v13}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    invoke-virtual {v12, v5}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 59
    invoke-virtual {v12, v5}, Landroid/widget/Button;->setMinHeight(I)V

    .line 60
    invoke-virtual {v12, v5}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 61
    invoke-virtual {v12, v5}, Landroid/widget/Button;->setMinWidth(I)V

    .line 62
    invoke-virtual {v12, v5}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 63
    const/16 v13, 0x10

    invoke-static {v0, v13}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v0, v13}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v12, v14, v5, v13, v5}, Landroid/widget/Button;->setPadding(IIII)V

    .line 64
    invoke-virtual {v12, v8}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 65
    const/high16 v13, 0x41600000    # 14.0f

    invoke-virtual {v12, v9, v13}, Landroid/widget/Button;->setTextSize(IF)V

    .line 66
    invoke-static {v0, v5, v15}, Lcom/rrs/dravion/ui/DravionUi;->font(Landroid/content/Context;ZI)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v12, v9}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 67
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 68
    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 69
    const/16 v13, 0x64

    invoke-static {v0, v13}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v9, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 71
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v13

    sub-int/2addr v13, v3

    if-ne v11, v13, :cond_11e

    .line 72
    invoke-virtual {v9, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 73
    invoke-virtual {v12, v7}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_12b

    .line 75
    :cond_11e
    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 76
    invoke-static {v0, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v9, v13, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 77
    invoke-virtual {v12, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 79
    :goto_12b
    invoke-virtual {v12, v9}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 80
    const/16 v9, 0x11

    invoke-virtual {v12, v9}, Landroid/widget/Button;->setGravity(I)V
    :try_end_133
    .catchall {:try_start_6 .. :try_end_133} :catchall_13b

    goto :goto_135

    .line 55
    :cond_134
    :goto_134
    nop

    .line 36
    :goto_135
    add-int/lit8 v11, v11, 0x1

    const/4 v9, -0x1

    goto/16 :goto_6c

    .line 85
    :cond_13a
    goto :goto_143

    .line 83
    :catchall_13b
    move-exception v0

    .line 84
    const-string v1, "Dravion"

    const-string v2, "styleShizukuBlock failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    :goto_143
    return-void

    .line 23
    :cond_144
    :goto_144
    return-void
.end method
