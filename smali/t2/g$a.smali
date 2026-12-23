.class public Lt2/g$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lt2/s;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lt2/g;->a(Ly2/a;)Lt2/s;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lt2/s<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lr2/i;

.field public final synthetic b:Ljava/lang/reflect/Type;


# direct methods
.method public constructor <init>(Lt2/g;Lr2/i;Ljava/lang/reflect/Type;)V
    .locals 0

    iput-object p2, p0, Lt2/g$a;->a:Lr2/i;

    iput-object p3, p0, Lt2/g$a;->b:Ljava/lang/reflect/Type;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lt2/g$a;->a:Lr2/i;

    iget-object p0, p0, Lt2/g$a;->b:Ljava/lang/reflect/Type;

    invoke-interface {v0, p0}, Lr2/i;->a(Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
