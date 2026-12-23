.class public final Ll0/u$q;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/OnReceiveContentListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ll0/u;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "q"
.end annotation


# instance fields
.field public final a:Ll0/n;


# direct methods
.method public constructor <init>(Ll0/n;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll0/u$q;->a:Ll0/n;

    return-void
.end method


# virtual methods
.method public onReceiveContent(Landroid/view/View;Landroid/view/ContentInfo;)Landroid/view/ContentInfo;
    .locals 2

    .line 1
    new-instance v0, Ll0/c;

    new-instance v1, Ll0/c$d;

    invoke-direct {v1, p2}, Ll0/c$d;-><init>(Landroid/view/ContentInfo;)V

    invoke-direct {v0, v1}, Ll0/c;-><init>(Ll0/c$e;)V

    .line 2
    iget-object p0, p0, Ll0/u$q;->a:Ll0/n;

    invoke-interface {p0, p1, v0}, Ll0/n;->a(Landroid/view/View;Ll0/c;)Ll0/c;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-ne p0, v0, :cond_1

    return-object p2

    .line 3
    :cond_1
    iget-object p0, p0, Ll0/c;->a:Ll0/c$e;

    invoke-interface {p0}, Ll0/c$e;->c()Landroid/view/ContentInfo;

    move-result-object p0

    return-object p0
.end method
