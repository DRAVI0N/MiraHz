.class public Ln/a;
.super Le/c;
.source ""


# static fields
.field public static volatile c:Ln/a;


# instance fields
.field public b:Le/c;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Le/c;-><init>(I)V

    new-instance v0, Ln/b;

    invoke-direct {v0}, Ln/b;-><init>()V

    iput-object v0, p0, Ln/a;->b:Le/c;

    return-void
.end method

.method public static e()Ln/a;
    .locals 2

    sget-object v0, Ln/a;->c:Ln/a;

    if-eqz v0, :cond_0

    sget-object v0, Ln/a;->c:Ln/a;

    return-object v0

    :cond_0
    const-class v0, Ln/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Ln/a;->c:Ln/a;

    if-nez v1, :cond_1

    new-instance v1, Ln/a;

    invoke-direct {v1}, Ln/a;-><init>()V

    sput-object v1, Ln/a;->c:Ln/a;

    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Ln/a;->c:Ln/a;

    return-object v0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public a()Z
    .locals 0

    iget-object p0, p0, Ln/a;->b:Le/c;

    invoke-virtual {p0}, Le/c;->a()Z

    move-result p0

    return p0
.end method

.method public b(Ljava/lang/Runnable;)V
    .locals 0

    iget-object p0, p0, Ln/a;->b:Le/c;

    invoke-virtual {p0, p1}, Le/c;->b(Ljava/lang/Runnable;)V

    return-void
.end method
