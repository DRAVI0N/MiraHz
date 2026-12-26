.class Lcom/rrs/dravion/ui/DravionSelfCheck$3;
.super Ljava/lang/Object;
.source "DravionSelfCheck.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionSelfCheck;->noteDispatch(Landroid/content/Context;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$rate:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 271
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$3;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$3;->val$pkg:Ljava/lang/String;

    iput p3, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$3;->val$rate:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 273
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$3;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$3;->val$pkg:Ljava/lang/String;

    iget v2, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$3;->val$rate:I

    # invokes: Lcom/rrs/dravion/ui/DravionSelfCheck;->verifyDispatch(Landroid/content/Context;Ljava/lang/String;I)V
    invoke-static {v0, v1, v2}, Lcom/rrs/dravion/ui/DravionSelfCheck;->access$200(Landroid/content/Context;Ljava/lang/String;I)V

    .line 274
    return-void
.end method
