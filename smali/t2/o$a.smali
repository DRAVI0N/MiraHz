.class public Lt2/o$a;
.super Lr2/x;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lt2/o;->a(Lr2/h;Ly2/a;)Lr2/x;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr2/x<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public a:Lr2/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/x<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final synthetic b:Z

.field public final synthetic c:Z

.field public final synthetic d:Lr2/h;

.field public final synthetic e:Ly2/a;

.field public final synthetic f:Lt2/o;


# direct methods
.method public constructor <init>(Lt2/o;ZZLr2/h;Ly2/a;)V
    .locals 0

    iput-object p1, p0, Lt2/o$a;->f:Lt2/o;

    iput-boolean p2, p0, Lt2/o$a;->b:Z

    iput-boolean p3, p0, Lt2/o$a;->c:Z

    iput-object p4, p0, Lt2/o$a;->d:Lr2/h;

    iput-object p5, p0, Lt2/o$a;->e:Ly2/a;

    invoke-direct {p0}, Lr2/x;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lz2/a;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz2/a;",
            ")TT;"
        }
    .end annotation

    iget-boolean v0, p0, Lt2/o$a;->b:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lz2/a;->A()V

    const/4 p0, 0x0

    return-object p0

    .line 1
    :cond_0
    iget-object v0, p0, Lt2/o$a;->a:Lr2/x;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lt2/o$a;->d:Lr2/h;

    iget-object v1, p0, Lt2/o$a;->f:Lt2/o;

    iget-object v2, p0, Lt2/o$a;->e:Ly2/a;

    invoke-virtual {v0, v1, v2}, Lr2/h;->c(Lr2/y;Ly2/a;)Lr2/x;

    move-result-object v0

    iput-object v0, p0, Lt2/o$a;->a:Lr2/x;

    .line 2
    :goto_0
    invoke-virtual {v0, p1}, Lr2/x;->a(Lz2/a;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public b(Lz2/c;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lz2/c;",
            "TT;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lt2/o$a;->c:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lz2/c;->i()Lz2/c;

    return-void

    .line 1
    :cond_0
    iget-object v0, p0, Lt2/o$a;->a:Lr2/x;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lt2/o$a;->d:Lr2/h;

    iget-object v1, p0, Lt2/o$a;->f:Lt2/o;

    iget-object v2, p0, Lt2/o$a;->e:Ly2/a;

    invoke-virtual {v0, v1, v2}, Lr2/h;->c(Lr2/y;Ly2/a;)Lr2/x;

    move-result-object v0

    iput-object v0, p0, Lt2/o$a;->a:Lr2/x;

    .line 2
    :goto_0
    invoke-virtual {v0, p1, p2}, Lr2/x;->b(Lz2/c;Ljava/lang/Object;)V

    return-void
.end method
