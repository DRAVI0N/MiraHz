.class public Lg1/m$b;
.super Lg1/k;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lg1/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:Lg1/m;


# direct methods
.method public constructor <init>(Lg1/m;)V
    .locals 0

    invoke-direct {p0}, Lg1/k;-><init>()V

    iput-object p1, p0, Lg1/m$b;->a:Lg1/m;

    return-void
.end method


# virtual methods
.method public a(Lg1/h;)V
    .locals 1

    iget-object p1, p0, Lg1/m$b;->a:Lg1/m;

    iget-boolean v0, p1, Lg1/m;->D:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lg1/h;->F()V

    iget-object p0, p0, Lg1/m$b;->a:Lg1/m;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg1/m;->D:Z

    :cond_0
    return-void
.end method

.method public d(Lg1/h;)V
    .locals 2

    iget-object v0, p0, Lg1/m$b;->a:Lg1/m;

    iget v1, v0, Lg1/m;->C:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lg1/m;->C:I

    if-nez v1, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lg1/m;->D:Z

    invoke-virtual {v0}, Lg1/h;->m()V

    :cond_0
    invoke-virtual {p1, p0}, Lg1/h;->v(Lg1/h$d;)Lg1/h;

    return-void
.end method
