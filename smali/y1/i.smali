.class public Ly1/i;
.super Ll0/a;
.source ""


# instance fields
.field public final synthetic d:Ly1/g;


# direct methods
.method public constructor <init>(Ly1/g;)V
    .locals 0

    iput-object p1, p0, Ly1/i;->d:Ly1/g;

    invoke-direct {p0}, Ll0/a;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Landroid/view/View;Lm0/b;)V
    .locals 2

    .line 1
    iget-object v0, p0, Ll0/a;->a:Landroid/view/View$AccessibilityDelegate;

    .line 2
    iget-object v1, p2, Lm0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 3
    invoke-virtual {v0, p1, v1}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 4
    iget-object p1, p0, Ly1/i;->d:Ly1/g;

    .line 5
    iget-object p1, p1, Ly1/g;->i0:Landroid/view/View;

    .line 6
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    iget-object p0, p0, Ly1/i;->d:Ly1/g;

    if-nez p1, :cond_0

    const p1, 0x7f1000ae

    goto :goto_0

    :cond_0
    const p1, 0x7f1000ac

    :goto_0
    invoke-virtual {p0, p1}, Lw0/f;->t(I)Ljava/lang/String;

    move-result-object p0

    .line 7
    iget-object p1, p2, Lm0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setHintText(Ljava/lang/CharSequence;)V

    return-void
.end method
