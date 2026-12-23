.class public Lg1/h$b;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lg1/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:Landroid/view/View;

.field public b:Ljava/lang/String;

.field public c:Lg1/n;

.field public d:Lg1/s;

.field public e:Lg1/h;


# direct methods
.method public constructor <init>(Landroid/view/View;Ljava/lang/String;Lg1/h;Lg1/s;Lg1/n;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/h$b;->a:Landroid/view/View;

    iput-object p2, p0, Lg1/h$b;->b:Ljava/lang/String;

    iput-object p5, p0, Lg1/h$b;->c:Lg1/n;

    iput-object p4, p0, Lg1/h$b;->d:Lg1/s;

    iput-object p3, p0, Lg1/h$b;->e:Lg1/h;

    return-void
.end method
