.class public final Lf/c;
.super Lf/a;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lf/a<",
        "Landroid/content/Intent;",
        "Le/a;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lf/a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILandroid/content/Intent;)Ljava/lang/Object;
    .locals 0

    .line 1
    new-instance p0, Le/a;

    invoke-direct {p0, p1, p2}, Le/a;-><init>(ILandroid/content/Intent;)V

    return-object p0
.end method
