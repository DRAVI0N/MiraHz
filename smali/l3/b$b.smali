.class public final Ll3/b$b;
.super La4/i;
.source ""

# interfaces
.implements Lz3/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ll3/b;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/a<",
        "Lz0/q$b;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic e:Ll3/b;


# direct methods
.method public constructor <init>(Ll3/b;)V
    .locals 0

    iput-object p1, p0, Ll3/b$b;->e:Ll3/b;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 3

    .line 1
    new-instance v0, Lj3/a;

    iget-object p0, p0, Ll3/b$b;->e:Ll3/b;

    invoke-virtual {p0}, Lw0/f;->g()Lw0/i;

    move-result-object p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    move-object p0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Lx/d;->b(Ljava/lang/Object;)V

    const/4 v2, 0x2

    invoke-direct {v0, p0, v1, v2}, Lj3/a;-><init>(Landroid/app/Application;Ljava/lang/Integer;I)V

    return-object v0
.end method
