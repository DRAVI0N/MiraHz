.class public final Ll3/c$b;
.super La4/i;
.source ""

# interfaces
.implements Lz3/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ll3/c;-><init>()V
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
.field public final synthetic e:Lw0/f;


# direct methods
.method public constructor <init>(Lw0/f;)V
    .locals 0

    iput-object p1, p0, Ll3/c$b;->e:Lw0/f;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, La4/i;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object p0, p0, Ll3/c$b;->e:Lw0/f;

    invoke-virtual {p0}, Lw0/f;->T()Lw0/i;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->m()Lz0/q$b;

    move-result-object p0

    const-string v0, "requireActivity().defaultViewModelProviderFactory"

    invoke-static {p0, v0}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
