.class public final synthetic Lk3/p;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;

.field public final synthetic g:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/viewpager/widget/ViewPager;Ljava/util/List;Lcom/rrs/dravion/views/TutorialActivity;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lk3/p;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/p;->e:Ljava/lang/Object;

    iput-object p2, p0, Lk3/p;->f:Ljava/lang/Object;

    iput-object p3, p0, Lk3/p;->g:Ljava/lang/Object;

    return-void
.end method




# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    iget-object v1, p0, Lk3/p;->e:Ljava/lang/Object;
    check-cast v1, Landroidx/viewpager/widget/ViewPager;
    iget-object v5, p0, Lk3/p;->f:Ljava/lang/Object;
    check-cast v5, Ljava/util/List;
    iget-object v0, p0, Lk3/p;->g:Ljava/lang/Object;
    check-cast v0, Lcom/rrs/dravion/views/TutorialActivity;

    const-string v2, "$viewPager"
    invoke-static {v1, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "$tutorialPages"
    invoke-static {v5, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "this$0"
    invoke-static {v0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I
    move-result v2
    invoke-interface {v5}, Ljava/util/List;->size()I
    move-result v3
    add-int/lit8 v3, v3, -0x1
    if-ne v2, v3, :next_page

    const v2, 0x7f100057
    invoke-virtual {v0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const v3, 0x7f1000dd
    invoke-virtual {v0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x1
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const v3, 0x7f1000db
    invoke-virtual {v0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    new-instance v2, Landroid/content/Intent;
    const-class v3, Lcom/rrs/dravion/views/PermissionsActivity;
    invoke-direct {v2, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {v0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void

    :next_page
    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I
    move-result v0
    add-int/lit8 v0, v0, 0x1
    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
    return-void
.end method
