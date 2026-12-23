.class public Lg1/a;
.super Lg1/m;
.source ""


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lg1/m;-><init>()V

    const/4 v0, 0x1

    .line 1
    invoke-virtual {p0, v0}, Lg1/m;->J(I)Lg1/m;

    new-instance v1, Lg1/c;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lg1/c;-><init>(I)V

    invoke-virtual {p0, v1}, Lg1/m;->H(Lg1/h;)Lg1/m;

    new-instance v1, Lg1/b;

    invoke-direct {v1}, Lg1/b;-><init>()V

    invoke-virtual {p0, v1}, Lg1/m;->H(Lg1/h;)Lg1/m;

    new-instance v1, Lg1/c;

    invoke-direct {v1, v0}, Lg1/c;-><init>(I)V

    invoke-virtual {p0, v1}, Lg1/m;->H(Lg1/h;)Lg1/m;

    return-void
.end method
