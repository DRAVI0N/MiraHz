.class public Lcom/google/android/material/bottomsheet/a$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ll0/m;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/material/bottomsheet/a;->f(ILandroid/view/View;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/material/bottomsheet/a;


# direct methods
.method public constructor <init>(Lcom/google/android/material/bottomsheet/a;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/material/bottomsheet/a$a;->a:Lcom/google/android/material/bottomsheet/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ll0/a0;)Ll0/a0;
    .locals 3

    iget-object p1, p0, Lcom/google/android/material/bottomsheet/a$a;->a:Lcom/google/android/material/bottomsheet/a;

    .line 1
    iget-object v0, p1, Lcom/google/android/material/bottomsheet/a;->m:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$d;

    if-eqz v0, :cond_0

    .line 2
    iget-object p1, p1, Lcom/google/android/material/bottomsheet/a;->f:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 3
    iget-object p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->P:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/a$a;->a:Lcom/google/android/material/bottomsheet/a;

    new-instance v0, Lcom/google/android/material/bottomsheet/a$f;

    .line 5
    iget-object v1, p1, Lcom/google/android/material/bottomsheet/a;->i:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, p2, v2}, Lcom/google/android/material/bottomsheet/a$f;-><init>(Landroid/view/View;Ll0/a0;Lcom/google/android/material/bottomsheet/a$a;)V

    .line 7
    iput-object v0, p1, Lcom/google/android/material/bottomsheet/a;->m:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$d;

    .line 8
    iget-object p0, p0, Lcom/google/android/material/bottomsheet/a$a;->a:Lcom/google/android/material/bottomsheet/a;

    .line 9
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/a;->f:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 10
    iget-object p0, p0, Lcom/google/android/material/bottomsheet/a;->m:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$d;

    .line 11
    invoke-virtual {p1, p0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->s(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$d;)V

    return-object p2
.end method
