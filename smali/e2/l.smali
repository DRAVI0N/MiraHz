.class public final Le2/l;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ll0/m;


# instance fields
.field public final synthetic a:Le2/n$a;

.field public final synthetic b:Le2/n$b;


# direct methods
.method public constructor <init>(Le2/n$a;Le2/n$b;)V
    .locals 0

    iput-object p1, p0, Le2/l;->a:Le2/n$a;

    iput-object p2, p0, Le2/l;->b:Le2/n$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ll0/a0;)Ll0/a0;
    .locals 9

    iget-object v0, p0, Le2/l;->a:Le2/n$a;

    iget-object p0, p0, Le2/l;->b:Le2/n$b;

    .line 1
    iget v1, p0, Le2/n$b;->a:I

    iget v2, p0, Le2/n$b;->c:I

    iget p0, p0, Le2/n$b;->d:I

    .line 2
    check-cast v0, Lr1/b;

    .line 3
    iget-object v3, v0, Lr1/b;->b:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    invoke-virtual {p2}, Ll0/a0;->e()I

    move-result v4

    .line 4
    iput v4, v3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->r:I

    .line 5
    invoke-static {p1}, Le2/n;->b(Landroid/view/View;)Z

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    iget-object v7, v0, Lr1/b;->b:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 6
    iget-boolean v8, v7, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->m:Z

    if-eqz v8, :cond_0

    .line 7
    invoke-virtual {p2}, Ll0/a0;->b()I

    move-result v4

    .line 8
    iput v4, v7, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->q:I

    .line 9
    iget-object v4, v0, Lr1/b;->b:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 10
    iget v4, v4, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->q:I

    add-int/2addr v4, p0

    .line 11
    :cond_0
    iget-object p0, v0, Lr1/b;->b:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 12
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->n:Z

    if-eqz p0, :cond_2

    if-eqz v3, :cond_1

    move p0, v2

    goto :goto_0

    :cond_1
    move p0, v1

    .line 13
    :goto_0
    invoke-virtual {p2}, Ll0/a0;->c()I

    move-result v5

    add-int/2addr v5, p0

    :cond_2
    iget-object p0, v0, Lr1/b;->b:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 14
    iget-boolean p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->o:Z

    if-eqz p0, :cond_4

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    .line 15
    :goto_1
    invoke-virtual {p2}, Ll0/a0;->d()I

    move-result p0

    add-int v6, p0, v1

    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result p0

    invoke-virtual {p1, v5, p0, v6, v4}, Landroid/view/View;->setPadding(IIII)V

    iget-boolean p0, v0, Lr1/b;->a:Z

    if-eqz p0, :cond_5

    iget-object p0, v0, Lr1/b;->b:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 16
    iget-object p1, p2, Ll0/a0;->a:Ll0/a0$j;

    invoke-virtual {p1}, Ll0/a0$j;->f()Le0/b;

    move-result-object p1

    .line 17
    iget p1, p1, Le0/b;->d:I

    .line 18
    iput p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->k:I

    .line 19
    :cond_5
    iget-object p0, v0, Lr1/b;->b:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 20
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->m:Z

    if-nez p1, :cond_6

    .line 21
    iget-boolean p1, v0, Lr1/b;->a:Z

    if-eqz p1, :cond_7

    :cond_6
    const/4 p1, 0x0

    .line 22
    invoke-virtual {p0, p1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->M(Z)V

    :cond_7
    return-object p2
.end method
