.class public final Lcom/rrs/dravion/shizuku/BackToMainClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "BackToMainClick.java"

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/shizuku/BackToMainClick;->activity:Landroid/app/Activity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    iget-object v0, p0, Lcom/rrs/dravion/shizuku/BackToMainClick;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionUi;->continueToMain(Landroid/app/Activity;)V
    return-void
.end method
