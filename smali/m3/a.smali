.class public final Lm3/a;
.super Ljava/lang/Object;
.source "Fix64CancelListener"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final a:Lm3/c;


# direct methods
.method public constructor <init>(Lm3/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm3/a;->a:Lm3/c;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lm3/a;->a:Lm3/c;

    if-eqz v0, :done

    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/b;->j0()V

    :done
    return-void
.end method
