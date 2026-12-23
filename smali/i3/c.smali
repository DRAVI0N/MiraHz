.class public final Li3/c;
.super Lz0/a;
.source ""


# instance fields
.field public d:Landroid/content/SharedPreferences;

.field public e:Lz0/k;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lz0/k<",
            "Ld3/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Application;Ld3/b;)V
    .locals 2

    const-string v0, "application"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "category"

    invoke-static {p2, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lz0/a;-><init>(Landroid/app/Application;)V

    .line 1
    iget-object p1, p0, Lz0/a;->c:Landroid/app/Application;

    const-string v0, "getApplication<Application>()"

    .line 2
    invoke-static {p1, v0}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f10003f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "context.getSharedPrefere\u2026ty.MODE_PRIVATE\n        )"

    invoke-static {p1, v0}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Li3/c;->d:Landroid/content/SharedPreferences;

    new-instance p1, Lz0/k;

    invoke-direct {p1, p2}, Lz0/k;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Li3/c;->e:Lz0/k;

    return-void
.end method
