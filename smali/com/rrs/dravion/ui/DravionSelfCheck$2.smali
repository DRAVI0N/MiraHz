.class Lcom/rrs/dravion/ui/DravionSelfCheck$2;
.super Ljava/lang/Object;
.source "DravionSelfCheck.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionSelfCheck;->showPopup(Landroid/app/Activity;Landroid/content/Context;Z)V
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

    .line 245
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 247
    iget-object p1, p0, Lcom/rrs/dravion/ui/DravionSelfCheck$2;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionEngine;->openAccessibilitySettings(Landroid/app/Activity;)V

    .line 248
    return-void
.end method
