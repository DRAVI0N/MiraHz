.class public Lz0/a;
.super Lz0/o;
.source ""


# instance fields
.field public c:Landroid/app/Application;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 0

    invoke-direct {p0}, Lz0/o;-><init>()V

    iput-object p1, p0, Lz0/a;->c:Landroid/app/Application;

    return-void
.end method
