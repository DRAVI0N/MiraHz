.class public final synthetic Lk3/a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/rrs/dravion/views/CategoryDetailActivity;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lk3/a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/a;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ll3/b;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lk3/a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/a;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ll3/c;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lk3/a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/a;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3

    iget p2, p0, Lk3/a;->d:I

    const-string p4, "ModalBottomSheet"

    const/4 p5, 0x4

    const/4 v0, 0x0

    const-string v1, "null cannot be cast to non-null type com.rrs.dravion.models.ApplicationItem"

    const-string v2, "this$0"

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lk3/a;->e:Ljava/lang/Object;

    check-cast p0, Ll3/b;

    sget p2, Ll3/b;->b0:I

    .line 1
    invoke-static {p0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Ld3/a;

    new-instance p2, Lm3/c;

    .line 2
    iget p3, p1, Ld3/a;->f:I

    .line 3
    iget v1, p1, Ld3/a;->g:I

    .line 4
    invoke-direct {p2, p3, v1, v0, p5}, Lm3/c;-><init>(IIZI)V

    new-instance p3, Lk3/b;

    invoke-direct {p3, p1, p0, p2}, Lk3/b;-><init>(Ld3/a;Ll3/b;Lm3/c;)V

    invoke-virtual {p2, p3}, Lm3/c;->l0(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    invoke-virtual {p0}, Lw0/f;->p()Lw0/q;

    move-result-object p0

    invoke-virtual {p2, p0, p4}, Lw0/d;->i0(Lw0/q;Ljava/lang/String;)V

    return-void

    .line 5
    :pswitch_1
    iget-object p0, p0, Lk3/a;->e:Ljava/lang/Object;

    check-cast p0, Lcom/rrs/dravion/views/CategoryDetailActivity;

    sget p2, Lcom/rrs/dravion/views/CategoryDetailActivity;->w:I

    .line 6
    invoke-static {p0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Ld3/a;

    new-instance p2, Lm3/c;

    .line 7
    iget p3, p1, Ld3/a;->f:I

    .line 8
    iget v1, p1, Ld3/a;->g:I

    .line 9
    invoke-direct {p2, p3, v1, v0, p5}, Lm3/c;-><init>(IIZI)V

    new-instance p3, Lk3/b;

    invoke-direct {p3, p1, p0, p2}, Lk3/b;-><init>(Ld3/a;Lcom/rrs/dravion/views/CategoryDetailActivity;Lm3/c;)V

    invoke-virtual {p2, p3}, Lm3/c;->l0(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    invoke-virtual {p0}, Lw0/i;->o()Lw0/q;

    move-result-object p0

    invoke-virtual {p2, p0, p4}, Lw0/d;->i0(Lw0/q;Ljava/lang/String;)V

    return-void

    .line 10
    :goto_0
    iget-object p0, p0, Lk3/a;->e:Ljava/lang/Object;

    check-cast p0, Ll3/c;

    sget p2, Ll3/c;->b0:I

    .line 11
    invoke-static {p0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type com.rrs.dravion.models.Category"

    invoke-static {p1, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Ld3/b;
    invoke-virtual {p0}, Lw0/f;->g()Lw0/i;
    move-result-object p3
    invoke-static {p3, p1}, Lcom/rrs/dravion/ui/DravionSmooth;->openCategory(Landroid/app/Activity;Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :cat209_fallback
    return-void
    :cat209_fallback
    new-instance p2, Landroid/content/Intent;

    invoke-virtual {p0}, Lw0/f;->g()Lw0/i;

    move-result-object p3

    const-class p4, Lcom/rrs/dravion/views/CategoryDetailActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p3, "category"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    invoke-virtual {p0, p2}, Lw0/f;->d0(Landroid/content/Intent;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
