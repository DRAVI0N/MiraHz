.class public Lg1/d$c;
.super Lg1/k;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lg1/d;->m(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/util/ArrayList;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/util/ArrayList;

.field public final synthetic g:Lg1/d;


# direct methods
.method public constructor <init>(Lg1/d;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Lg1/d$c;->g:Lg1/d;

    iput-object p2, p0, Lg1/d$c;->a:Ljava/lang/Object;

    iput-object p3, p0, Lg1/d$c;->b:Ljava/util/ArrayList;

    iput-object p4, p0, Lg1/d$c;->c:Ljava/lang/Object;

    iput-object p5, p0, Lg1/d$c;->d:Ljava/util/ArrayList;

    iput-object p6, p0, Lg1/d$c;->e:Ljava/lang/Object;

    iput-object p7, p0, Lg1/d$c;->f:Ljava/util/ArrayList;

    invoke-direct {p0}, Lg1/k;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lg1/h;)V
    .locals 3

    iget-object p1, p0, Lg1/d$c;->a:Ljava/lang/Object;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object v1, p0, Lg1/d$c;->g:Lg1/d;

    iget-object v2, p0, Lg1/d$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, p1, v2, v0}, Lg1/d;->u(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_0
    iget-object p1, p0, Lg1/d$c;->c:Ljava/lang/Object;

    if-eqz p1, :cond_1

    iget-object v1, p0, Lg1/d$c;->g:Lg1/d;

    iget-object v2, p0, Lg1/d$c;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, p1, v2, v0}, Lg1/d;->u(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_1
    iget-object p1, p0, Lg1/d$c;->e:Ljava/lang/Object;

    if-eqz p1, :cond_2

    iget-object v1, p0, Lg1/d$c;->g:Lg1/d;

    iget-object p0, p0, Lg1/d$c;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, p1, p0, v0}, Lg1/d;->u(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_2
    return-void
.end method

.method public d(Lg1/h;)V
    .locals 0

    invoke-virtual {p1, p0}, Lg1/h;->v(Lg1/h$d;)Lg1/h;

    return-void
.end method
