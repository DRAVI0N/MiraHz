.class public Landroidx/lifecycle/CompositeGeneratedAdaptersObserver;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroidx/lifecycle/d;


# instance fields
.field public final a:[Landroidx/lifecycle/b;


# direct methods
.method public constructor <init>([Landroidx/lifecycle/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/CompositeGeneratedAdaptersObserver;->a:[Landroidx/lifecycle/b;

    return-void
.end method


# virtual methods
.method public f(Lz0/h;Landroidx/lifecycle/c$b;)V
    .locals 7

    new-instance v0, Lh/p;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lh/p;-><init>(I)V

    iget-object v2, p0, Landroidx/lifecycle/CompositeGeneratedAdaptersObserver;->a:[Landroidx/lifecycle/b;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_0

    aget-object v6, v2, v5

    invoke-interface {v6, p1, p2, v4, v0}, Landroidx/lifecycle/b;->a(Lz0/h;Landroidx/lifecycle/c$b;ZLh/p;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/lifecycle/CompositeGeneratedAdaptersObserver;->a:[Landroidx/lifecycle/b;

    array-length v2, p0

    :goto_1
    if-ge v4, v2, :cond_1

    aget-object v3, p0, v4

    invoke-interface {v3, p1, p2, v1, v0}, Landroidx/lifecycle/b;->a(Lz0/h;Landroidx/lifecycle/c$b;ZLh/p;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
