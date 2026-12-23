.class public final synthetic Lk3/d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lz0/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/rrs/dravion/views/CategoryDetailActivity;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lk3/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/d;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/rrs/dravion/views/TabActivity;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lk3/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/d;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ll3/c;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lk3/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/d;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 3

    iget v0, p0, Lk3/d;->a:I

    const/4 v1, 0x0

    const-string v2, "this$0"

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    iget-object p0, p0, Lk3/d;->b:Ljava/lang/Object;

    check-cast p0, Lcom/rrs/dravion/views/TabActivity;

    check-cast p1, Ljava/lang/String;

    sget p1, Lcom/rrs/dravion/views/TabActivity;->z:I

    .line 1
    invoke-static {p0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->x()Li3/a;

    move-result-object p1

    .line 3
    iget-object p1, p1, Li3/a;->f:Lz0/k;

    .line 4
    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_0
    invoke-static {v1}, Lx/d;->b(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-lez p1, :cond_1

    const p1, 0x7f0400e5

    .line 5
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget v0, v0, Landroid/util/TypedValue;->data:I

    const/4 v1, 0x1

    new-array v1, v1, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const-string v0, "context.obtainStyledAttr\u2026lue.data, intArrayOf(id))"

    invoke-static {p1, v0}, Lx/d;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v2, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_1

    :cond_1
    const p1, 0x7f0600e5

    .line 6
    sget-object v0, Lc0/a;->a:Ljava/lang/Object;

    .line 7
    invoke-static {p0, p1}, Lc0/a$c;->a(Landroid/content/Context;I)I

    move-result v0

    .line 8
    :goto_1
    invoke-virtual {p0}, Lcom/rrs/dravion/views/TabActivity;->z()Landroid/view/MenuItem;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    new-instance p1, Landroid/graphics/BlendModeColorFilter;

    sget-object v1, Landroid/graphics/BlendMode;->SRC_ATOP:Landroid/graphics/BlendMode;

    invoke-direct {p1, v0, v1}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void

    .line 9
    :pswitch_1
    iget-object p0, p0, Lk3/d;->b:Ljava/lang/Object;

    check-cast p0, Lcom/rrs/dravion/views/CategoryDetailActivity;

    check-cast p1, Ljava/util/List;

    sget p1, Lcom/rrs/dravion/views/CategoryDetailActivity;->w:I

    .line 10
    invoke-static {p0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;

    if-eqz p1, :cond_3

    .line 11
    iget-object p1, p1, Li3/a;->g:Lz0/k;

    .line 12
    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iget-object p0, p0, Lcom/rrs/dravion/views/CategoryDetailActivity;->t:Lb3/a;

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {p1}, Lx/d;->b(Ljava/lang/Object;)V

    .line 13
    iput-object p1, p0, Lb3/a;->e:Ljava/util/List;

    iget-object p1, p0, Lb3/a;->g:Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lb3/a;->a(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lb3/a;->f:Ljava/util/List;

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    :goto_2
    return-void

    :cond_3
    const-string p0, "applicationsViewModel"

    .line 14
    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    throw v1

    .line 15
    :goto_3
    iget-object p0, p0, Lk3/d;->b:Ljava/lang/Object;

    check-cast p0, Ll3/c;

    check-cast p1, Ljava/util/List;

    sget p1, Ll3/c;->b0:I

    .line 16
    invoke-static {p0, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll3/c;->f0()Li3/b;

    move-result-object p1

    .line 17
    iget-object p1, p1, Li3/b;->e:Lz0/k;

    .line 18
    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iget-object p0, p0, Ll3/c;->Z:Lb3/b;

    if-nez p0, :cond_4

    goto :goto_4

    :cond_4
    invoke-static {p1}, Lx/d;->b(Ljava/lang/Object;)V

    .line 19
    iput-object p1, p0, Lb3/b;->d:Ljava/util/List;

    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
