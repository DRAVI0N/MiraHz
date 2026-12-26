.class Lcom/rrs/dravion/ui/DravionWriterChoice$1;
.super Ljava/lang/Object;
.source "DravionWriterChoice.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionWriterChoice;->bind(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$pill:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 232
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$1;->val$pill:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 233
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$1;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$1;->val$pill:Landroid/widget/TextView;

    # invokes: Lcom/rrs/dravion/ui/DravionWriterChoice;->showSheet(Landroid/app/Activity;Landroid/widget/TextView;)V
    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionWriterChoice;->access$000(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method
