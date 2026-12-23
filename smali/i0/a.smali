.class public Li0/a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic d:Li0/m;

.field public final synthetic e:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Li0/c;Li0/m;Landroid/graphics/Typeface;)V
    .locals 0

    iput-object p2, p0, Li0/a;->d:Li0/m;

    iput-object p3, p0, Li0/a;->e:Landroid/graphics/Typeface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Li0/a;->d:Li0/m;

    iget-object p0, p0, Li0/a;->e:Landroid/graphics/Typeface;

    check-cast v0, Le0/d$a;

    .line 1
    iget-object v0, v0, Le0/d$a;->a:Ld0/e$c;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Ld0/e$c;->e(Landroid/graphics/Typeface;)V

    :cond_0
    return-void
.end method
