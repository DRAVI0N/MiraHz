.class public abstract Lk4/i;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public d:J

.field public e:Lk4/j;


# direct methods
.method public constructor <init>()V
    .locals 3

    sget-object v0, Lk4/g;->d:Lk4/g;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lk4/i;->d:J

    iput-object v0, p0, Lk4/i;->e:Lk4/j;

    return-void
.end method

.method public constructor <init>(JLk4/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lk4/i;->d:J

    iput-object p3, p0, Lk4/i;->e:Lk4/j;

    return-void
.end method
