.class public final synthetic Ll3/a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lz0/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ll3/b;


# direct methods
.method public synthetic constructor <init>(Ll3/b;I)V
    .locals 0

    iput p2, p0, Ll3/a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll3/a;->b:Ll3/b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 2

    iget v0, p0, Ll3/a;->a:I

    const-string v1, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p0, p0, Ll3/a;->b:Ll3/b;

    check-cast p1, Ljava/lang/String;

    sget v0, Ll3/b;->b0:I

    .line 1
    invoke-static {p0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ll3/b;->a0:Lb3/a;

    if-nez p0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    new-instance v0, Lb3/a$b;

    invoke-direct {v0, p0}, Lb3/a$b;-><init>(Lb3/a;)V

    .line 3
    invoke-virtual {v0, p1}, Landroid/widget/Filter;->filter(Ljava/lang/CharSequence;)V

    :goto_0
    return-void

    .line 4
    :goto_1
    iget-object p0, p0, Ll3/a;->b:Ll3/b;

    check-cast p1, Ljava/util/List;

    sget p1, Ll3/b;->b0:I

    .line 5
    invoke-static {p0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll3/b;->e0()Li3/a;

    move-result-object p1

    .line 6
    iget-object p1, p1, Li3/a;->g:Lz0/k;

    .line 7
    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iget-object p0, p0, Ll3/b;->a0:Lb3/a;

    if-nez p0, :cond_1

    goto :goto_2

    :cond_1
    invoke-static {p1}, Lx/d;->b(Ljava/lang/Object;)V

    .line 8
    iput-object p1, p0, Lb3/a;->e:Ljava/util/List;

    iget-object p1, p0, Lb3/a;->g:Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lb3/a;->a(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lb3/a;->f:Ljava/util/List;

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
