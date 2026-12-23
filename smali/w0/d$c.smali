.class public Lw0/d$c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

    iput-object p1, p0, Lw0/d$c;->d:Lw0/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SyntheticAccessor"
        }
    .end annotation

    iget-object p0, p0, Lw0/d$c;->d:Lw0/d;

    .line 1
    iget-object p1, p0, Lw0/d;->j0:Landroid/app/Dialog;

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p0, p1}, Lw0/d;->onDismiss(Landroid/content/DialogInterface;)V

    :cond_0
    return-void
.end method
