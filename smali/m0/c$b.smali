.class public Lm0/c$b;
.super Lm0/c$a;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lm0/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>(Lm0/c;)V
    .locals 0

    invoke-direct {p0, p1}, Lm0/c$a;-><init>(Lm0/c;)V

    return-void
.end method


# virtual methods
.method public findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 0

    iget-object p0, p0, Lm0/c$a;->a:Lm0/c;

    invoke-virtual {p0, p1}, Lm0/c;->b(I)Lm0/b;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1
    :cond_0
    iget-object p0, p0, Lm0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    return-object p0
.end method
