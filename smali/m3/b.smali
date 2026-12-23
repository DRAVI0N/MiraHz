.class public final synthetic Lm3/b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Landroid/widget/RadioGroup$OnCheckedChangeListener;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm3/b;->a:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 1

    iget-object p0, p0, Lm3/b;->a:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    const-string v0, "$onRadioCheck"

    .line 1
    invoke-static {p0, v0}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7fffffff

    if-ne p2, v0, :cond_0

    const/4 p2, -0x1

    :cond_0
    invoke-interface {p0, p1, p2}, Landroid/widget/RadioGroup$OnCheckedChangeListener;->onCheckedChanged(Landroid/widget/RadioGroup;I)V

    return-void
.end method
