.class public final Lcom/rrs/dravion/views/TabActivity$g;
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
        "Lz0/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic e:Landroidx/activity/ComponentActivity;


# direct methods
.method public constructor <init>(Landroidx/activity/ComponentActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/rrs/dravion/views/TabActivity$g;->e:Landroidx/activity/ComponentActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/rrs/dravion/views/TabActivity$g;->e:Landroidx/activity/ComponentActivity;

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->h()Lz0/r;

    move-result-object p0

    const-string v0, "viewModelStore"

    invoke-static {p0, v0}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
