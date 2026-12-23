.class public final Lh4/w;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final a:Lh4/w;

.field public static final b:Lh4/q;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    sget-boolean v0, Lh4/o;->a:Z

    if-eqz v0, :cond_0

    sget-object v0, Lk4/b;->j:Lk4/b;

    goto :goto_0

    :cond_0
    sget-object v0, Lh4/j;->e:Lh4/j;

    .line 2
    :goto_0
    sput-object v0, Lh4/w;->b:Lh4/q;

    sget-object v0, Lh4/x0;->e:Lh4/x0;

    sget-object v0, Lk4/b;->j:Lk4/b;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
