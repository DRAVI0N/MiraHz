.class public final Lcom/rrs/dravion/views/TutorialActivity$c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$i;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rrs/dravion/views/TutorialActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/rrs/dravion/views/TutorialActivity;

.field public final synthetic b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ld3/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/views/TutorialActivity;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/rrs/dravion/views/TutorialActivity;",
            "Ljava/util/List<",
            "Ld3/c;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->a:Lcom/rrs/dravion/views/TutorialActivity;

    iput-object p2, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->b:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(IFI)V
    .locals 0

    return-void
.end method

.method public b(I)V
    .locals 0

    return-void
.end method

.method public c(I)V
    .locals 4

    iget-object v0, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->a:Lcom/rrs/dravion/views/TutorialActivity;

    invoke-virtual {v0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v0

    iget-object v0, v0, Lc3/c;->d:Lcom/google/android/material/button/MaterialButton;

    iget-object v1, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne p1, v1, :cond_0

    iget-object v1, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->a:Lcom/rrs/dravion/views/TutorialActivity;

    const v3, 0x7f100058

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->a:Lcom/rrs/dravion/views/TutorialActivity;

    const v3, 0x7f1000af

    :goto_0
    invoke-virtual {v1, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->a:Lcom/rrs/dravion/views/TutorialActivity;

    invoke-virtual {v0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v0

    iget-object v0, v0, Lc3/c;->e:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/button/MaterialButton;

    const-string v1, "binding.prevButton"

    invoke-static {v0, v1}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    if-lez p1, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    if-eqz v3, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    const/16 v3, 0x8

    :goto_2
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->a:Lcom/rrs/dravion/views/TutorialActivity;

    invoke-virtual {v0}, Lcom/rrs/dravion/views/TutorialActivity;->w()Lc3/c;

    move-result-object v0

    iget-object v0, v0, Lc3/c;->c:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->b:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ld3/c;

    .line 1
    iget v3, v3, Ld3/c;->c:I

    .line 2
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld3/c;

    iget-object p0, p0, Lcom/rrs/dravion/views/TutorialActivity$c;->a:Lcom/rrs/dravion/views/TutorialActivity;

    .line 3
    iget-boolean v0, p0, Lcom/rrs/dravion/views/TutorialActivity;->s:Z

    if-nez v0, :cond_4

    .line 4
    iget-object p1, p1, Ld3/c;->e:Ljava/lang/String;

    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    move v2, v1

    .line 5
    :cond_4
    :goto_3
    invoke-static {p0, v2}, Lcom/rrs/dravion/views/TutorialActivity;->v(Lcom/rrs/dravion/views/TutorialActivity;Z)V

    return-void
.end method
