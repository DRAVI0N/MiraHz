.class public Lh/t$b;
.super Ll0/y;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lh/t;


# direct methods
.method public constructor <init>(Lh/t;)V
    .locals 0

    iput-object p1, p0, Lh/t$b;->a:Lh/t;

    invoke-direct {p0}, Ll0/y;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 0

    iget-object p0, p0, Lh/t$b;->a:Lh/t;

    const/4 p1, 0x0

    iput-object p1, p0, Lh/t;->t:Ll/h;

    iget-object p0, p0, Lh/t;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->requestLayout()V

    return-void
.end method
