.class Lcom/rrs/dravion/ui/DravionSettingsUi$8;
.super Ljava/lang/Object;
.source "DravionSettingsUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/ui/DravionSettingsUi;->bind(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 167
    iput-object p1, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$8;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .line 170
    iget-object v0, p0, Lcom/rrs/dravion/ui/DravionSettingsUi$8;->val$a:Landroid/app/Activity;

    const-string p1, "dr_refresh_method"

    const-string v1, "Refresh method"

    invoke-static {v0, p1, v1}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "override_entries"

    const-string v3, "override_values"

    const-string v4, "overrideRefreshMode"

    const-string v5, "AUTO"

    # invokes: Lcom/rrs/dravion/ui/DravionSettingsUi;->chooseList(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static/range {v0 .. v5}, Lcom/rrs/dravion/ui/DravionSettingsUi;->access$400(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    return-void
.end method
