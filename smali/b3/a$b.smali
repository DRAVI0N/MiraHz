.class public final Lb3/a$b;
.super Landroid/widget/Filter;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb3/a;->getFilter()Landroid/widget/Filter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lb3/a;


# direct methods
.method public constructor <init>(Lb3/a;)V
    .locals 0

    iput-object p1, p0, Lb3/a$b;->a:Lb3/a;

    invoke-direct {p0}, Landroid/widget/Filter;-><init>()V

    return-void
.end method


# virtual methods
.method public performFiltering(Ljava/lang/CharSequence;)Landroid/widget/Filter$FilterResults;
    .locals 1

    iget-object v0, p0, Lb3/a$b;->a:Lb3/a;

    .line 1
    iput-object p1, v0, Lb3/a;->g:Ljava/lang/CharSequence;

    .line 2
    new-instance v0, Landroid/widget/Filter$FilterResults;

    invoke-direct {v0}, Landroid/widget/Filter$FilterResults;-><init>()V

    iget-object p0, p0, Lb3/a$b;->a:Lb3/a;

    .line 3
    invoke-virtual {p0, p1}, Lb3/a;->a(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p0

    .line 4
    iput-object p0, v0, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    iput p0, v0, Landroid/widget/Filter$FilterResults;->count:I

    return-object v0
.end method

.method public publishResults(Ljava/lang/CharSequence;Landroid/widget/Filter$FilterResults;)V
    .locals 0

    const-string p1, "results"

    invoke-static {p2, p1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lb3/a$b;->a:Lb3/a;

    iget-object p1, p2, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    const-string p2, "null cannot be cast to non-null type kotlin.collections.List<com.rrs.dravion.models.ApplicationItem>"

    invoke-static {p1, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    .line 1
    iput-object p1, p0, Lb3/a;->f:Ljava/util/List;

    .line 2
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method
