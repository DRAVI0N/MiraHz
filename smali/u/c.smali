.class public Lu/c;
.super Ljava/lang/Object;
.source ""


# instance fields
.field public a:Lu/e;

.field public b:Lu/e;

.field public c:Lu/e;

.field public d:Lu/e;

.field public e:Lu/e;

.field public f:Lu/e;

.field public g:Lu/e;

.field public h:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lu/e;",
            ">;"
        }
    .end annotation
.end field

.field public i:I

.field public j:I

.field public k:F

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:Z

.field public q:Z

.field public r:Z

.field public s:Z

.field public t:Z


# direct methods
.method public constructor <init>(Lu/e;IZ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lu/c;->k:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lu/c;->p:Z

    iput-object p1, p0, Lu/c;->a:Lu/e;

    iput p2, p0, Lu/c;->o:I

    iput-boolean p3, p0, Lu/c;->p:Z

    return-void
.end method
