.class Lcom/rrs/dravion/ui/DravionMainUi$10;
.super Ljava/lang/Object;
.source "DravionMainUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionMainUi;->bind()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rrs/dravion/ui/DravionMainUi;


# direct methods
.method constructor <init>(Lcom/rrs/dravion/ui/DravionMainUi;)V
    .registers 2

    .line 253
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$10;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 256
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionMainUi$10;->this$0:Lcom/rrs/dravion/ui/DravionMainUi;

    # getter for: Lcom/rrs/dravion/ui/DravionMainUi;->activity:Landroid/app/Activity;
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionMainUi;->access$200(Lcom/rrs/dravion/ui/DravionMainUi;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->show(Landroid/app/Activity;)V

    .line 257
    return-void
.end method
