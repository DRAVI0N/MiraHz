.class public Lg1/b$g;
.super Landroid/animation/AnimatorListenerAdapter;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lg1/b;->k(Landroid/view/ViewGroup;Lg1/n;Lg1/n;)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private mViewBounds:Lg1/b$i;


# direct methods
.method public constructor <init>(Lg1/b;Lg1/b$i;)V
    .locals 0

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    iput-object p2, p0, Lg1/b$g;->mViewBounds:Lg1/b$i;

    return-void
.end method
