.class public final Lcom/rrs/dravion/ui/DravionWriterChoice;
.super Ljava/lang/Object;
.source "DravionWriterChoice.java"


# static fields
.field public static final PREF:Ljava/lang/String; = "dr_writer_engine"

.field private static final TAG:Ljava/lang/String; = "DravionWriterChoice"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 2

    .line 32
    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->showSheet(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 4

    .line 32
    invoke-static {p0, p1, p2, p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->selectDetection(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 4

    .line 32
    invoke-static {p0, p1, p2, p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->select(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method public static bind(Landroid/app/Activity;Landroid/view/View;)V
    .registers 18

    .line 138
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "dr_writer_card"

    const-string v3, "drawable"

    if-eqz v1, :cond_1d1

    if-nez v0, :cond_e

    goto/16 :goto_1d1

    .line 139
    :cond_e
    :try_start_e
    const-string v4, "dr_engine_card"

    invoke-static {v1, v4}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 140
    if-nez v4, :cond_17

    return-void

    .line 141
    :cond_17
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 142
    if-eqz v4, :cond_1c7

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_27

    goto/16 :goto_1c7

    .line 143
    :cond_27
    invoke-static {v4}, Lcom/rrs/dravion/ui/DravionWriterChoice;->relabelDetection(Landroid/view/View;)V

    .line 144
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/view/ViewGroup;

    .line 145
    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0
    :try_end_35
    .catchall {:try_start_e .. :try_end_35} :catchall_1c8

    .line 146
    const-string v6, "dr_writer_pill"

    if-eqz v0, :cond_49

    .line 147
    :try_start_39
    invoke-virtual {v0, v6}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 148
    if-eqz v0, :cond_48

    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->pillText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    :cond_48
    return-void

    .line 151
    :cond_49
    nop

    .line 155
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 156
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 157
    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 158
    const/16 v0, 0x14

    invoke-static {v1, v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 159
    invoke-virtual {v7, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    :try_end_5f
    .catchall {:try_start_39 .. :try_end_5f} :catchall_1c8

    .line 161
    const/4 v8, -0x1

    const/4 v9, 0x0

    :try_start_61
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v10, "dr_card_full_bg"

    .line 162
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    .line 161
    invoke-virtual {v0, v10, v3, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 163
    if-eqz v0, :cond_75

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 170
    goto :goto_9f

    .line 164
    :cond_75
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v10, "no card bg"

    invoke-direct {v0, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7d
    .catchall {:try_start_61 .. :try_end_7d} :catchall_7d

    .line 165
    :catchall_7d
    move-exception v0

    .line 166
    :try_start_7e
    const-string v0, "drCard"

    .line 168
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v10

    if-eqz v10, :cond_8a

    const v10, -0xe3deea

    goto :goto_8b

    :cond_8a
    const/4 v10, -0x1

    .line 167
    :goto_8b
    invoke-static {v1, v0, v9, v10}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v0

    const-string v10, "drOutline"

    .line 169
    const v11, -0x3b334a

    invoke-static {v1, v10, v9, v11}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v10

    .line 166
    invoke-static {v1, v0, v10}, Lcom/rrs/dravion/ui/DravionWriterChoice;->rounded(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 171
    :goto_9f
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v0, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 174
    const/16 v11, 0xc

    invoke-static {v1, v11}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v12

    iput v12, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 175
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 178
    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 179
    const/16 v0, 0x10

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 180
    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    :try_end_c2
    .catchall {:try_start_7e .. :try_end_c2} :catchall_1c8

    .line 182
    :try_start_c2
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v14, "dr_sage_circle_bg"

    .line 183
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v15

    .line 182
    invoke-virtual {v0, v14, v3, v15}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 184
    if-eqz v0, :cond_d7

    invoke-virtual {v13, v0}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V
    :try_end_d5
    .catchall {:try_start_c2 .. :try_end_d5} :catchall_d6

    goto :goto_d7

    .line 185
    :catchall_d6
    move-exception v0

    :cond_d7
    :goto_d7
    nop

    .line 186
    :try_start_d8
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x34

    invoke-static {v1, v14}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v1, v14}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-direct {v0, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    new-instance v14, Landroid/widget/ImageView;

    invoke-direct {v14, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    :try_end_ef
    .catchall {:try_start_d8 .. :try_end_ef} :catchall_1c8

    .line 189
    :try_start_ef
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v15, "dr_ic_bolt"

    .line 190
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 189
    invoke-virtual {v0, v15, v3, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 191
    if-eqz v0, :cond_104

    invoke-virtual {v14, v0}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_102
    .catchall {:try_start_ef .. :try_end_102} :catchall_103

    goto :goto_104

    .line 192
    :catchall_103
    move-exception v0

    :cond_104
    :goto_104
    nop

    .line 193
    :try_start_105
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 194
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x18

    invoke-static {v1, v3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v1, v3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v0, v8, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 195
    const/16 v3, 0x11

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 196
    invoke-virtual {v14, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    invoke-virtual {v13, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 198
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 201
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 202
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v8, v9, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 204
    invoke-static {v1, v11}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 205
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    const-string v8, "Writing engine"

    const/16 v10, 0x12

    invoke-static {v1, v8, v10, v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    const-string v8, "How rates are written. Modify system settings: direct, instant, best battery. Wireless debugging: local ADB shell, needs pairing. Shizuku: shell via Shizuku app. One writing permission is enough; others stay as fallback."

    const/16 v10, 0xd

    invoke-static {v1, v8, v10, v9}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v8

    .line 213
    const/4 v10, 0x3

    invoke-static {v1, v10}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v8, v9, v10, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 214
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 216
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 219
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 220
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->pillText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 222
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 223
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 224
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result v3

    const/16 v6, 0x64

    invoke-static {v1, v3, v9, v6}, Lcom/rrs/dravion/ui/DravionWriterChoice;->rounded(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 226
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 227
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 228
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 229
    const/16 v6, 0x30

    invoke-static {v1, v6}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v8, -0x1

    invoke-direct {v3, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 230
    const/16 v6, 0xe

    invoke-static {v1, v6}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 231
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    new-instance v3, Lcom/rrs/dravion/ui/DravionWriterChoice$1;

    invoke-direct {v3, v1, v0}, Lcom/rrs/dravion/ui/DravionWriterChoice$1;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {v5, v7, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
    :try_end_1c6
    .catchall {:try_start_105 .. :try_end_1c6} :catchall_1c8

    .line 239
    goto :goto_1d0

    .line 142
    :cond_1c7
    :goto_1c7
    return-void

    .line 237
    :catchall_1c8
    move-exception v0

    .line 238
    const-string v1, "DravionWriterChoice"

    const-string v2, "bind failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 240
    :goto_1d0
    return-void

    .line 138
    :cond_1d1
    :goto_1d1
    return-void
.end method

.method public static choice(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 39
    const-string v0, "modify"

    :try_start_2
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "dr_writer_engine"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 40
    const-string v1, "wireless"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    const-string v1, "shizuku"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1a
    .catchall {:try_start_2 .. :try_end_1a} :catchall_1d

    if-eqz v1, :cond_1e

    :cond_1c
    return-object p0

    .line 41
    :catchall_1d
    move-exception p0

    :cond_1e
    nop

    .line 42
    return-object v0
.end method

.method private static description(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 248
    const-string v0, "wireless"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 249
    const-string p0, "Writes through this phone\'s local ADB shell after one-time pairing. No Shizuku, no computer. Wireless debugging turns off after restart or Wi-Fi change, then reconnects. Battery: medium."

    return-object p0

    .line 254
    :cond_b
    const-string v0, "shizuku"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 255
    const-string p0, "Writes through the Shizuku shell. Needs the Shizuku app running and MiraHz approved in it. Battery: medium."

    return-object p0

    .line 259
    :cond_16
    const-string p0, "Writes rates directly, instantly, no extra app running. Best battery saving."

    return-object p0
.end method

.method private static detectionDescription(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 264
    const-string v0, "accessibility"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 265
    const-string p0, "Instant app detection from Accessibility events. Fastest and best battery. Recommended."

    return-object p0

    .line 268
    :cond_b
    const-string p0, "Checks the foreground app every half second. Slightly more battery than Accessibility."

    return-object p0
.end method

.method private static detectionLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 282
    const-string v0, "accessibility"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const-string p0, "Accessibility"

    goto :goto_d

    :cond_b
    const-string p0, "Usage Access"

    :goto_d
    return-object p0
.end method

.method private static detectionReady(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 274
    :try_start_0
    const-string v0, "accessibility"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 275
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 277
    :cond_d
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->isUsageGranted(Landroid/content/Context;)Z

    move-result p0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    return p0

    .line 278
    :catchall_12
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 81
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static isWirelessChoice()Z
    .registers 3

    .line 67
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 68
    if-eqz v0, :cond_1a

    const-string v1, "wireless"

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->choice(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 69
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->writerReady(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 68
    :goto_1b
    return v0
.end method

.method private static label(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .registers 5

    .line 109
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 112
    if-eqz p3, :cond_13

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->textColor(Landroid/content/Context;)I

    move-result p0

    goto :goto_17

    :cond_13
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->mutedColor(Landroid/content/Context;)I

    move-result p0

    :goto_17
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 113
    if-eqz p3, :cond_24

    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 114
    :cond_24
    return-object v0
.end method

.method public static label(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 54
    const-string v0, "wireless"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "Wireless debugging"

    return-object p0

    .line 55
    :cond_b
    const-string v0, "shizuku"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const-string p0, "Shizuku"

    return-object p0

    .line 56
    :cond_16
    const-string p0, "Modify system settings"

    return-object p0
.end method

.method public static logFallback(Ljava/lang/String;)V
    .registers 2

    .line 73
    const-string v0, "DravionWriterChoice"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    :try_start_5
    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 76
    if-eqz v0, :cond_10

    invoke-static {v0, p0}, Lcom/rrs/dravion/ui/DravionEventLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_5 .. :try_end_e} :catchall_f

    goto :goto_10

    .line 77
    :catchall_f
    move-exception p0

    :cond_10
    :goto_10
    nop

    .line 78
    return-void
.end method

.method private static mutedColor(Landroid/content/Context;)I
    .registers 4

    .line 90
    nop

    .line 91
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    const v0, -0x433853

    goto :goto_e

    :cond_b
    const v0, -0xa099aa

    .line 90
    :goto_e
    const-string v1, "drMuted"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2, v0}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0
.end method

.method private static permissionPopup(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 8

    .line 404
    const-string v0, "Permission needed: "

    .line 405
    :try_start_2
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 407
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 408
    const-string v3, "Shizuku"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_45

    .line 414
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dr_engine_need_shizuku"

    const-string v5, "Turn on Modify system settings (main rate writer, no Shizuku needed), or use optional Shizuku/Wireless debugging."

    .line 409
    invoke-static {p0, v4, v5}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_47

    .line 414
    :cond_45
    const-string v3, ""

    :goto_47
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is not set up yet, so it cannot be selected. Open the Permissions page to set it up, then come back and select it."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 408
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Open Permissions"

    new-instance v3, Lcom/rrs/dravion/ui/DravionWriterChoice$3;

    invoke-direct {v3, p0}, Lcom/rrs/dravion/ui/DravionWriterChoice$3;-><init>(Landroid/app/Activity;)V

    .line 419
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancel"

    .line 429
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 405
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    move-result-object p1
    :try_end_73
    .catchall {:try_start_2 .. :try_end_73} :catchall_9a

    .line 431
    const/4 v0, -0x1

    :try_start_74
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 432
    const/4 v1, 0x0

    if-eqz v0, :cond_85

    .line 433
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 434
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 436
    :cond_85
    const/4 v0, -0x2

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    .line 437
    if-eqz p1, :cond_98

    .line 438
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 439
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setTextColor(I)V
    :try_end_96
    .catchall {:try_start_74 .. :try_end_96} :catchall_97

    goto :goto_98

    .line 441
    :catchall_97
    move-exception p0

    :cond_98
    :goto_98
    nop

    .line 446
    goto :goto_bb

    .line 442
    :catchall_9a
    move-exception v1

    .line 443
    const-string v2, "DravionWriterChoice"

    const-string v3, "permissionPopup failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 444
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V

    .line 447
    :goto_bb
    return-void
.end method

.method private static pillText(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 243
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->choice(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 244
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const-string p0, ""

    goto :goto_1c

    :cond_1a
    const-string p0, " (permission needed)"

    :goto_1c
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static ready(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 47
    :try_start_0
    const-string v0, "wireless"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p0}, Lcom/rrs/dravion/wireless/DravionWireless;->writerReady(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 48
    :cond_d
    const-string v0, "shizuku"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    invoke-static {}, Lcom/rrs/dravion/ui/DravionEngine;->isShizukuAuthorized()Z

    move-result p0

    return p0

    .line 49
    :cond_1a
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDirectWrite;->canWrite(Landroid/content/Context;)Z

    move-result p0
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    return p0

    .line 50
    :catchall_1f
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method private static relabelDetection(Landroid/view/View;)V
    .registers 4

    .line 118
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_2a

    .line 119
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 120
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 121
    const-string v2, "Active Engine"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 122
    const-string v1, "Detection engine"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2a

    .line 123
    :cond_1d
    const-string v2, "Detection:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 124
    const-string v1, "Which app is in front. Accessibility: instant events, fastest and best battery. Usage Access: checks every half second, slightly more battery. One detection permission is enough."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    :cond_2a
    :goto_2a
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_41

    .line 131
    check-cast p0, Landroid/view/ViewGroup;

    .line 132
    const/4 v0, 0x0

    :goto_31
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_41

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->relabelDetection(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_31

    .line 134
    :cond_41
    return-void
.end method

.method private static rounded(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 95
    const/16 v0, 0x18

    invoke-static {p0, p1, p2, v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->rounded(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private static rounded(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .line 100
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 101
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 102
    invoke-static {p0, p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 103
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 104
    if-eqz p2, :cond_1e

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 105
    :cond_1e
    return-object v0
.end method

.method private static select(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 6

    .line 477
    nop

    .line 478
    invoke-static {p0, p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 480
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Writing engine not switched: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " permission needed, popup to Permissions page"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->logFallback(Ljava/lang/String;)V

    .line 482
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 483
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->permissionPopup(Landroid/app/Activity;Ljava/lang/String;)V

    .line 484
    return-void

    .line 487
    :cond_32
    :try_start_32
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dr_writer_engine"

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_43
    .catchall {:try_start_32 .. :try_end_43} :catchall_44

    goto :goto_45

    .line 488
    :catchall_44
    move-exception v0

    :goto_45
    nop

    .line 489
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->pillText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 490
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Writing engine: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p0, p2, v0}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V

    .line 492
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Writing engine selected: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->logFallback(Ljava/lang/String;)V

    .line 493
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 494
    return-void
.end method

.method private static selectDetection(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 8

    .line 451
    nop

    .line 452
    invoke-static {p0, p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->detectionReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 453
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Detection engine not switched: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 454
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->detectionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " permission needed, popup to Permissions page"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 453
    invoke-static {p2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->logFallback(Ljava/lang/String;)V

    .line 456
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 457
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->detectionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->permissionPopup(Landroid/app/Activity;Ljava/lang/String;)V

    .line 458
    return-void

    .line 460
    :cond_32
    nop

    .line 461
    const/4 v0, 0x0

    :try_start_34
    invoke-static {p0, p3}, Lcom/rrs/dravion/ui/DravionEngine;->requestSwitch(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v1
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_39

    .line 462
    goto :goto_42

    :catchall_39
    move-exception v1

    const-string v2, "DravionWriterChoice"

    const-string v3, "requestSwitch failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    .line 463
    :goto_42
    if-eqz p2, :cond_58

    .line 464
    :try_start_44
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionEngine;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_4f
    .catchall {:try_start_44 .. :try_end_4f} :catchall_50

    .line 465
    goto :goto_58

    :catchall_50
    move-exception v2

    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->detectionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 467
    :cond_58
    :goto_58
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dr_active_engine_toast"

    const-string v3, "Active engine: "

    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 468
    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->detectionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 467
    invoke-static {p0, p2, v0}, Lcom/rrs/dravion/ui/DravionPillToast;->show(Landroid/content/Context;Ljava/lang/String;I)V

    .line 470
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Detection engine selected: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p3}, Lcom/rrs/dravion/ui/DravionWriterChoice;->detectionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " ok="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->logFallback(Ljava/lang/String;)V

    .line 472
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 473
    return-void
.end method

.method public static showDetectionSheet(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3

    .line 397
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->showEngineSheet(Landroid/app/Activity;Landroid/widget/TextView;Z)V

    .line 398
    return-void
.end method

.method private static showEngineSheet(Landroid/app/Activity;Landroid/widget/TextView;Z)V
    .registers 27

    .line 291
    move-object/from16 v0, p0

    const-string v1, "One detection permission + one writing permission is enough to run MiraHz. Best battery: Accessibility detection + Modify writing."

    .line 292
    :try_start_4
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 293
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 294
    const/16 v9, 0x14

    invoke-static {v0, v9}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 295
    const/16 v10, 0xa

    invoke-static {v0, v10}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v7, v2, v3, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 296
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 297
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->mutedColor(Landroid/content/Context;)I

    move-result v3

    const/16 v4, 0x64

    const/4 v11, 0x0

    invoke-static {v0, v3, v11, v4}, Lcom/rrs/dravion/ui/DravionWriterChoice;->rounded(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 298
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x28

    invoke-static {v0, v12}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, 0x4

    invoke-static {v0, v5}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 299
    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 300
    const/16 v13, 0xe

    invoke-static {v0, v13}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 301
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 303
    nop

    .line 304
    if-eqz p2, :cond_55

    const-string v2, "Detection engine"

    goto :goto_57

    :cond_55
    const-string v2, "Writing engine"

    .line 303
    :goto_57
    invoke-static {v0, v2, v9, v8}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    nop

    .line 306
    nop

    .line 309
    nop

    .line 305
    invoke-static {v0, v1, v13, v11}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    .line 313
    const/4 v2, 0x6

    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v11, v3, v11, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 314
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 315
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 316
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 317
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 318
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Close"

    .line 319
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 317
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionUi;->showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    move-result-object v14
    :try_end_90
    .catchall {:try_start_4 .. :try_end_90} :catchall_24f

    .line 320
    const-string v15, "modify"

    const/4 v1, 0x2

    const/4 v6, 0x3

    if-eqz p2, :cond_a2

    .line 321
    :try_start_96
    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "accessibility"

    aput-object v2, v1, v11

    const-string v2, "usage"

    aput-object v2, v1, v8

    move-object v5, v1

    goto :goto_af

    .line 322
    :cond_a2
    new-array v2, v6, [Ljava/lang/String;

    aput-object v15, v2, v11

    const-string v3, "wireless"

    aput-object v3, v2, v8

    const-string v3, "shizuku"

    aput-object v3, v2, v1

    move-object v5, v2

    .line 323
    :goto_af
    array-length v4, v5

    const/4 v3, 0x0

    :goto_b1
    if-ge v3, v4, :cond_239

    aget-object v2, v5, v3

    .line 324
    if-eqz p2, :cond_bc

    .line 325
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->detectionReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v16

    goto :goto_c0

    :cond_bc
    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v16

    .line 326
    :goto_c0
    if-eqz p2, :cond_cb

    .line 327
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionEngine;->preference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    goto :goto_d3

    .line 328
    :cond_cb
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->choice(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_d3
    .catchall {:try_start_96 .. :try_end_d3} :catchall_24f

    .line 329
    :goto_d3
    const-string v18, ""

    if-eqz p2, :cond_de

    :try_start_d7
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->detectionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v9, v19

    goto :goto_fe

    .line 330
    :cond_de
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_f4

    const-string v12, " (recommended)"

    goto :goto_f6

    :cond_f4
    move-object/from16 v12, v18

    :goto_f6
    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 331
    :goto_fe
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_10c

    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->detectionDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v6, v21

    goto :goto_112

    .line 332
    :cond_10c
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->description(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v6, v21

    :goto_112
    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 333
    if-eqz v16, :cond_11b

    const-string v12, "\nPermission: ready"

    goto :goto_11d

    .line 334
    :cond_11b
    const-string v12, "\nPermission needed - tap to set up"

    :goto_11d
    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 335
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 336
    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 337
    const/16 v1, 0x10

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 338
    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v0, v13}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v13

    move-object/from16 v23, v2

    const/16 v1, 0xe

    invoke-static {v0, v1}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v12, v11, v8, v13, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 339
    const/16 v2, 0x40

    invoke-static {v0, v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 340
    const/4 v2, 0x1

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 341
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 342
    if-eqz v10, :cond_165

    .line 343
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result v2

    const/4 v8, 0x0

    invoke-static {v0, v2, v8}, Lcom/rrs/dravion/ui/DravionWriterChoice;->rounded(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    goto :goto_177

    .line 344
    :cond_165
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->pale(Landroid/content/Context;)I

    move-result v2

    const-string v8, "drOutline"

    .line 345
    const v11, -0x3b334a

    const/4 v13, 0x0

    invoke-static {v0, v8, v13, v11}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v8

    .line 344
    invoke-static {v0, v2, v8}, Lcom/rrs/dravion/ui/DravionWriterChoice;->rounded(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    .line 342
    :goto_177
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 346
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 347
    const/4 v8, 0x1

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 348
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/4 v13, -0x2

    invoke-direct {v8, v1, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    const/16 v1, 0x10

    const/4 v8, 0x1

    invoke-static {v0, v9, v1, v8}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    .line 351
    if-eqz v10, :cond_19f

    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 352
    :cond_19f
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    const/16 v1, 0xd

    const/4 v8, 0x0

    invoke-static {v0, v6, v1, v8}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    .line 354
    if-eqz v10, :cond_1b2

    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 355
    :cond_1b2
    const/4 v6, 0x3

    invoke-static {v0, v6}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v1, v9, v8, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 356
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 357
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 358
    if-eqz v10, :cond_1c5

    const-string v18, "\u2713"

    :cond_1c5
    move-object/from16 v1, v18

    const/16 v8, 0x14

    const/4 v9, 0x1

    invoke-static {v0, v1, v8, v9}, Lcom/rrs/dravion/ui/DravionWriterChoice;->label(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    .line 359
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 360
    if-eqz v10, :cond_1da

    .line 361
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I

    move-result v2

    goto :goto_1de

    :cond_1da
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result v2

    .line 360
    :goto_1de
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 362
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 363
    const/16 v10, 0x28

    invoke-static {v0, v10}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v11

    const/4 v13, -0x2

    invoke-direct {v2, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 362
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 365
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v11, -0x2

    invoke-direct {v1, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 368
    const/16 v11, 0xa

    invoke-static {v0, v11}, Lcom/rrs/dravion/ui/DravionWriterChoice;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 369
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    new-instance v13, Lcom/rrs/dravion/ui/DravionWriterChoice$2;

    const/16 v16, 0xe

    move-object v1, v13

    move-object/from16 v17, v23

    move/from16 v2, p2

    move/from16 v18, v3

    move-object/from16 v3, p0

    move/from16 v19, v4

    move-object v4, v14

    move-object/from16 v20, v5

    move-object/from16 v5, p1

    const/16 v22, 0x3

    move-object/from16 v6, v17

    invoke-direct/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionWriterChoice$2;-><init>(ZLandroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 376
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_226
    .catchall {:try_start_d7 .. :try_end_226} :catchall_24f

    .line 323
    add-int/lit8 v3, v18, 0x1

    move/from16 v4, v19

    move-object/from16 v5, v20

    const/4 v6, 0x3

    const/4 v8, 0x1

    const/16 v9, 0x14

    const/16 v10, 0xa

    const/4 v11, 0x0

    const/16 v12, 0x28

    const/16 v13, 0xe

    goto/16 :goto_b1

    .line 379
    :cond_239
    const/4 v1, -0x2

    :try_start_23a
    invoke-virtual {v14, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    .line 380
    if-eqz v1, :cond_24d

    .line 381
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 382
    invoke-static/range {p0 .. p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextColor(I)V
    :try_end_24b
    .catchall {:try_start_23a .. :try_end_24b} :catchall_24c

    goto :goto_24d

    .line 384
    :catchall_24c
    move-exception v0

    :cond_24d
    :goto_24d
    nop

    .line 387
    goto :goto_257

    .line 385
    :catchall_24f
    move-exception v0

    .line 386
    const-string v1, "DravionWriterChoice"

    const-string v2, "showEngineSheet failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 388
    :goto_257
    return-void
.end method

.method private static showSheet(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3

    .line 391
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->showEngineSheet(Landroid/app/Activity;Landroid/widget/TextView;Z)V

    .line 392
    return-void
.end method

.method public static skipDirect(Landroid/content/Context;)Z
    .registers 3

    .line 62
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->choice(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 63
    const-string v1, "modify"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private static textColor(Landroid/content/Context;)I
    .registers 4

    .line 85
    nop

    .line 86
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->effectiveDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    const v0, -0x161020

    goto :goto_e

    :cond_b
    const v0, -0xe8e3ef

    .line 85
    :goto_e
    const/4 v1, 0x0

    const v2, 0x1010036

    invoke-static {p0, v1, v2, v0}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0
.end method
