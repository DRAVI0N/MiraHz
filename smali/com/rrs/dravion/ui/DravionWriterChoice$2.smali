.class Lcom/rrs/dravion/ui/DravionWriterChoice$2;
.super Ljava/lang/Object;
.source "DravionWriterChoice.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionWriterChoice;->showEngineSheet(Landroid/app/Activity;Landroid/widget/TextView;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$detection:Z

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$pill:Landroid/widget/TextView;

.field final synthetic val$which:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLandroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 370
    iput-boolean p1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$detection:Z

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$dialog:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$pill:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$which:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 372
    iget-boolean p1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$detection:Z

    if-eqz p1, :cond_10

    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$dialog:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$pill:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$which:Ljava/lang/String;

    # invokes: Lcom/rrs/dravion/ui/DravionWriterChoice;->selectDetection(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-static {p1, v0, v1, v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->access$100(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_1b

    .line 373
    :cond_10
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$dialog:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$pill:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$2;->val$which:Ljava/lang/String;

    # invokes: Lcom/rrs/dravion/ui/DravionWriterChoice;->select(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-static {p1, v0, v1, v2}, Lcom/rrs/dravion/ui/DravionWriterChoice;->access$200(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 374
    :goto_1b
    return-void
.end method
