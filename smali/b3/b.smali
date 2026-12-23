.class public final Lb3/b;
.super Landroid/widget/BaseAdapter;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lb3/b$a;
    }
.end annotation


# instance fields
.field public d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ld3/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    sget-object v0, Lr3/i;->d:Lr3/i;

    iput-object v0, p0, Lb3/b;->d:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    iget-object p0, p0, Lb3/b;->d:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lb3/b;->d:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ld3/b;

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9

    const-string v0, "parent"

    invoke-static {p3, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p2, :cond_0

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0c0022

    .line 1
    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    invoke-static {p2}, Lc3/d;->b(Landroid/view/View;)Lc3/d;

    move-result-object p2

    .line 2
    new-instance v1, Lb3/b$a;

    .line 3
    iget-object p2, p2, Lc3/d;->e:Ljava/lang/Object;

    check-cast p2, Landroidx/cardview/widget/CardView;

    const-string v2, "binding.root"

    .line 4
    invoke-static {p2, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, p2}, Lb3/b$a;-><init>(Landroid/view/View;)V

    .line 5
    iget-object p2, v1, Lb3/b$a;->a:Landroid/view/View;

    .line 6
    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    const-string v1, "null cannot be cast to non-null type com.rrs.dravion.adapters.GridCategoriesAdapter.CategoryItemViewHolder"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v1, p2

    check-cast v1, Lb3/b$a;

    :goto_0
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v2, "parent.context"

    invoke-static {p2, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    # Fix47: custom-accent rim retint per bind (no-op unless custom).
    iget-object v8, v1, Lb3/b$a;->a:Landroid/view/View;

    invoke-static {p2, v8}, Lcom/rrs/dravion/ui/DravionAccent;->retintTree(Landroid/content/Context;Landroid/view/View;)V

    .line 7
    sget-object v3, Lh3/c;->b:Lh3/c;

    if-eqz v3, :cond_1

    goto :goto_1

    .line 8
    :cond_1
    new-instance v3, Lh3/c;

    const/4 v4, 0x0

    invoke-direct {v3, p2, v4}, Lh3/c;-><init>(Landroid/content/Context;Le2/f;)V

    .line 9
    sput-object v3, Lh3/c;->b:Lh3/c;

    .line 10
    :goto_1
    iget-object p2, v1, Lb3/b$a;->b:Lc3/d;

    .line 11
    iget-object p0, p0, Lb3/b;->d:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ld3/b;

    .line 12
    iget-object p1, p2, Lc3/d;->c:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 13
    iget v5, p0, Ld3/b;->d:I

    .line 14
    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p2, Lc3/d;->a:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p2, Lc3/d;->d:Landroid/widget/TextView;

    .line 15
    iget v0, p0, Ld3/b;->g:I

    .line 16
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v0, v4}, Lh3/c;->c(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, p0, Ld3/b;->g:I

    invoke-static {p1, v0}, Lcom/rrs/dravion/ui/DravionPillStyler;->styleRateTextView(Landroid/widget/TextView;I)V

    # Dravion: load category artwork as a themed Drawable.
    # BitmapFactory.decodeResource returns null for VectorDrawable resources.
    iget-object v5, p2, Lc3/d;->b:Ljava/lang/Object;

    check-cast v5, Landroid/widget/ImageView;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v6

    iget v7, p0, Ld3/b;->f:I

    # Fix23: use the card-sized crop of the category artwork in grid cards.
    # The *_big drawables are 600x300 detail-header banners (icon on the
    # right); the *_card variants crop to the icon. Gallery/news are JPGs
    # and keep their original drawable.
    sparse-switch v7, :pswitch_data_card

    goto :card_icon_done

    :pswitch_games
    const v7, 0x7f0800b5

    goto :card_icon_done

    :pswitch_audio
    const v7, 0x7f0800b6

    goto :card_icon_done

    :pswitch_maps
    const v7, 0x7f0800b7

    goto :card_icon_done

    :pswitch_productivity
    const v7, 0x7f0800b8

    goto :card_icon_done

    :pswitch_social
    const v7, 0x7f0800b9

    goto :card_icon_done

    :pswitch_video
    const v7, 0x7f0800ba

    goto :card_icon_done

    :pswitch_others
    const v7, 0x7f0800bb

    :card_icon_done
    sget-object v8, Lc0/a;->a:Ljava/lang/Object;

    invoke-static {v6, v7}, Lc0/a$b;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    # Fix33: tint category glyph + container to the active accent.
    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const/4 v8, 0x1

    invoke-static {v6, v5, v8}, Lcom/rrs/dravion/ui/DravionAccent;->tintCategoryIcon(Landroid/content/Context;Landroid/widget/ImageView;Z)V

    .line 17
    iget-object p0, v1, Lb3/b$a;->a:Landroid/view/View;

    # Fix49: accent ripple + colored shadow on category cards
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-static {v6, p0}, Lcom/rrs/dravion/ui/DravionMotion;->applyLeaf(Landroid/content/Context;Landroid/view/View;)V
    return-object p0

    :pswitch_data_card
    .sparse-switch
        0x7f080066 -> :pswitch_audio
        0x7f08006f -> :pswitch_games
        0x7f080072 -> :pswitch_maps
        0x7f080079 -> :pswitch_others
        0x7f08007a -> :pswitch_productivity
        0x7f08008a -> :pswitch_social
        0x7f08008c -> :pswitch_video
    .end sparse-switch
.end method
