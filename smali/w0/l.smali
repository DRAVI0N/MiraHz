.class public Lw0/l;
.super Ljava/lang/Object;
.source ""


# instance fields
.field public final a:Lw0/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lw0/n<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lw0/n;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lw0/n<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw0/l;->a:Lw0/n;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 0

    iget-object p0, p0, Lw0/l;->a:Lw0/n;

    iget-object p0, p0, Lw0/n;->g:Lw0/q;

    invoke-virtual {p0}, Lw0/q;->Q()V

    return-void
.end method
