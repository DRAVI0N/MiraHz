.class Lcom/rrs/dravion/ui/DravionDiagLog$2;
.super Ljava/lang/Object;
.source "DravionDiagLog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionDiagLog;->buildCard(Landroid/app/Activity;)Landroid/widget/LinearLayout;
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

    .line 240
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionDiagLog$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 242
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionDiagLog$2;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/rrs/dravion/ui/DravionDiagLog;->showFilterSheet(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionDiagLog;->access$300(Landroid/app/Activity;)V

    .line 243
    return-void
.end method
