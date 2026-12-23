.class public final Lh4/x0;
.super Lh4/q;
.source ""


# static fields
.field public static final e:Lh4/x0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lh4/x0;

    invoke-direct {v0}, Lh4/x0;-><init>()V

    sput-object v0, Lh4/x0;->e:Lh4/x0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lh4/q;-><init>()V

    return-void
.end method


# virtual methods
.method public k(Lt3/f;Ljava/lang/Runnable;)V
    .locals 0

    sget-object p0, Lh4/a1;->d:Lh4/a1$a;

    invoke-interface {p1, p0}, Lt3/f;->get(Lt3/f$c;)Lt3/f$b;

    move-result-object p0

    check-cast p0, Lh4/a1;

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Dispatchers.Unconfined.dispatch function can only be used by the yield function. If you wrap Unconfined dispatcher in your code, make sure you properly delegate isDispatchNeeded and dispatch calls."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    const-string p0, "Dispatchers.Unconfined"

    return-object p0
.end method
