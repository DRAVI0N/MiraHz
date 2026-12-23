.class public final Lh4/p0;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final a:Lk1/k;

.field public static final b:Lk1/k;

.field public static final c:Lk1/k;

.field public static final d:Lk1/k;

.field public static final e:Lk1/k;

.field public static final f:Lh4/y;

.field public static final g:Lh4/y;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lk1/k;

    const-string v1, "COMPLETING_ALREADY"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lh4/p0;->a:Lk1/k;

    new-instance v0, Lk1/k;

    const-string v1, "COMPLETING_WAITING_CHILDREN"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lh4/p0;->b:Lk1/k;

    new-instance v0, Lk1/k;

    const-string v1, "COMPLETING_RETRY"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lh4/p0;->c:Lk1/k;

    new-instance v0, Lk1/k;

    const-string v1, "TOO_LATE_TO_CANCEL"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lh4/p0;->d:Lk1/k;

    new-instance v0, Lk1/k;

    const-string v1, "SEALED"

    invoke-direct {v0, v1}, Lk1/k;-><init>(Ljava/lang/String;)V

    sput-object v0, Lh4/p0;->e:Lk1/k;

    new-instance v0, Lh4/y;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lh4/y;-><init>(Z)V

    sput-object v0, Lh4/p0;->f:Lh4/y;

    new-instance v0, Lh4/y;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lh4/y;-><init>(Z)V

    sput-object v0, Lh4/p0;->g:Lh4/y;

    return-void
.end method
