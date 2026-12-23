.class public final Lcom/rrs/dravion/views/TabActivity$a;
.super La4/i;
.source ""

# interfaces
.implements Lz3/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/views/TabActivity;-><init>()V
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
.field public final synthetic e:Lcom/rrs/dravion/views/TabActivity;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/views/TabActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/rrs/dravion/views/TabActivity$a;->e:Lcom/rrs/dravion/views/TabActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 3

    .line 1
    new-instance v0, Lj3/a;

    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity$a;->e:Lcom/rrs/dravion/views/TabActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p0

    const-string v1, "application"

    invoke-static {p0, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, p0, v1, v2}, Lj3/a;-><init>(Landroid/app/Application;Ljava/lang/Integer;I)V

    return-object v0
.end method
