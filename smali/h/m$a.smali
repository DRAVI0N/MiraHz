.class public Lh/m$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ll0/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lh/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lh/m;


# direct methods
.method public constructor <init>(Lh/m;)V
    .locals 0

    iput-object p1, p0, Lh/m$a;->d:Lh/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public f(Landroid/view/KeyEvent;)Z
    .locals 0

    iget-object p0, p0, Lh/m$a;->d:Lh/m;

    invoke-virtual {p0, p1}, Lh/m;->c(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
