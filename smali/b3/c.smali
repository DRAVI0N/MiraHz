.class public final Lb3/c;
.super Lw0/v;
.source ""


# instance fields
.field public final g:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lw0/q;)V
    .locals 4

    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Lw0/v;-><init>(Lw0/q;I)V

    move-object v3, p1

    const/4 p2, 0x4

    new-array p2, p2, [Ljava/lang/String;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1000d9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "context.resources.getStr\u2026ng.tab_applications_text)"

    invoke-static {v1, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, p2, v2

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f1000da

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "context.resources.getStr\u2026ring.tab_categories_test)"

    invoke-static {p1, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object p1, p2, v0

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v1, "dr_permissions"
    const-string v2, "string"
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1, v1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :fallback_permissions_title

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object p1
    goto :permissions_title_ready

    :fallback_permissions_title
    const-string p1, "Permissions"

    :permissions_title_ready
    const/4 v0, 0x2
    aput-object p1, p2, v0

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    const-string v1, "dr_settings_title"
    const-string v2, "string"
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1, v1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :fallback_settings_title
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object p1
    goto :settings_title_ready

    :fallback_settings_title
    const-string p1, "Settings"

    :settings_title_ready
    const/4 v0, 0x3
    aput-object p1, p2, v0

    iput-object p2, p0, Lb3/c;->g:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public c()I
    .locals 0

    iget-object p0, p0, Lb3/c;->g:[Ljava/lang/String;

    array-length p0, p0

    return p0
.end method

.method public d(I)Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lb3/c;->g:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public e(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 6

    const/4 v0, 0x2
    if-lt p2, v0, :original_page

    :settings_page
    iget-object v0, p0, Lw0/v;->d:Lw0/x;
    if-eqz v0, :new_transaction
    goto :transaction_ready

    :new_transaction
    iget-object v0, p0, Lw0/v;->b:Lw0/q;
    new-instance v1, Lw0/a;
    invoke-direct {v1, v0}, Lw0/a;-><init>(Lw0/q;)V
    iput-object v1, p0, Lw0/v;->d:Lw0/x;

    :transaction_ready
    int-to-long v0, p2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I
    move-result v2
    invoke-static {v2, v0, v1}, Lw0/v;->k(IJ)Ljava/lang/String;
    move-result-object v2
    iget-object v3, p0, Lw0/v;->b:Lw0/q;
    invoke-virtual {v3, v2}, Lw0/q;->F(Ljava/lang/String;)Lw0/f;
    move-result-object v3
    if-eqz v3, :create_fragment
    iget-object v0, p0, Lw0/v;->d:Lw0/x;
    new-instance v1, Lw0/x$a;
    const/4 v4, 0x7
    invoke-direct {v1, v4, v3}, Lw0/x$a;-><init>(ILw0/f;)V
    invoke-virtual {v0, v1}, Lw0/x;->b(Lw0/x$a;)V
    goto :lifecycle

    :create_fragment
    new-instance v3, Lcom/rrs/dravion/ui/DravionSettingsFragment;
    invoke-direct {v3}, Lcom/rrs/dravion/ui/DravionSettingsFragment;-><init>()V
    iget-object v0, p0, Lw0/v;->d:Lw0/x;
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getId()I
    move-result v1
    const/4 v4, 0x1
    invoke-virtual {v0, v1, v3, v2, v4}, Lw0/x;->d(ILw0/f;Ljava/lang/String;I)V

    :lifecycle
    iget-object v0, p0, Lw0/v;->e:Lw0/f;
    if-ne v3, v0, :set_lifecycle
    goto :done

    :set_lifecycle
    const/4 v0, 0x0
    invoke-virtual {v3, v0}, Lw0/f;->Z(Z)V
    iget v1, p0, Lw0/v;->c:I
    const/4 v2, 0x1
    if-ne v1, v2, :set_menu
    iget-object v1, p0, Lw0/v;->d:Lw0/x;
    sget-object v2, Landroidx/lifecycle/c$c;->g:Landroidx/lifecycle/c$c;
    invoke-virtual {v1, v3, v2}, Lw0/x;->f(Lw0/f;Landroidx/lifecycle/c$c;)Lw0/x;
    goto :done

    :set_menu
    invoke-virtual {v3, v0}, Lw0/f;->c0(Z)V

    :done
    return-object v3

    :original_page
    invoke-super {p0, p1, p2}, Lw0/v;->e(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method
