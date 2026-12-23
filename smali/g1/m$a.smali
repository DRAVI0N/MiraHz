.class public Lg1/m$a;
.super Lg1/k;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lg1/m;->y()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lg1/h;


# direct methods
.method public constructor <init>(Lg1/m;Lg1/h;)V
    .locals 0

    iput-object p2, p0, Lg1/m$a;->a:Lg1/h;

    invoke-direct {p0}, Lg1/k;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Lg1/h;)V
    .locals 1

    iget-object v0, p0, Lg1/m$a;->a:Lg1/h;

    invoke-virtual {v0}, Lg1/h;->y()V

    invoke-virtual {p1, p0}, Lg1/h;->v(Lg1/h$d;)Lg1/h;

    return-void
.end method
