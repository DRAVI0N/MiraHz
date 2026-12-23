.class public Ls/h$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ls/h;->m(Ls/j;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ls/j;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ls/h;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Ls/j;

    check-cast p2, Ls/j;

    .line 1
    iget p0, p1, Ls/j;->e:I

    iget p1, p2, Ls/j;->e:I

    sub-int/2addr p0, p1

    return p0
.end method
