.class public final Lx0/d;
.super Lx0/g;
.source ""


# direct methods
.method public constructor <init>(Lw0/f;)V
    .locals 1

    const-string v0, "Attempting to get target fragment from fragment "

    invoke-static {v0, p1}, Lx/d;->f(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lx0/g;-><init>(Lw0/f;Ljava/lang/String;)V

    return-void
.end method
