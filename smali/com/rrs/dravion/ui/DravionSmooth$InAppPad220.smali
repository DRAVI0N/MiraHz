.class public final Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;
.super Ljava/lang/Object;
.source "DravionSmooth.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final content:Landroid/view/View;

.field private final header:Landroid/view/View;

.field private final origTop:I

.field private final origBottom:I

.field private final dockZone:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;III)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->content:Landroid/view/View;

    iput-object p3, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->header:Landroid/view/View;

    iput p4, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->origTop:I

    iput p5, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->origBottom:I

    iput p6, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->dockZone:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->content:Landroid/view/View;

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->header:Landroid/view/View;

    iget v3, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->origTop:I

    iget v4, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->origBottom:I

    iget v5, p0, Lcom/rrs/dravion/ui/DravionSmooth$InAppPad220;->dockZone:I

    invoke-static/range {v0 .. v5}, Lcom/rrs/dravion/ui/DravionSmooth;->pad220(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;III)V

    return-void
.end method
