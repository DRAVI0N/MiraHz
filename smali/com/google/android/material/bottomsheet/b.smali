.class public Lcom/google/android/material/bottomsheet/b;
.super Lh/n;
.source ""


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh/n;-><init>()V

    return-void
.end method


# virtual methods
.method public f0(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 1

    new-instance p1, Lcom/google/android/material/bottomsheet/a;

    invoke-virtual {p0}, Lw0/f;->j()Landroid/content/Context;

    move-result-object v0

    .line 1
    iget p0, p0, Lw0/d;->d0:I

    .line 2
    invoke-direct {p1, v0, p0}, Lcom/google/android/material/bottomsheet/a;-><init>(Landroid/content/Context;I)V

    return-object p1
.end method

.method public j0()V
    .locals 2

    .line 1
    iget-object v0, p0, Lw0/d;->j0:Landroid/app/Dialog;

    .line 2
    instance-of v1, v0, Lcom/google/android/material/bottomsheet/a;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/google/android/material/bottomsheet/a;

    .line 3
    iget-object v1, v0, Lcom/google/android/material/bottomsheet/a;->f:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/a;->e()Landroid/widget/FrameLayout;

    :cond_0
    iget-object v0, v0, Lcom/google/android/material/bottomsheet/a;->f:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 4
    iget-boolean v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->C:Z

    :cond_1
    const/4 v0, 0x0

    .line 5
    invoke-virtual {p0, v0, v0}, Lw0/d;->e0(ZZ)V

    return-void
.end method
