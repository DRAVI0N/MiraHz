.class public Lw/e$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lw/e;->onAttachedToWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lw/e;


# direct methods
.method public constructor <init>(Lw/e;)V
    .locals 0

    iput-object p1, p0, Lw/e$a;->d:Lw/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    iget-object p0, p0, Lw/e$a;->d:Lw/e;

    .line 1
    iget-object p0, p0, Lw/e;->N:Lw/e$b;

    .line 2
    invoke-virtual {p0}, Lw/e$b;->a()V

    return-void
.end method
