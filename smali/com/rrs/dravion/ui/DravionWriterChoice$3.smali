.class Lcom/rrs/dravion/ui/DravionWriterChoice$3;
.super Ljava/lang/Object;
.source "DravionWriterChoice.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionWriterChoice;->permissionPopup(Landroid/app/Activity;Ljava/lang/String;)V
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

    .line 420
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 423
    :try_start_0
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionWriterChoice$3;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionPermissionsSheet;->show(Landroid/app/Activity;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 426
    goto :goto_e

    .line 424
    :catchall_6
    move-exception p1

    .line 425
    const-string p2, "DravionWriterChoice"

    const-string v0, "open permissions failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 427
    :goto_e
    return-void
.end method
