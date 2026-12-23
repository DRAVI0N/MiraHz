.class public Lw0/q$d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lw0/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lw0/q;


# direct methods
.method public constructor <init>(Lw0/q;)V
    .locals 0

    iput-object p1, p0, Lw0/q$d;->d:Lw0/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object p0, p0, Lw0/q$d;->d:Lw0/q;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lw0/q;->A(Z)Z

    return-void
.end method
