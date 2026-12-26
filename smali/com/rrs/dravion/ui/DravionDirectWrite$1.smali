.class Lcom/rrs/dravion/ui/DravionDirectWrite$1;
.super Ljava/lang/Object;
.source "DravionDirectWrite.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionDirectWrite;->bindSettings(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionDirectWrite$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 96
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionDirectWrite$1;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionDirectWrite;->openSettings(Landroid/content/Context;)V

    .line 97
    return-void
.end method
