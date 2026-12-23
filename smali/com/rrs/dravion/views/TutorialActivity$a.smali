.class public final Lcom/rrs/dravion/views/TutorialActivity$a;
.super La4/i;
.source ""

# interfaces
.implements Lz3/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/views/TutorialActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "La4/i;",
        "Lz3/l<",
        "Ljava/lang/Boolean;",
        "Lq3/e;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic e:Lcom/rrs/dravion/views/TutorialActivity;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/views/TutorialActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/rrs/dravion/views/TutorialActivity$a;->e:Lcom/rrs/dravion/views/TutorialActivity;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 1
    iget-object v0, p0, Lcom/rrs/dravion/views/TutorialActivity$a;->e:Lcom/rrs/dravion/views/TutorialActivity;

    invoke-static {v0, p1}, Lcom/rrs/dravion/views/TutorialActivity;->v(Lcom/rrs/dravion/views/TutorialActivity;Z)V

    iget-object p0, p0, Lcom/rrs/dravion/views/TutorialActivity$a;->e:Lcom/rrs/dravion/views/TutorialActivity;

    .line 2
    iput-boolean p1, p0, Lcom/rrs/dravion/views/TutorialActivity;->s:Z

    .line 3
    sget-object p0, Lq3/e;->a:Lq3/e;

    return-object p0
.end method
