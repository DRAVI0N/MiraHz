.class public Lw0/q$e;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lw0/u;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lw0/q;->b(Lw0/n;Lw0/j;Lw0/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lw0/f;


# direct methods
.method public constructor <init>(Lw0/q;Lw0/f;)V
    .locals 0

    iput-object p2, p0, Lw0/q$e;->d:Lw0/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Lw0/q;Lw0/f;)V
    .locals 0

    iget-object p0, p0, Lw0/q$e;->d:Lw0/f;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
