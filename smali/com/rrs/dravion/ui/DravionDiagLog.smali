.class public final Lcom/rrs/dravion/ui/DravionDiagLog;
.super Ljava/lang/Object;
.source "DravionDiagLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rrs/dravion/ui/DravionDiagLog$Row;
    }
.end annotation


# static fields
.field private static final LEVEL_COLORS:[I

.field private static final LEVEL_LETTERS:[C

.field private static final LEVEL_NAMES:[Ljava/lang/String;

.field private static activityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static countRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static filterEnabled:Z

.field private static handler:Landroid/os/Handler;

.field private static including:Ljava/lang/String;

.field private static final levels:[Z

.field private static paused:Z

.field private static query:Ljava/lang/String;

.field private static rowsRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field private static ticker:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 40
    const-string v0, "VERBOSE"

    const-string v1, "DEBUG"

    const-string v2, "INFO"

    const-string v3, "WARNING"

    const-string v4, "ERROR"

    const-string v5, "FATAL"

    const-string v6, "SILENT"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->LEVEL_NAMES:[Ljava/lang/String;

    .line 42
    const/4 v0, 0x7

    new-array v1, v0, [C

    fill-array-data v1, :array_34

    sput-object v1, Lcom/rrs/dravion/ui/DravionDiagLog;->LEVEL_LETTERS:[C

    .line 43
    new-array v1, v0, [I

    fill-array-data v1, :array_40

    sput-object v1, Lcom/rrs/dravion/ui/DravionDiagLog;->LEVEL_COLORS:[I

    .line 47
    const/4 v1, 0x1

    sput-boolean v1, Lcom/rrs/dravion/ui/DravionDiagLog;->filterEnabled:Z

    .line 48
    new-array v0, v0, [Z

    fill-array-data v0, :array_52

    sput-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->levels:[Z

    .line 49
    const-string v0, ""

    sput-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->including:Ljava/lang/String;

    .line 50
    sput-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->query:Ljava/lang/String;

    return-void

    :array_34
    .array-data 2
        0x56s
        0x44s
        0x49s
        0x57s
        0x45s
        0x46s
        0x53s
    .end array-data

    nop

    :array_40
    .array-data 4
        -0x85858e
        -0xb5804b
        -0xa473b6
        -0x3865e5
        -0x3fc6d5
        -0x84e05e
        -0xaaaaab
    .end array-data

    :array_52
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$102(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 39
    sput-object p0, Lcom/rrs/dravion/ui/DravionDiagLog;->query:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200()V
    .registers 0

    .line 39
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->render()V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;)V
    .registers 1

    .line 39
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDiagLog;->showFilterSheet(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$400()Z
    .registers 1

    .line 39
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionDiagLog;->paused:Z

    return v0
.end method

.method static synthetic access$402(Z)Z
    .registers 1

    .line 39
    sput-boolean p0, Lcom/rrs/dravion/ui/DravionDiagLog;->paused:Z

    return p0
.end method

.method static synthetic access$500()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 39
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->rowsRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$600()Landroid/os/Handler;
    .registers 1

    .line 39
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$702(Z)Z
    .registers 1

    .line 39
    sput-boolean p0, Lcom/rrs/dravion/ui/DravionDiagLog;->filterEnabled:Z

    return p0
.end method

.method static synthetic access$802(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 39
    sput-object p0, Lcom/rrs/dravion/ui/DravionDiagLog;->including:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900()[Z
    .registers 1

    .line 39
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->levels:[Z

    return-object v0
.end method


# Fix211: in-app Diagnostics instance is unattached; dialogs/toasts/
# themed views must use the host Activity context (real window +
# theme), else WindowManager null crash and white plain buttons.
.method private static host211(Landroid/app/Activity;)Landroid/app/Activity;
    .locals 1
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionSmooth;->host211(Landroid/app/Activity;)Landroid/app/Activity;
    move-result-object v0
    return-object v0
.end method

.method public static buildCard(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .registers 10
    # Fix212: views/dialogs use host (themed, real window), but
    # Copy/Export clicks must go to the DiagnosticsActivity itself
    # (it implements OnClickListener, tags 6/7); host TabActivity
    # does not, casting it crashed the whole log section.
    move-object v8, p0
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDiagLog;->host211(Landroid/app/Activity;)Landroid/app/Activity;
    move-result-object p0

    .line 200
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->activityRef:Ljava/lang/ref/WeakReference;

    .line 201
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    const/16 v2, 0x14

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 204
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 205
    const-string v3, "dr_card_full_bg"

    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 206
    const v3, 0x7f090227

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setId(I)V

    .line 207
    # Fix228: log card FLAT. It is the tallest card on the page
    # (300 rows) and the last one; its elevation shadow spread
    # into a huge grey blob in the 96dp bottom padding above
    # the dock. No elevation/translationZ, no shadow at the end.
    const/4 v3, 0x0

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setTranslationZ(F)V

    .line 208
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 209
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 212
    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 213
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    const-string v2, "Event log"

    const/16 v3, 0x10

    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionDiagLog;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 216
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 217
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 220
    const-string v3, "Search logs"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 221
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 222
    sget-object v3, Lcom/rrs/dravion/ui/DravionDiagLog;->query:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 223
    const-string v3, "colorOnBackground"

    const/high16 v5, -0x1000000

    invoke-static {p0, v3, v5}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 224
    const-string v3, "drMuted"

    const v5, -0x888888

    invoke-static {p0, v3, v5}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 225
    const/16 v6, 0x30

    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setMinHeight(I)V
    # Fix221: rounded search field + vector search icon, theme tint
    const-string v6, "dr_diag_search_bg223"
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v6
    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v6, 0x10
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v6
    const/16 v7, 0x8
    invoke-static {p0, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v7
    invoke-virtual {v2, v6, v7, v6, v7}, Landroid/widget/EditText;->setPadding(IIII)V
    const-string v6, "dr_ic_search"
    invoke-static {p0, v6}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v6
    const/16 v7, 0x14
    invoke-static {p0, v7}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v7
    const/4 v3, 0x0
    invoke-virtual {v6, v3, v3, v7, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    # Fix223: search icon accent tint, theme match
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v3
    invoke-virtual {v6, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    const/4 v3, 0x0
    invoke-virtual {v2, v6, v3, v3, v3}, Landroid/widget/EditText;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setCompoundDrawablePadding(I)V
    new-instance v8, Landroid/widget/LinearLayout;
    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v6, 0x11
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setGravity(I)V
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, 0x0
    const/4 v3, -0x2
    const/high16 v1, 0x3f800000
    invoke-direct {v6, v7, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v1, 0x1
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    .line 226
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionSmooth;->noAutoFocus(Landroid/widget/EditText;)V
    .line 227
    new-instance v6, Lcom/rrs/dravion/ui/DravionDiagLog$1;

    invoke-direct {v6}, Lcom/rrs/dravion/ui/DravionDiagLog$1;-><init>()V

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    # Fix221: Filter + Pause/Play 48dp vector icon buttons in search row
    move-object v1, p0
    const-string v2, "dr_ic_filter"
    const-string v3, "Filters"
    const/4 v4, 0x0
    new-instance v5, Lcom/rrs/dravion/ui/DravionDiagLog$2;
    invoke-direct {v5, p0}, Lcom/rrs/dravion/ui/DravionDiagLog$2;-><init>(Landroid/app/Activity;)V
    const/4 v6, 0x0
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionDiag221;->iconBtn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;I)Landroid/widget/ImageButton;
    move-result-object v2
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    sget-boolean v6, Lcom/rrs/dravion/ui/DravionDiagLog;->paused:Z
    if-eqz v6, :pause_icon221
    const-string v2, "dr_ic_play"
    const-string v3, "Play"
    goto :pause_have221
    :pause_icon221
    const-string v2, "dr_ic_pause"
    const-string v3, "Pause"
    :pause_have221
    move-object v1, p0
    const/4 v4, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0
    invoke-static/range {v1 .. v6}, Lcom/rrs/dravion/ui/DravionDiag221;->iconBtn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;I)Landroid/widget/ImageButton;
    move-result-object v2
    new-instance v7, Lcom/rrs/dravion/ui/DravionDiagLog$3;
    invoke-direct {v7, v2}, Lcom/rrs/dravion/ui/DravionDiagLog$3;-><init>(Landroid/widget/ImageButton;)V
    invoke-virtual {v2, v7}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v3, "colorOnBackground"
    const/high16 v5, -0x1000000
    .line 257
    const-string v2, ""

    const/16 v6, 0xd

    invoke-static {p0, v2, v6}, Lcom/rrs/dravion/ui/DravionDiagLog;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 258
    invoke-static {p0, v3, v5}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 259
    const/16 v3, 0xa

    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 260
    const/4 v5, 0x6

    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v6

    .line 259
    invoke-virtual {v2, v4, v3, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 261
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 262
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lcom/rrs/dravion/ui/DravionDiagLog;->countRef:Ljava/lang/ref/WeakReference;

    .line 264
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 265
    const/4 v1, 0x1
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x60
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v3
    const/4 v6, 0x0
    invoke-virtual {v2, v6, v6, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    .line 266
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 267
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/rrs/dravion/ui/DravionDiagLog;->rowsRef:Ljava/lang/ref/WeakReference;

    # Fix221: Copy/Export moved to Diagnostics toolbar (icon row)
    .line 282
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->render()V

    .line 283
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->startTicker()V

    .line 284
    return-object v0
.end method

.method private static button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/Button;
    .registers 6

    .line 183
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 184
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 185
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    # Fix213: accent pill like app Apply buttons. dr_pill_selected
    # resolved preset olive while custom-accent onPrimary was dark
    # text -> dark-on-dark. Runtime primary + onPrimary pair.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I

    move-result v1

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0x64

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->onPrimary(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 188
    const/16 v1, 0x30

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 189
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 191
    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 192
    invoke-virtual {v1, p0, p1, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 193
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    return-object v0
.end method

.method private static col(Landroid/app/Activity;Ljava/lang/String;I)I
    .registers 4

    .line 171
    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0
.end method

.method public static currentText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 153
    :try_start_0
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->filterActive()Z

    move-result p0

    if-nez p0, :cond_7

    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEventLog;->capLog(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 154
    :cond_7
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionDiagLog;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 156
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;

    .line 157
    invoke-static {v1}, Lcom/rrs/dravion/ui/DravionDiagLog;->matches(Lcom/rrs/dravion/ui/DravionDiagLog$Row;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 158
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_31

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 159
    :cond_31
    iget-object v1, v1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->raw:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    :cond_36
    goto :goto_14

    .line 162
    :cond_37
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_3b
    .catchall {:try_start_0 .. :try_end_3b} :catchall_3c

    return-object p0

    .line 163
    :catchall_3c
    move-exception p0

    .line 164
    return-object p1
.end method

.method public static filterActive()Z
    .registers 6

    .line 129
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionDiagLog;->filterEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 130
    :cond_6
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    if-lez v0, :cond_14

    return v2

    .line 131
    :cond_14
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->including:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_21

    return v2

    .line 132
    :cond_21
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->levels:[Z

    array-length v3, v0

    move v4, v1

    :goto_25
    if-ge v4, v3, :cond_2f

    aget-boolean v5, v0, v4

    .line 133
    if-nez v5, :cond_2c

    return v2

    .line 132
    :cond_2c
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    .line 135
    :cond_2f
    return v1
.end method

.method private static levelOf(Ljava/lang/String;Z)I
    .registers 2

    .line 64
    if-nez p1, :cond_4

    const/4 p0, 0x6

    return p0

    .line 65
    :cond_4
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 66
    const-string p1, "verifyerror"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b3

    const-string p1, "fatal"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1c

    goto/16 :goto_b3

    .line 67
    :cond_1c
    const-string p1, "error"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b1

    const-string p1, "exception"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b1

    .line 68
    const-string p1, "crash"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_36

    goto/16 :goto_b1

    .line 69
    :cond_36
    const-string p1, "failed"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_af

    const-string p1, "zz221waiting"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_af

    .line 70
    const-string p1, "zz221retry"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_af

    const-string p1, "stuck"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_af

    .line 71
    const-string p1, "zz221fallback"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_af

    const-string p1, "zz221watchdog"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_af

    .line 72
    const-string p1, "zz221denied"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_af

    const-string p1, "not working"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_af

    .line 73
    const-string p1, "zz221could not"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7f

    goto :goto_af

    .line 74
    :cond_7f
    const-string p1, "zz221 -> "

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_ad

    const-string p1, "zz221overlay"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_ad

    .line 75
    const-string p1, "zz221raw"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_98

    goto :goto_ad

    .line 76
    :cond_98
    const-string p1, "tick"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_ab

    const-string p1, "check detail"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_a9

    goto :goto_ab

    .line 77
    :cond_a9
    const/4 p0, 0x2

    return p0

    .line 76
    :cond_ab
    :goto_ab
    const/4 p0, 0x0

    return p0

    .line 75
    :cond_ad
    :goto_ad
    const/4 p0, 0x1

    return p0

    .line 73
    :cond_af
    :goto_af
    const/4 p0, 0x3

    return p0

    .line 68
    :cond_b1
    :goto_b1
    const/4 p0, 0x4

    return p0

    .line 66
    :cond_b3
    :goto_b3
    const/4 p0, 0x5

    return p0
.end method

.method private static matches(Lcom/rrs/dravion/ui/DravionDiagLog$Row;)Z
    .registers 7

    .line 139
    sget-boolean v0, Lcom/rrs/dravion/ui/DravionDiagLog;->filterEnabled:Z

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    .line 140
    :cond_6
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->levels:[Z

    iget v2, p0, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->level:I

    aget-boolean v0, v0, v2

    const/4 v2, 0x0

    if-nez v0, :cond_10

    return v2

    .line 141
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->tag:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Lcom/rrs/dravion/ui/DravionDiagLog;->LEVEL_NAMES:[Ljava/lang/String;

    iget v5, p0, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->level:I

    aget-object v4, v4, v5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->msg:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 142
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 143
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->including:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 144
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_58

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_58

    return v2

    .line 145
    :cond_58
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 146
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_71

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_71

    return v2

    .line 147
    :cond_71
    return v1
.end method

.method private static parse(Ljava/lang/String;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/rrs/dravion/ui/DravionDiagLog$Row;",
            ">;"
        }
    .end annotation

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 105
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionEventLog;->capLog(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_86

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_86

    .line 106
    :cond_f
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 107
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v1

    add-int/lit16 v3, v3, -0x3e8

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_18
    if-ge v3, v1, :cond_85

    aget-object v4, p0, v3

    .line 108
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_27

    goto :goto_82

    .line 109
    :cond_27
    new-instance v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/rrs/dravion/ui/DravionDiagLog$Row;-><init>(Lcom/rrs/dravion/ui/DravionDiagLog$1;)V

    .line 110
    iput-object v4, v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->raw:Ljava/lang/String;

    .line 111
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0xa

    if-le v6, v7, :cond_53

    .line 112
    invoke-virtual {v4, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-eqz v6, :cond_53

    .line 113
    const/4 v6, 0x2

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x3a

    if-ne v6, v7, :cond_53

    .line 114
    const/4 v6, 0x5

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v7, :cond_53

    const/4 v6, 0x1

    goto :goto_54

    :cond_53
    move v6, v2

    .line 115
    :goto_54
    if-eqz v6, :cond_69

    .line 116
    const/16 v7, 0x8

    invoke-virtual {v4, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->time:Ljava/lang/String;

    .line 117
    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->msg:Ljava/lang/String;

    goto :goto_6f

    .line 119
    :cond_69
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->msg:Ljava/lang/String;

    .line 121
    :goto_6f
    iget-object v4, v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->msg:Ljava/lang/String;

    invoke-static {v4, v6}, Lcom/rrs/dravion/ui/DravionDiagLog;->levelOf(Ljava/lang/String;Z)I

    move-result v4

    iput v4, v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->level:I

    .line 122
    iget-object v4, v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->msg:Ljava/lang/String;

    invoke-static {v4}, Lcom/rrs/dravion/ui/DravionDiagLog;->tagOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->tag:Ljava/lang/String;

    .line 123
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    :goto_82
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 125
    :cond_85
    return-object v0

    .line 105
    :cond_86
    :goto_86
    return-object v0
.end method

.method private static render()V
    .registers 12

    .line 309
    :try_start_0
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->activityRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v0, v1

    goto :goto_d

    :cond_7
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 310
    :goto_d
    sget-object v2, Lcom/rrs/dravion/ui/DravionDiagLog;->rowsRef:Ljava/lang/ref/WeakReference;

    if-nez v2, :cond_13

    move-object v2, v1

    goto :goto_19

    :cond_13
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 311
    :goto_19
    sget-object v3, Lcom/rrs/dravion/ui/DravionDiagLog;->countRef:Ljava/lang/ref/WeakReference;

    if-nez v3, :cond_1e

    :goto_1d
    goto :goto_25

    :cond_1e
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    goto :goto_1d

    .line 312
    :goto_25
    if-eqz v0, :cond_14e

    if-nez v2, :cond_2b

    goto/16 :goto_14e

    .line 313
    :cond_2b
    const-string v3, "log"

    const-string v4, ""

    invoke-static {v0, v3, v4}, Lcom/rrs/dravion/ui/DravionEventLog;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 314
    invoke-static {v3}, Lcom/rrs/dravion/ui/DravionDiagLog;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 315
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 316
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_40
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_56

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/rrs/dravion/ui/DravionDiagLog$Row;

    .line 317
    invoke-static {v6}, Lcom/rrs/dravion/ui/DravionDiagLog;->matches(Lcom/rrs/dravion/ui/DravionDiagLog$Row;)Z

    move-result v7

    if-eqz v7, :cond_55

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 318
    :cond_55
    goto :goto_40

    .line 319
    :cond_56
    const/4 v5, 0x0

    if-eqz v1, :cond_101

    .line 320
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 321
    const-string v7, "Showing "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    const/16 v9, 0x12c

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " of "

    .line 322
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " logs (newest first; copy/export chronological)"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    invoke-static {}, Lcom/rrs/dravion/ui/DravionDiagLog;->filterActive()Z

    move-result v7

    if-eqz v7, :cond_f1

    .line 324
    const-string v7, "  (filter active"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 325
    sget-object v7, Lcom/rrs/dravion/ui/DravionDiagLog;->query:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x22

    if-lez v7, :cond_ab

    .line 326
    const-string v7, ", search \""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v9, Lcom/rrs/dravion/ui/DravionDiagLog;->query:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 328
    :cond_ab
    sget-object v7, Lcom/rrs/dravion/ui/DravionDiagLog;->including:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_ca

    .line 329
    const-string v7, ", including \""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v9, Lcom/rrs/dravion/ui/DravionDiagLog;->including:Ljava/lang/String;

    .line 330
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 332
    :cond_ca
    nop

    .line 333
    sget-object v7, Lcom/rrs/dravion/ui/DravionDiagLog;->levels:[Z

    array-length v8, v7

    move v9, v5

    move v10, v9

    :goto_d0
    if-ge v9, v8, :cond_db

    aget-boolean v11, v7, v9

    if-nez v11, :cond_d8

    add-int/lit8 v10, v10, 0x1

    :cond_d8
    add-int/lit8 v9, v9, 0x1

    goto :goto_d0

    .line 334
    :cond_db
    if-lez v10, :cond_ec

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " levels off"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    :cond_ec
    const/16 v7, 0x29

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 337
    :cond_f1
    sget-boolean v7, Lcom/rrs/dravion/ui/DravionDiagLog;->paused:Z

    if-eqz v7, :cond_fa

    const-string v7, "  (paused)"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    :cond_fa
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    :cond_101
    invoke-static {v2}, Lcom/rrs/dravion/ui/DravionSmooth;->stashDiag(Landroid/widget/LinearLayout;)V
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 341
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12c

    .line 342
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_113

    .line 343
    const-string v1, "No events yet. Switch apps with monitoring on, then refresh."

    goto :goto_115

    .line 345
    :cond_113
    const-string v1, "No logs match the current filter."

    :goto_115
    nop

    .line 342
    const/16 v3, 0xd

    invoke-static {v0, v1, v3}, Lcom/rrs/dravion/ui/DravionDiagLog;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 346
    const-string v3, "drMuted"

    const v4, -0x888888

    invoke-static {v0, v3, v4}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 347
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 348
    return-void

    .line 350
    :cond_12c
    # Fix209: recycled row views (pool reuse, no 300 new rows per tick)
    invoke-static {v0, v2, v4}, Lcom/rrs/dravion/ui/DravionDiag221;->renderGrouped(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;)V
    return-void
    # Fix205 newest first: render the newest 300 rows in
    # reverse (index size-1 down to max(0, size-300)). The
    # stored log and copy/export (currentText) stay
    # chronological; only this display order changes, so
    # search/filter/pause/clear work exactly as before.
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    move v5, v1

    add-int/lit16 v5, v5, -0x12c

    const/4 v3, 0x0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v1, v1, -0x1

    .line 351
    nop

    :goto_137
    if-lt v1, v5, :cond_14d

    .line 352
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/rrs/dravion/ui/DravionDiagLog$Row;

    invoke-static {v0, v3}, Lcom/rrs/dravion/ui/DravionDiagLog;->rowView(Landroid/app/Activity;Lcom/rrs/dravion/ui/DravionDiagLog$Row;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_14a
    .catchall {:try_start_0 .. :try_end_14a} :catchall_14f

    .line 351
    add-int/lit8 v1, v1, -0x1

    goto :goto_137

    .line 356
    :cond_14d
    goto :goto_150

    .line 312
    :cond_14e
    :goto_14e
    return-void

    .line 354
    :catchall_14f
    move-exception v0

    .line 357
    :goto_150
    return-void
.end method

.method private static rowView(Landroid/app/Activity;Lcom/rrs/dravion/ui/DravionDiagLog$Row;)Landroid/view/View;
    .registers 9

    .line 360
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 361
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 362
    const/4 v2, 0x6

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 364
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 365
    sget-object v3, Lcom/rrs/dravion/ui/DravionDiagLog;->LEVEL_LETTERS:[C

    iget v4, p1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->level:I

    aget-char v3, v3, v4

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 367
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 368
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 369
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 370
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 371
    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 372
    const/16 v4, 0x8

    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 373
    sget-object v4, Lcom/rrs/dravion/ui/DravionDiagLog;->LEVEL_COLORS:[I

    iget v5, p1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->level:I

    aget v4, v4, v5

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 374
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 375
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 376
    const/16 v4, 0x1c

    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 377
    const/4 v4, 0x2

    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0xa

    invoke-static {p0, v5}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v3, v1, v4, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 378
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 379
    sget-object v3, Lcom/rrs/dravion/ui/DravionDiagLog;->LEVEL_NAMES:[Ljava/lang/String;

    iget v4, p1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->level:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 380
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 382
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 383
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 384
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 386
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->tag:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->time:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_c1

    .line 387
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->time:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_c3

    :cond_c1
    const-string v4, ""

    :goto_c3
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 386
    const/16 v4, 0xc

    invoke-static {p0, v1, v4}, Lcom/rrs/dravion/ui/DravionDiagLog;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 388
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 389
    const-string v4, "drMuted"

    const v5, -0x888888

    invoke-static {p0, v4, v5}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 390
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 391
    iget-object p1, p1, Lcom/rrs/dravion/ui/DravionDiagLog$Row;->msg:Ljava/lang/String;

    const/16 v1, 0xd

    invoke-static {p0, p1, v1}, Lcom/rrs/dravion/ui/DravionDiagLog;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p0

    .line 392
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 393
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 394
    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 395
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 396
    return-object v0
.end method


# Fix211: themed filter controls (rounded inner surface input,
# accent checkbox) matching app cards in Light/Dark/AMOLED.
.method private static styleFilter211(Landroid/app/Activity;Landroid/view/View;)V
    .locals 3
    if-eqz p0, :done
    if-eqz p1, :done
    :try_start
    instance-of v0, p1, Landroid/widget/CheckBox;
    if-eqz v0, :check_edit
    move-object v0, p1
    check-cast v0, Landroid/widget/CheckBox;
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionAccent;->primary(Landroid/content/Context;)I
    move-result v1
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V
    goto :try_end
    :check_edit
    instance-of v0, p1, Landroid/widget/EditText;
    if-eqz v0, :try_end
    const-string v0, "dr_card_inner_bg"
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v0, 0xc
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v0
    const/16 v1, 0x8
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v1
    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/view/View;->setPadding(IIII)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    goto :done
    :catch
    move-exception v0
    :done
    return-void
.end method

.method private static showFilterSheet(Landroid/app/Activity;)V
    .registers 12
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionDiagLog;->host211(Landroid/app/Activity;)Landroid/app/Activity;
    move-result-object p0

    .line 402
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 403
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 404
    const/16 v2, 0x14

    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 405
    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    const-string v3, "dr_bottom_sheet_bg"
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionUi;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual {v0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 407
    const-string v3, "Filter"

    invoke-static {p0, v3, v2}, Lcom/rrs/dravion/ui/DravionDiagLog;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 408
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 409
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 410
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionDiagLog;->styleFilter211(Landroid/app/Activity;Landroid/view/View;)V

    .line 412
    new-instance v2, Landroid/widget/CheckBox;

    invoke-direct {v2, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 413
    const-string v4, "Enabled"

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 414
    sget-boolean v4, Lcom/rrs/dravion/ui/DravionDiagLog;->filterEnabled:Z

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 415
    const/16 v4, 0x30

    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setMinHeight(I)V

    .line 416
    const-string v5, "colorOnBackground"

    const/high16 v6, -0x1000000

    invoke-static {p0, v5, v6}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 417
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionDiagLog;->styleFilter211(Landroid/app/Activity;Landroid/view/View;)V

    .line 418
    new-instance v7, Lcom/rrs/dravion/ui/DravionDiagLog$5;

    invoke-direct {v7}, Lcom/rrs/dravion/ui/DravionDiagLog$5;-><init>()V

    invoke-virtual {v2, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 426
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 427
    const-string v7, "Including"

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 428
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 429
    sget-object v1, Lcom/rrs/dravion/ui/DravionDiagLog;->including:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 430
    invoke-static {p0, v5, v6}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 431
    const-string v1, "drMuted"

    const v7, -0x888888

    invoke-static {p0, v1, v7}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 432
    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 433
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionDiagLog;->styleFilter211(Landroid/app/Activity;Landroid/view/View;)V

    .line 434
    new-instance v8, Lcom/rrs/dravion/ui/DravionDiagLog$6;

    invoke-direct {v8}, Lcom/rrs/dravion/ui/DravionDiagLog$6;-><init>()V

    invoke-virtual {v2, v8}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 443
    const-string v2, "Log levels"

    invoke-static {p0, v2, v3}, Lcom/rrs/dravion/ui/DravionDiagLog;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 444
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 445
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 446
    const/16 v8, 0xe

    invoke-static {p0, v8}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v8

    .line 447
    const/4 v9, 0x6

    invoke-static {p0, v9}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v9

    .line 446
    const/4 v10, 0x0

    invoke-virtual {v2, v10, v8, v10, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 448
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionDiagLog;->styleFilter211(Landroid/app/Activity;Landroid/view/View;)V

    .line 450
    move v2, v10

    :goto_ab
    sget-object v8, Lcom/rrs/dravion/ui/DravionDiagLog;->LEVEL_NAMES:[Ljava/lang/String;

    array-length v9, v8

    if-ge v2, v9, :cond_de

    .line 451
    nop

    .line 452
    new-instance v9, Landroid/widget/CheckBox;

    invoke-direct {v9, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 453
    aget-object v8, v8, v2

    invoke-virtual {v9, v8}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 454
    sget-object v8, Lcom/rrs/dravion/ui/DravionDiagLog;->levels:[Z

    aget-boolean v8, v8, v2

    invoke-virtual {v9, v8}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 455
    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/widget/CheckBox;->setMinHeight(I)V

    .line 456
    invoke-static {p0, v5, v6}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 457
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v9}, Lcom/rrs/dravion/ui/DravionDiagLog;->styleFilter211(Landroid/app/Activity;Landroid/view/View;)V

    .line 458
    new-instance v8, Lcom/rrs/dravion/ui/DravionDiagLog$7;

    invoke-direct {v8, v2}, Lcom/rrs/dravion/ui/DravionDiagLog$7;-><init>(I)V

    invoke-virtual {v9, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 450
    add-int/lit8 v2, v2, 0x1

    goto :goto_ab

    .line 468
    :cond_de
    const-string v2, "Empty fields will not be used during filtering"

    const/16 v4, 0xd

    invoke-static {p0, v2, v4}, Lcom/rrs/dravion/ui/DravionDiagLog;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 470
    invoke-static {p0, v1, v7}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 471
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 472
    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v2, v10, v1, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 473
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v2}, Lcom/rrs/dravion/ui/DravionDiagLog;->styleFilter211(Landroid/app/Activity;Landroid/view/View;)V

    .line 475
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 476
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 477
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 478
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 479
    const-string p0, "Close"

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 480
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->showBottomDialog(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    .line 481
    return-void
.end method

.method private static startTicker()V
    .registers 4

    .line 288
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->handler:Landroid/os/Handler;

    if-nez v0, :cond_f

    .line 289
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->handler:Landroid/os/Handler;

    .line 291
    :cond_f
    sget-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->ticker:Ljava/lang/Runnable;

    if-eqz v0, :cond_18

    .line 292
    sget-object v1, Lcom/rrs/dravion/ui/DravionDiagLog;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 294
    :cond_18
    new-instance v0, Lcom/rrs/dravion/ui/DravionDiagLog$4;

    invoke-direct {v0}, Lcom/rrs/dravion/ui/DravionDiagLog$4;-><init>()V

    sput-object v0, Lcom/rrs/dravion/ui/DravionDiagLog;->ticker:Ljava/lang/Runnable;

    .line 304
    sget-object v1, Lcom/rrs/dravion/ui/DravionDiagLog;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 305
    return-void
.end method

.method private static tagOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 81
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 82
    const-string v0, "self-check"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p0, "Self-check"

    return-object p0

    .line 83
    :cond_11
    const-string v0, "accessibility"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string p0, "Accessibility"

    return-object p0

    .line 84
    :cond_1c
    const-string v0, "keep-alive"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8f

    const-string v0, "engine"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2d

    goto :goto_8f

    .line 85
    :cond_2d
    const-string v0, "overlay"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_38

    const-string p0, "Overlay"

    return-object p0

    .line 86
    :cond_38
    const-string v0, "shizuku"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_43

    const-string p0, "Shizuku"

    return-object p0

    .line 87
    :cond_43
    const-string v0, "usage"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4e

    const-string p0, "Usage"

    return-object p0

    .line 88
    :cond_4e
    const-string v0, "battery"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_59

    const-string p0, "Battery"

    return-object p0

    .line 89
    :cond_59
    const-string v0, "smart"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_64

    const-string p0, "Smart"

    return-object p0

    .line 90
    :cond_64
    const-string v0, "backup"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8c

    const-string v0, "restore"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_75

    goto :goto_8c

    .line 91
    :cond_75
    const-string v0, "filter"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_89

    const-string v0, "diagnostic"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_86

    goto :goto_89

    .line 92
    :cond_86
    const-string p0, "MiraHz"

    return-object p0

    .line 91
    :cond_89
    :goto_89
    const-string p0, "Diagnostics"

    return-object p0

    .line 90
    :cond_8c
    :goto_8c
    const-string p0, "Backup"

    return-object p0

    .line 84
    :cond_8f
    :goto_8f
    const-string p0, "Engine"

    return-object p0
.end method

.method private static text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 4

    .line 175
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 176
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 178
    const-string p1, "colorOnBackground"

    const/high16 p2, -0x1000000

    invoke-static {p0, p1, p2}, Lcom/rrs/dravion/ui/DravionDiagLog;->col(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    return-object v0
.end method
