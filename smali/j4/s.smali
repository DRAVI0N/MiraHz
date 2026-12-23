.class public final Lj4/s;
.super Ljava/lang/Object;
.source ""


# instance fields
.field public final a:Lt3/f;

.field public final b:[Ljava/lang/Object;

.field public final c:[Lh4/v0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lkotlinx/coroutines/ThreadContextElement<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public d:I


# direct methods
.method public constructor <init>(Lt3/f;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj4/s;->a:Lt3/f;

    new-array p1, p2, [Ljava/lang/Object;

    iput-object p1, p0, Lj4/s;->b:[Ljava/lang/Object;

    new-array p1, p2, [Lh4/v0;

    iput-object p1, p0, Lj4/s;->c:[Lh4/v0;

    return-void
.end method
