.class public final synthetic Lk3/b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ld3/a;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lm3/c;


# direct methods
.method public synthetic constructor <init>(Ld3/a;Lcom/rrs/dravion/views/CategoryDetailActivity;Lm3/c;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lk3/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/b;->b:Ld3/a;

    iput-object p2, p0, Lk3/b;->c:Ljava/lang/Object;

    iput-object p3, p0, Lk3/b;->d:Lm3/c;

    return-void
.end method

.method public synthetic constructor <init>(Ld3/a;Ll3/b;Lm3/c;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lk3/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/b;->b:Ld3/a;

    iput-object p2, p0, Lk3/b;->c:Ljava/lang/Object;

    iput-object p3, p0, Lk3/b;->d:Lm3/c;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 6

    iget p1, p0, Lk3/b;->a:I

    const/4 v0, -0x1

    const-string v1, "$modalBottomSheet"

    const-string v2, "this$0"

    const-string v3, "$item"

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p1, p0, Lk3/b;->b:Ld3/a;

    iget-object v4, p0, Lk3/b;->c:Ljava/lang/Object;

    check-cast v4, Lcom/rrs/dravion/views/CategoryDetailActivity;

    iget-object p0, p0, Lk3/b;->d:Lm3/c;

    sget v5, Lcom/rrs/dravion/views/CategoryDetailActivity;->w:I

    .line 1
    invoke-static {p1, v3}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget v1, p1, Ld3/a;->g:I

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, p2

    :goto_0
    iput v1, p1, Ld3/a;->e:I

    iput p2, p1, Ld3/a;->f:I

    .line 3
    iget-object p2, v4, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;

    if-eqz p2, :cond_1

    invoke-virtual {p2, p1}, Li3/a;->c(Ld3/a;)V

    invoke-virtual {p0}, Lcom/google/android/material/bottomsheet/b;->j0()V

    return-void

    :cond_1
    const-string p0, "applicationsViewModel"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 4
    :goto_1
    iget-object p1, p0, Lk3/b;->b:Ld3/a;

    iget-object v4, p0, Lk3/b;->c:Ljava/lang/Object;

    check-cast v4, Ll3/b;

    iget-object p0, p0, Lk3/b;->d:Lm3/c;

    sget v5, Ll3/b;->b0:I

    .line 5
    invoke-static {p1, v3}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v2}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    iget v1, p1, Ld3/a;->g:I

    if-ne p2, v0, :cond_2

    goto :goto_2

    :cond_2
    move v1, p2

    :goto_2
    iput v1, p1, Ld3/a;->e:I

    iput p2, p1, Ld3/a;->f:I

    .line 7
    invoke-virtual {v4}, Ll3/b;->e0()Li3/a;

    move-result-object p2

    invoke-virtual {p2, p1}, Li3/a;->c(Ld3/a;)V

    invoke-virtual {p0}, Lcom/google/android/material/bottomsheet/b;->j0()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
