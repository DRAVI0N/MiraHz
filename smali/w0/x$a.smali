.class public final Lw0/x$a;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lw0/x;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:Lw0/f;

.field public c:Z

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:Landroidx/lifecycle/c$c;

.field public i:Landroidx/lifecycle/c$c;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILw0/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lw0/x$a;->a:I

    iput-object p2, p0, Lw0/x$a;->b:Lw0/f;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lw0/x$a;->c:Z

    sget-object p1, Landroidx/lifecycle/c$c;->h:Landroidx/lifecycle/c$c;

    iput-object p1, p0, Lw0/x$a;->h:Landroidx/lifecycle/c$c;

    iput-object p1, p0, Lw0/x$a;->i:Landroidx/lifecycle/c$c;

    return-void
.end method

.method public constructor <init>(ILw0/f;Landroidx/lifecycle/c$c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lw0/x$a;->a:I

    iput-object p2, p0, Lw0/x$a;->b:Lw0/f;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lw0/x$a;->c:Z

    iget-object p1, p2, Lw0/f;->Q:Landroidx/lifecycle/c$c;

    iput-object p1, p0, Lw0/x$a;->h:Landroidx/lifecycle/c$c;

    iput-object p3, p0, Lw0/x$a;->i:Landroidx/lifecycle/c$c;

    return-void
.end method

.method public constructor <init>(ILw0/f;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lw0/x$a;->a:I

    iput-object p2, p0, Lw0/x$a;->b:Lw0/f;

    iput-boolean p3, p0, Lw0/x$a;->c:Z

    sget-object p1, Landroidx/lifecycle/c$c;->h:Landroidx/lifecycle/c$c;

    iput-object p1, p0, Lw0/x$a;->h:Landroidx/lifecycle/c$c;

    iput-object p1, p0, Lw0/x$a;->i:Landroidx/lifecycle/c$c;

    return-void
.end method
