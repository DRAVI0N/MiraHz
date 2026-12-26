.class public final Lcom/rrs/dravion/views/CategoryDetailActivity;
.super Lh/e;
.source ""


# static fields
.field public static final synthetic w:I


# instance fields
.field public r:Lc3/a;

.field public s:Ld3/b;

.field public t:Lb3/a;

.field public u:Li3/a;

.field public v:Li3/c;
.field public static host209:Landroid/app/Activity;
.field public static instance209:Lcom/rrs/dravion/views/CategoryDetailActivity;
.field public content209:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh/e;-><init>()V

    return-void
.end method



.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1
    invoke-static {p1}, Lcom/rrs/dravion/ui/DravionUi;->wrapContext(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p1
    invoke-super {p0, p1}, Lh/e;->attachBaseContext(Landroid/content/Context;)V
    return-void
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 1
    sget-object v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->host209:Landroid/app/Activity;
    if-eqz v0, :sa209_super
    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
    :sa209_super
    invoke-super {p0, p1}, Lh/e;->startActivity(Landroid/content/Intent;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyForwardTransition(Landroid/app/Activity;)V
    return-void
.end method

.method public finish()V
    .locals 1
    sget-object v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->host209:Landroid/app/Activity;
    if-eqz v0, :cat_finish_normal
    invoke-static {v0}, Lcom/rrs/dravion/ui/DravionSmooth;->closeInAppPage(Landroid/app/Activity;)Z
    return-void
    :cat_finish_normal
    invoke-super {p0}, Lh/e;->finish()V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBackTransition(Landroid/app/Activity;)V
    return-void
.end method

# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 14

    # Fix170: same floating rounded header card + shared
    # collapse code as the App List (DravionCategoryUi /
    # DravionHeaderCollapse), replacing the flat
    # AppBar/CollapsingToolbar. Title + category icon stay
    # when collapsed, subtitle hides. FAB, adapter, item
    # click, ViewModels and rate logic are unchanged.
    sget-object v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->host209:Landroid/app/Activity;
    if-nez v0, :cat_inapp_create
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyBeforeCreate(Landroid/app/Activity;)V
    invoke-super {p0, p1}, Lw0/i;->onCreate(Landroid/os/Bundle;)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->applyAfterCreate(Landroid/app/Activity;)V
    :cat_inapp_create
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "category"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type com.rrs.dravion.models.Category"
    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    check-cast v0, Ld3/b;
    iput-object v0, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;
    const v1, 0x7f0c001c
    sget-object v2, Lcom/rrs/dravion/views/CategoryDetailActivity;->host209:Landroid/app/Activity;
    if-eqz v2, :cat_set_content
    invoke-virtual {v2}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v2
    const/4 v3, 0x0
    invoke-virtual {v2, v1, v3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v2
    iput-object v2, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->content209:Landroid/view/View;
    goto :cat_content_done
    :cat_set_content
    invoke-virtual {p0, v1}, Landroid/app/Activity;->setContentView(I)V
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->onContent(Landroid/app/Activity;)V
    :cat_content_done
    # Fix171: transparent status bar comes from onContent
    # (page bg behind it, soft top fade). The Fix170 manual
    # LAYOUT_FULLSCREEN flags drew the header card
    # under the status bar; removed, and DravionInsets no
    # longer skips this activity, so the card sits below the
    # status bar exactly like the App List header.
    # title + category icon in the floating card
    const-string v1, "dr_cat_title"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    iget-object v2, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;
    iget v2, v2, Ld3/b;->d:I
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v2
    if-eqz v1, :title_done
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :title_done
    const-string v1, "dr_cat_icon"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
    if-eqz v1, :icon_done
    iget-object v2, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;
    iget v2, v2, Ld3/b;->f:I
    # Fix171: category artwork f is the 600x300 *_big banner
    # (glyph on the right); in the 24dp header circle it shrank
    # to a pale strip -- blank-looking circle on Others/Social.
    # Use the *_card crop, same mapping as the Categories grid
    # (b3/b). Gallery/News JPGs keep their original drawable.
    sparse-switch v2, :pswitch_data_card171
    goto :card_icon_done171
    :pswitch_games171
    const v2, 0x7f0800b5
    goto :card_icon_done171
    :pswitch_audio171
    const v2, 0x7f0800b6
    goto :card_icon_done171
    :pswitch_maps171
    const v2, 0x7f0800b7
    goto :card_icon_done171
    :pswitch_productivity171
    const v2, 0x7f0800b8
    goto :card_icon_done171
    :pswitch_social171
    const v2, 0x7f0800b9
    goto :card_icon_done171
    :pswitch_video171
    const v2, 0x7f0800ba
    goto :card_icon_done171
    :pswitch_others171
    const v2, 0x7f0800bb
    :card_icon_done171
    invoke-static {p0, v2}, Lc0/a$b;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    # Fix172 blank-circle root: circle background is solid
    # colorPrimary and tintCategoryIcon tinted the glyph the
    # same primary (SRC_IN) -- icon invisible on its circle.
    # Tint with colorOnPrimary so the real icon shows.
    const-string v2, "colorOnPrimary"
    const/4 v3, 0x0
    const v4, -0x1
    invoke-static {p0, v2, v3, v4}, Lcom/rrs/dravion/ui/DravionUi;->colorAttr(Landroid/content/Context;Ljava/lang/String;II)I
    move-result v2
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageTintMode(Landroid/graphics/PorterDuff$Mode;)V
    :icon_done
    # ViewModels (unchanged)
    # Fix210: getApplication is final in Activity; in-app instance
    # is unattached, so read Application from host when hosted.
    sget-object v3, Lcom/rrs/dravion/views/CategoryDetailActivity;->host209:Landroid/app/Activity;
    if-eqz v3, :app210_self
    invoke-virtual {v3}, Landroid/app/Activity;->getApplication()Landroid/app/Application;
    move-result-object v3
    goto :app210_done
    :app210_self
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;
    move-result-object v3
    :app210_done
    iget-object v4, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;
    new-instance v5, Li3/c;
    invoke-direct {v5, v3, v4}, Li3/c;-><init>(Landroid/app/Application;Ld3/b;)V
    iput-object v5, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->v:Li3/c;
    iget v4, v4, Ld3/b;->e:I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    new-instance v5, Li3/a;
    invoke-direct {v5, v3, v4}, Li3/a;-><init>(Landroid/app/Application;Ljava/lang/Integer;)V
    iput-object v5, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;
    # round FAB + its current function (unchanged)
    const-string v1, "fab"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageButton;
    if-eqz v1, :fab_done
    new-instance v2, Lb3/d;
    invoke-direct {v2, p0}, Lb3/d;-><init>(Lcom/rrs/dravion/views/CategoryDetailActivity;)V
    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :fab_done
    # observe apps (unchanged)
    iget-object v5, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;
    iget-object v5, v5, Li3/a;->g:Lz0/k;
    new-instance v2, Lk3/d;
    invoke-direct {v2, p0}, Lk3/d;-><init>(Lcom/rrs/dravion/views/CategoryDetailActivity;)V
    sget-object v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->host209:Landroid/app/Activity;
    if-eqz v0, :cat_observe_self
    invoke-virtual {v5, v0, v2}, Landroidx/lifecycle/LiveData;->e(Lz0/h;Lz0/l;)V
    goto :cat_observe_done
    :cat_observe_self
    invoke-virtual {v5, p0, v2}, Landroidx/lifecycle/LiveData;->e(Lz0/h;Lz0/l;)V
    :cat_observe_done
    # adapter + item click (unchanged)
    new-instance v5, Lb3/a;
    const/4 v2, 0x0
    const/4 v6, 0x2
    invoke-direct {v5, p0, v2, v6}, Lb3/a;-><init>(Landroid/app/Activity;ZI)V
    iput-object v5, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->t:Lb3/a;
    const-string v1, "applicationsList"
    invoke-static {p0, v1}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ListView;
    if-eqz v1, :list_done
    invoke-virtual {v1, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    new-instance v2, Lk3/a;
    invoke-direct {v2, p0}, Lk3/a;-><init>(Lcom/rrs/dravion/views/CategoryDetailActivity;)V
    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    :list_done
    # Fix170: shared collapsing header + pull-to-refresh
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionCategoryUi;->install(Landroid/app/Activity;)V
    return-void
    :pswitch_data_card171
    .sparse-switch
        0x7f080066 -> :pswitch_audio171
        0x7f08006f -> :pswitch_games171
        0x7f080072 -> :pswitch_maps171
        0x7f080079 -> :pswitch_others171
        0x7f08007a -> :pswitch_productivity171
        0x7f08008a -> :pswitch_social171
        0x7f08008c -> :pswitch_video171
    .end sparse-switch
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 1
    iget-object p0, p0, Landroidx/activity/ComponentActivity;->j:Landroidx/activity/OnBackPressedDispatcher;

    invoke-virtual {p0}, Landroidx/activity/OnBackPressedDispatcher;->a()V

    const/4 p0, 0x1

    goto :goto_0

    .line 2
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public onPause()V
    .locals 0
    # Fix172: leaving the page resets pull offset/position
    invoke-static {}, Lcom/rrs/dravion/ui/DravionPullRefresh;->resetCatPull()V
    invoke-super {p0}, Lw0/i;->onPause()V
    return-void
.end method

.method public onResume()V
    .locals 1

    # Dravion: recreate when a visual preference changed while paused.
    invoke-static {p0}, Lcom/rrs/dravion/ui/DravionUi;->ensureFresh(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :dr_cat_fresh
    return-void
    :dr_cat_fresh

    iget-object v0, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Li3/a;->d()V

    invoke-super {p0}, Lw0/i;->onResume()V

    return-void

    :cond_0
    const-string p0, "applicationsViewModel"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static buildInApp209(Landroid/app/Activity;Ljava/lang/Object;)Landroid/view/View;
    .locals 5
    new-instance v0, Lcom/rrs/dravion/views/CategoryDetailActivity;
    invoke-direct {v0}, Lcom/rrs/dravion/views/CategoryDetailActivity;-><init>()V
    sput-object p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->host209:Landroid/app/Activity;
    sput-object v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->instance209:Lcom/rrs/dravion/views/CategoryDetailActivity;
    invoke-virtual {v0, p0}, Lcom/rrs/dravion/views/CategoryDetailActivity;->attachBaseContext(Landroid/content/Context;)V
    new-instance v1, Landroid/content/Intent;
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V
    const-string v2, "category"
    check-cast p1, Ljava/io/Serializable;
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;
    invoke-virtual {v0, v1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Lcom/rrs/dravion/views/CategoryDetailActivity;->onCreate(Landroid/os/Bundle;)V
    iget-object v2, v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->content209:Landroid/view/View;
    if-eqz v2, :cat_build_done
    const-string v3, "dr_cat_header"
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cat_build_list
    const/16 v4, 0x8
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V
    :cat_build_list
    const-string v3, "applicationsList"
    invoke-static {p0, v3}, Lcom/rrs/dravion/ui/DravionUi;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cat_build_done
    const/16 v4, 0x10
    invoke-static {p0, v4}, Lcom/rrs/dravion/ui/DravionUi;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V
    :cat_build_done
    return-object v2
.end method

.method public findViewById(I)Landroid/view/View;
    .locals 2
    iget-object v0, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->content209:Landroid/view/View;
    if-eqz v0, :cat_find_super
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :cat_find_super
    return-object v1
    :cat_find_super
    invoke-super {p0, p1}, Lh/e;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method


.method public o()Lw0/q;
    .locals 1
    sget-object v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->host209:Landroid/app/Activity;
    if-eqz v0, :cat_fm_super
    check-cast v0, Lw0/i;
    invoke-virtual {v0}, Lw0/i;->o()Lw0/q;
    move-result-object v0
    return-object v0
    :cat_fm_super
    invoke-super {p0}, Lw0/i;->o()Lw0/q;
    move-result-object v0
    return-object v0
.end method

