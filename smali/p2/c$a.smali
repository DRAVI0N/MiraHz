.class public Lp2/c$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lp2/c;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Lp2/c;


# direct methods
.method public constructor <init>(Lp2/c;)V
    .locals 0

    iput-object p1, p0, Lp2/c$a;->d:Lp2/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    iget-object p0, p0, Lp2/c$a;->d:Lp2/c;

    invoke-virtual {p0}, Lp2/c;->s()V

    return-void
.end method
