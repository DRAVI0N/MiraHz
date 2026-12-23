.class public final synthetic Lb3/e;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Lb3/f;


# direct methods
.method public synthetic constructor <init>(Lb3/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb3/e;->a:Lb3/f;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    iget-object p0, p0, Lb3/e;->a:Lb3/f;

    const-string p1, "this$0"

    .line 1
    invoke-static {p0, p1}, Lx/d;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lb3/f;->d:Lz3/l;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lz3/l;->e(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
