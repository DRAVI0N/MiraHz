.class public final Lh4/c0;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final a:Lk1/k;

.field public static final b:Lk1/k;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lk1/k;

    const-string v1, "REMOVED_TASK"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lh4/c0;->a:Lk1/k;

    new-instance v0, Lk1/k;

    const-string v1, "CLOSED_EMPTY"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lh4/c0;->b:Lk1/k;

    return-void
.end method
