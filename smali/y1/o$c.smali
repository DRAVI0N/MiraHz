.class public Ly1/o$c;
.super Ly1/w;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ly1/o;->m0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ly1/w<",
        "TS;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ly1/o;


# direct methods
.method public constructor <init>(Ly1/o;)V
    .locals 0

    iput-object p1, p0, Ly1/o$c;->a:Ly1/o;

    invoke-direct {p0}, Ly1/w;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;)V"
        }
    .end annotation

    iget-object p1, p0, Ly1/o$c;->a:Ly1/o;

    sget v0, Ly1/o;->F0:I

    .line 1
    invoke-virtual {p1}, Ly1/o;->n0()V

    .line 2
    iget-object p0, p0, Ly1/o$c;->a:Ly1/o;

    .line 3
    iget-object p1, p0, Ly1/o;->E0:Landroid/widget/Button;

    .line 4
    iget-object p0, p0, Ly1/o;->t0:Ly1/d;

    .line 5
    invoke-interface {p0}, Ly1/d;->g()Z

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method
