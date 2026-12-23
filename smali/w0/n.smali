.class public abstract Lw0/n;
.super Lw0/j;
.source ""


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lw0/j;"
    }
.end annotation


# instance fields
.field public final d:Landroid/app/Activity;

.field public final e:Landroid/content/Context;

.field public final f:Landroid/os/Handler;

.field public final g:Lw0/q;


# direct methods
.method public constructor <init>(Lw0/i;)V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 1
    invoke-direct {p0}, Lw0/j;-><init>()V

    new-instance v1, Lw0/r;

    invoke-direct {v1}, Lw0/r;-><init>()V

    iput-object v1, p0, Lw0/n;->g:Lw0/q;

    iput-object p1, p0, Lw0/n;->d:Landroid/app/Activity;

    const-string v1, "context == null"

    invoke-static {p1, v1}, Lg/b;->d(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lw0/n;->e:Landroid/content/Context;

    iput-object v0, p0, Lw0/n;->f:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public abstract i()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation
.end method

.method public abstract j()Landroid/view/LayoutInflater;
.end method

.method public abstract k()V
.end method
