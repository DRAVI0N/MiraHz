.class public Ly3/a;
.super Lx3/a;
.source ""


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lx3/a;-><init>()V

    return-void
.end method


# virtual methods
.method public b()Lb4/c;
    .locals 0

    new-instance p0, Lc4/a;

    invoke-direct {p0}, Lc4/a;-><init>()V

    return-object p0
.end method
