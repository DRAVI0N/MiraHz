.class public final Lh4/s0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lh4/x;
.implements Lh4/f;


# static fields
.field public static final d:Lh4/s0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lh4/s0;

    invoke-direct {v0}, Lh4/s0;-><init>()V

    sput-object v0, Lh4/s0;->d:Lh4/s0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c()V
    .locals 0

    return-void
.end method

.method public d(Ljava/lang/Throwable;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    const-string p0, "NonDisposableHandle"

    return-object p0
.end method
