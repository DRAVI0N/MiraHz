.class public final Lb3/b$a;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb3/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Lc3/d;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb3/b$a;->a:Landroid/view/View;

    invoke-static {p1}, Lc3/d;->b(Landroid/view/View;)Lc3/d;

    move-result-object p1

    iput-object p1, p0, Lb3/b$a;->b:Lc3/d;

    return-void
.end method
