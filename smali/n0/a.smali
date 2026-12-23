.class public Ln0/a;
.super Landroid/view/inputmethod/InputConnectionWrapper;
.source ""


# instance fields
.field public final synthetic a:Ln0/c;


# direct methods
.method public constructor <init>(Landroid/view/inputmethod/InputConnection;ZLn0/c;)V
    .locals 0

    iput-object p3, p0, Ln0/a;->a:Ln0/c;

    invoke-direct {p0, p1, p2}, Landroid/view/inputmethod/InputConnectionWrapper;-><init>(Landroid/view/inputmethod/InputConnection;Z)V

    return-void
.end method


# virtual methods
.method public commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z
    .locals 3

    iget-object v0, p0, Ln0/a;->a:Ln0/c;

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 1
    :cond_0
    new-instance v1, Ln0/d;

    new-instance v2, Ln0/d$a;

    invoke-direct {v2, p1}, Ln0/d$a;-><init>(Ljava/lang/Object;)V

    invoke-direct {v1, v2}, Ln0/d;-><init>(Ln0/d$b;)V

    .line 2
    :goto_0
    check-cast v0, Ln0/b;

    invoke-virtual {v0, v1, p2, p3}, Ln0/b;->a(Ln0/d;ILandroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroid/view/inputmethod/InputConnectionWrapper;->commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method
