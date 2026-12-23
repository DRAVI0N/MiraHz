.class public Ld0/e$c$b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ld0/e$c;->a(ILandroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ld0/e$c;


# direct methods
.method public constructor <init>(Ld0/e$c;I)V
    .locals 0

    iput-object p1, p0, Ld0/e$c$b;->e:Ld0/e$c;

    iput p2, p0, Ld0/e$c$b;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Ld0/e$c$b;->e:Ld0/e$c;

    iget p0, p0, Ld0/e$c$b;->d:I

    invoke-virtual {v0, p0}, Ld0/e$c;->d(I)V

    return-void
.end method
