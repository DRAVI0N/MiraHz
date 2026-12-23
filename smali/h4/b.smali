.class public final Lh4/b;
.super Lh4/a0;
.source ""


# instance fields
.field public final j:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Ljava/lang/Thread;)V
    .locals 0

    invoke-direct {p0}, Lh4/a0;-><init>()V

    iput-object p1, p0, Lh4/b;->j:Ljava/lang/Thread;

    return-void
.end method


# virtual methods
.method public u()Ljava/lang/Thread;
    .locals 0

    iget-object p0, p0, Lh4/b;->j:Ljava/lang/Thread;

    return-object p0
.end method
