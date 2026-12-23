.class public Ld0/e$c$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ld0/e$c;->b(Landroid/graphics/Typeface;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Landroid/graphics/Typeface;

.field public final synthetic e:Ld0/e$c;


# direct methods
.method public constructor <init>(Ld0/e$c;Landroid/graphics/Typeface;)V
    .locals 0

    iput-object p1, p0, Ld0/e$c$a;->e:Ld0/e$c;

    iput-object p2, p0, Ld0/e$c$a;->d:Landroid/graphics/Typeface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Ld0/e$c$a;->e:Ld0/e$c;

    iget-object p0, p0, Ld0/e$c$a;->d:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Ld0/e$c;->e(Landroid/graphics/Typeface;)V

    return-void
.end method
