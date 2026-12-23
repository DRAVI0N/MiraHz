.class public abstract La4/b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Le4/a;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        La4/b$a;
    }
.end annotation


# instance fields
.field public transient d:Le4/a;

.field public final e:Ljava/lang/Object;

.field public final f:Ljava/lang/Class;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La4/b;->e:Ljava/lang/Object;

    iput-object p2, p0, La4/b;->f:Ljava/lang/Class;

    iput-object p3, p0, La4/b;->g:Ljava/lang/String;

    iput-object p4, p0, La4/b;->h:Ljava/lang/String;

    iput-boolean p5, p0, La4/b;->i:Z

    return-void
.end method


# virtual methods
.method public a()Le4/c;
    .locals 2

    iget-object v0, p0, La4/b;->f:Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-boolean p0, p0, La4/b;->i:Z

    if-eqz p0, :cond_1

    .line 1
    sget-object p0, La4/k;->a:La4/l;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    new-instance p0, La4/j;

    const-string v1, ""

    invoke-direct {p0, v0, v1}, La4/j;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    goto :goto_0

    .line 3
    :cond_1
    invoke-static {v0}, La4/k;->a(Ljava/lang/Class;)Le4/b;

    move-result-object p0

    :goto_0
    return-object p0
.end method
