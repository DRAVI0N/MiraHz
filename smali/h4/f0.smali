.class public final Lh4/f0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lh4/g0;


# instance fields
.field public final d:Lh4/r0;


# direct methods
.method public constructor <init>(Lh4/r0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh4/f0;->d:Lh4/r0;

    return-void
.end method


# virtual methods
.method public a()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public b()Lh4/r0;
    .locals 0

    iget-object p0, p0, Lh4/f0;->d:Lh4/r0;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
