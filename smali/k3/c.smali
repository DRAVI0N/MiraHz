.class public final synthetic Lk3/c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Lcom/rrs/dravion/views/CategoryDetailActivity;

.field public final synthetic b:Lm3/c;


# direct methods
.method public synthetic constructor <init>(Lcom/rrs/dravion/views/CategoryDetailActivity;Lm3/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/c;->a:Lcom/rrs/dravion/views/CategoryDetailActivity;

    iput-object p2, p0, Lk3/c;->b:Lm3/c;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 4

    iget-object p1, p0, Lk3/c;->a:Lcom/rrs/dravion/views/CategoryDetailActivity;

    iget-object p0, p0, Lk3/c;->b:Lm3/c;

    sget v0, Lcom/rrs/dravion/views/CategoryDetailActivity;->w:I

    const-string v0, "this$0"

    .line 1
    invoke-static {p1, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$modalBottomSheet"

    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lcom/rrs/dravion/views/CategoryDetailActivity;->v:Li3/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v2, p1, Lcom/rrs/dravion/views/CategoryDetailActivity;->s:Ld3/b;

    const-string v3, "category"

    if-eqz v2, :cond_2

    .line 2
    invoke-static {v2, v3}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Li3/c;->d:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 3
    iget v2, v2, Ld3/b;->e:I

    .line 4
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v2, v0, Li3/c;->e:Lz0/k;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ld3/b;

    if-nez v2, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    iput p2, v2, Ld3/b;->g:I

    .line 6
    :goto_0
    iget-object p2, v0, Li3/c;->e:Lz0/k;

    invoke-virtual {p2}, Landroidx/lifecycle/LiveData;->d()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Lz0/k;->j(Ljava/lang/Object;)V

    .line 7
    iget-object p1, p1, Lcom/rrs/dravion/views/CategoryDetailActivity;->u:Li3/a;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Li3/a;->d()V

    invoke-virtual {p0}, Lcom/google/android/material/bottomsheet/b;->j0()V

    return-void

    :cond_1
    const-string p0, "applicationsViewModel"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v3}, Lx/d;->g(Ljava/lang/String;)V

    throw v1

    :cond_3
    const-string p0, "categoryViewModel"

    invoke-static {p0}, Lx/d;->g(Ljava/lang/String;)V

    throw v1
.end method
