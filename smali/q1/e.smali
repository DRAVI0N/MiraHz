.class public Lq1/e;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic d:Landroidx/appcompat/widget/ActionMenuView;

.field public final synthetic e:I

.field public final synthetic f:Z

.field public final synthetic g:Lcom/google/android/material/bottomappbar/BottomAppBar;


# direct methods
.method public constructor <init>(Lcom/google/android/material/bottomappbar/BottomAppBar;Landroidx/appcompat/widget/ActionMenuView;IZ)V
    .locals 0

    iput-object p1, p0, Lq1/e;->g:Lcom/google/android/material/bottomappbar/BottomAppBar;

    iput-object p2, p0, Lq1/e;->d:Landroidx/appcompat/widget/ActionMenuView;

    iput p3, p0, Lq1/e;->e:I

    iput-boolean p4, p0, Lq1/e;->f:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lq1/e;->d:Landroidx/appcompat/widget/ActionMenuView;

    iget-object v1, p0, Lq1/e;->g:Lcom/google/android/material/bottomappbar/BottomAppBar;

    iget v2, p0, Lq1/e;->e:I

    iget-boolean p0, p0, Lq1/e;->f:Z

    invoke-virtual {v1, v0, v2, p0}, Lcom/google/android/material/bottomappbar/BottomAppBar;->D(Landroidx/appcompat/widget/ActionMenuView;IZ)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->setTranslationX(F)V

    return-void
.end method
