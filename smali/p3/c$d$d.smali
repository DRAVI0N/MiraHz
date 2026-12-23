.class public Lp3/c$d$d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lp3/c$j;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lp3/c$d;->k(Ljava/lang/Object;Ljava/util/List;Ljava/util/List;Z)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:[I

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Ljava/util/List;

.field public final synthetic d:Lp3/c$d;


# direct methods
.method public constructor <init>(Lp3/c$d;[ILjava/util/List;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lp3/c$d$d;->d:Lp3/c$d;

    iput-object p2, p0, Lp3/c$d$d;->a:[I

    iput-object p3, p0, Lp3/c$d$d;->b:Ljava/util/List;

    iput-object p4, p0, Lp3/c$d$d;->c:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public d(IILjava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lp3/c$d$d;->a:[I

    const/4 v0, 0x0

    aput p2, p1, v0

    iget-object p1, p0, Lp3/c$d$d;->b:Ljava/util/List;

    if-eqz p1, :cond_0

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    iget-object p0, p0, Lp3/c$d$d;->c:Ljava/util/List;

    if-eqz p0, :cond_1

    invoke-interface {p0, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1
    return-void
.end method
