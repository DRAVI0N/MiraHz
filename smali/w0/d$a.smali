.class public Lw0/d$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lw0/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lw0/d;


# direct methods
.method public constructor <init>(Lw0/d;)V
    .locals 0

    iput-object p1, p0, Lw0/d$a;->d:Lw0/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SyntheticAccessor"
        }
    .end annotation

    iget-object p0, p0, Lw0/d$a;->d:Lw0/d;

    .line 1
    iget-object v0, p0, Lw0/d;->b0:Landroid/content/DialogInterface$OnDismissListener;

    .line 2
    iget-object p0, p0, Lw0/d;->j0:Landroid/app/Dialog;

    .line 3
    invoke-interface {v0, p0}, Landroid/content/DialogInterface$OnDismissListener;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method
