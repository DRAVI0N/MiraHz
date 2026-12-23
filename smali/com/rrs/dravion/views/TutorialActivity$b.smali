.class public final Lcom/rrs/dravion/views/TutorialActivity$b;
.super La4/i;
.source ""

# interfaces
.implements Lz3/a;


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
        "Lz3/a<",
        "Lq3/e;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic e:Lcom/rrs/dravion/views/TutorialActivity;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/views/TutorialActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/rrs/dravion/views/TutorialActivity$b;->e:Lcom/rrs/dravion/views/TutorialActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/rrs/dravion/views/TutorialActivity$b;->e:Lcom/rrs/dravion/views/TutorialActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V

    .line 2
    sget-object p0, Lq3/e;->a:Lq3/e;

    return-object p0
.end method
