.class public Landroidx/activity/result/a$a;
.super Le/c;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/activity/result/a;->b(Ljava/lang/String;Lf/a;Le/b;)Le/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/c<",
        "TI;>;"
    }
.end annotation


# instance fields
.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Landroidx/activity/result/a;


# direct methods
.method public constructor <init>(Landroidx/activity/result/a;Ljava/lang/String;ILf/a;)V
    .locals 0

    iput-object p1, p0, Landroidx/activity/result/a$a;->c:Landroidx/activity/result/a;

    iput-object p2, p0, Landroidx/activity/result/a$a;->b:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Le/c;-><init>(I)V

    return-void
.end method


# virtual methods
.method public d()V
    .locals 1

    iget-object v0, p0, Landroidx/activity/result/a$a;->c:Landroidx/activity/result/a;

    iget-object p0, p0, Landroidx/activity/result/a$a;->b:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroidx/activity/result/a;->c(Ljava/lang/String;)V

    return-void
.end method
