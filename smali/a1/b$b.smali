.class public La1/b$b;
.super Lz0/o;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = La1/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field public static final d:Lz0/q$b;


# instance fields
.field public c:Lr/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr/i<",
            "La1/b$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, La1/b$b$a;

    invoke-direct {v0}, La1/b$b$a;-><init>()V

    sput-object v0, La1/b$b;->d:Lz0/q$b;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lz0/o;-><init>()V

    new-instance v0, Lr/i;

    invoke-direct {v0}, Lr/i;-><init>()V

    iput-object v0, p0, La1/b$b;->c:Lr/i;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 5

    iget-object p0, p0, La1/b$b;->c:Lr/i;

    .line 1
    iget v0, p0, Lr/i;->f:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-gtz v0, :cond_1

    .line 2
    iget-object v3, p0, Lr/i;->e:[Ljava/lang/Object;

    move v4, v2

    :goto_0
    if-ge v4, v0, :cond_0

    aput-object v1, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iput v2, p0, Lr/i;->f:I

    return-void

    .line 3
    :cond_1
    iget-object p0, p0, Lr/i;->e:[Ljava/lang/Object;

    aget-object p0, p0, v2

    .line 4
    check-cast p0, La1/b$a;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    throw v1
.end method
