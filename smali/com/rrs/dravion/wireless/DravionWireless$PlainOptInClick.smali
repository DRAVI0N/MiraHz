.class final Lcom/rrs/dravion/wireless/DravionWireless$PlainOptInClick;
.super Ljava/lang/Object;
.source "DravionWireless.java"
.implements Landroid/view/View$OnClickListener;

.field private final ctx:Landroid/content/Context;
.field private final status:Landroid/widget/TextView;
.field private final button:Landroid/widget/Button;

.method constructor <init>(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/Button;)V
    .registers 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/rrs/dravion/wireless/DravionWireless$PlainOptInClick;->ctx:Landroid/content/Context;
    iput-object p2, p0, Lcom/rrs/dravion/wireless/DravionWireless$PlainOptInClick;->status:Landroid/widget/TextView;
    iput-object p3, p0, Lcom/rrs/dravion/wireless/DravionWireless$PlainOptInClick;->button:Landroid/widget/Button;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4
    iget-object v0, p0, Lcom/rrs/dravion/wireless/DravionWireless$PlainOptInClick;->ctx:Landroid/content/Context;
    invoke-static {v0}, Lcom/rrs/dravion/wireless/DravionWireless;->togglePlainAdbOptIn(Landroid/content/Context;)Z
    move-result v0
    iget-object v1, p0, Lcom/rrs/dravion/wireless/DravionWireless$PlainOptInClick;->button:Landroid/widget/Button;
    iget-object v2, p0, Lcom/rrs/dravion/wireless/DravionWireless$PlainOptInClick;->status:Landroid/widget/TextView;
    if-eqz v0, :plain_now_off
    const-string v0, "Plain ADB 5555 without Wi-Fi: ON (tap to turn off)"
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const-string v0, "Plain ADB 5555 is ON by your choice. Warning: while Wi-Fi is on, other devices on the same local network could reach port 5555. Tap Test connection or Start without Wi-Fi to use it. Forget pairing tries to clear it."
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
    :plain_now_off
    const-string v0, "Allow plain ADB 5555 without Wi-Fi: OFF"
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const-string v0, "Plain ADB 5555 is OFF. MiraHz will not start it. If it was already open, Forget pairing tries to clear it (result in Diagnostics)."
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method
