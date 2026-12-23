.class public final Lcom/rrs/dravion/shizuku/ShizukuPermissionUi;
.super Ljava/lang/Object;
.source "ShizukuPermissionUi.java"

.field private static listener:Lcom/rrs/dravion/shizuku/ShizukuStatusListener;
.field private static handler:Landroid/os/Handler;

.method private static registerListeners(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 4
    sget-object v0, Lcom/rrs/dravion/shizuku/ShizukuPermissionUi;->listener:Lcom/rrs/dravion/shizuku/ShizukuStatusListener;
    if-eqz v0, :create
    invoke-static {v0}, Lrikka/shizuku/Shizuku;->removeBinderReceivedListener(Lrikka/shizuku/Shizuku$OnBinderReceivedListener;)Z
    invoke-static {v0}, Lrikka/shizuku/Shizuku;->removeBinderDeadListener(Lrikka/shizuku/Shizuku$OnBinderDeadListener;)Z
    invoke-static {v0}, Lrikka/shizuku/Shizuku;->removeRequestPermissionResultListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)Z
  :create
    new-instance v0, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;
    invoke-direct {v0, p0, p1}, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    sput-object v0, Lcom/rrs/dravion/shizuku/ShizukuPermissionUi;->listener:Lcom/rrs/dravion/shizuku/ShizukuStatusListener;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    new-instance v2, Landroid/os/Handler;
    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v2, Lcom/rrs/dravion/shizuku/ShizukuPermissionUi;->handler:Landroid/os/Handler;
    invoke-static {v0, v2}, Lrikka/shizuku/Shizuku;->addBinderReceivedListenerSticky(Lrikka/shizuku/Shizuku$OnBinderReceivedListener;Landroid/os/Handler;)V
    invoke-static {v0, v2}, Lrikka/shizuku/Shizuku;->addBinderDeadListener(Lrikka/shizuku/Shizuku$OnBinderDeadListener;Landroid/os/Handler;)V
    invoke-static {v0, v2}, Lrikka/shizuku/Shizuku;->addRequestPermissionResultListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;Landroid/os/Handler;)V
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z
    move-result v1
    if-eqz v1, :waiting
    invoke-virtual {v0}, Lcom/rrs/dravion/shizuku/ShizukuStatusListener;->onBinderReceived()V
    goto :done
  :waiting
    # p0 is Activity; p1 is the status TextView.
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I
    move-result v1
    if-nez v1, :done
    const-string v1, "dr_shizuku_waiting"
    const-string v2, "Waiting for Shizuku Binder. Start Shizuku, then return to this screen."
    invoke-static {p0, v1, v2}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :done
    return-void
.end method

.method public static uninstall()V
    .locals 1

    # Remove Shizuku listeners and drop the old Activity/TextView references.
    sget-object v0, Lcom/rrs/dravion/shizuku/ShizukuPermissionUi;->listener:Lcom/rrs/dravion/shizuku/ShizukuStatusListener;
    if-eqz v0, :clear
    invoke-static {v0}, Lrikka/shizuku/Shizuku;->removeBinderReceivedListener(Lrikka/shizuku/Shizuku$OnBinderReceivedListener;)Z
    invoke-static {v0}, Lrikka/shizuku/Shizuku;->removeBinderDeadListener(Lrikka/shizuku/Shizuku$OnBinderDeadListener;)Z
    invoke-static {v0}, Lrikka/shizuku/Shizuku;->removeRequestPermissionResultListener(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)Z
  :clear
    const/4 v0, 0x0
    sput-object v0, Lcom/rrs/dravion/shizuku/ShizukuPermissionUi;->listener:Lcom/rrs/dravion/shizuku/ShizukuStatusListener;
    sput-object v0, Lcom/rrs/dravion/shizuku/ShizukuPermissionUi;->handler:Landroid/os/Handler;
    return-void
.end method

.method public static install(Landroid/app/Activity;)V
    .locals 12

    # Add the Shizuku status, check and back controls to the permissions screen.

    const-string v0, "innerContainer"
    const-string v1, "id"
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v3, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :done
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/widget/LinearLayout;
    if-eqz v1, :done
    check-cast v0, Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x14
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v3, v3, Landroid/util/DisplayMetrics;->density:F
    int-to-float v2, v2
    mul-float v2, v2, v3
    float-to-int v2, v2
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/widget/TextView;
    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v4, "dr_shizuku_title"
    const-string v5, "Shizuku access"
    invoke-static {p0, v4, v5}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41900000    # 18.0f
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;
    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v5, "dr_shizuku_desc"
    const-string v6, "Check whether Shizuku is running and Dravion is authorized. Start Shizuku first if it is not running."
    invoke-static {p0, v5, v6}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v5, 0x41700000    # 15.0f
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V
    const/16 v5, 0x8
    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v4}, Lcom/rrs/dravion/shizuku/ShizukuPermissionUi;->registerListeners(Landroid/app/Activity;Landroid/widget/TextView;)V

    # Ask the provider for an already-available Binder after listeners are registered.
    invoke-static {p0}, Lrikka/shizuku/ShizukuProvider;->requestBinderForNonProviderProcess(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/Button;
    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v6, "dr_check_shizuku"
    const-string v7, "Check Shizuku"
    invoke-static {p0, v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    new-instance v6, Lcom/rrs/dravion/shizuku/ShizukuCheckClick;
    invoke-direct {v6, v4}, Lcom/rrs/dravion/shizuku/ShizukuCheckClick;-><init>(Landroid/widget/TextView;)V
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/Button;
    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v6, "dr_continue"
    const-string v7, "Continue"
    invoke-static {p0, v6, v7}, Lcom/rrs/dravion/ui/DravionUi;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    new-instance v6, Lcom/rrs/dravion/shizuku/BackToMainClick;
    invoke-direct {v6, p0}, Lcom/rrs/dravion/shizuku/BackToMainClick;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -0x1
    const/4 v7, -0x2
    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v6, 0x10
    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    # Dravion: style the Shizuku block as a rounded card with pill buttons.
    invoke-static {p0, v0}, Lcom/rrs/dravion/ui/DravionPermissionsUi;->styleShizukuBlock(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
  :done
    return-void
.end method
