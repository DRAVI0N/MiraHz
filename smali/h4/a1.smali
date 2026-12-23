.class public final Lh4/a1;
.super Lt3/a;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lh4/a1$a;
    }
.end annotation


# static fields
.field public static final d:Lh4/a1$a;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lh4/a1$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lh4/a1$a;-><init>(Le2/f;)V

    sput-object v0, Lh4/a1;->d:Lh4/a1$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Lh4/a1;->d:Lh4/a1$a;

    invoke-direct {p0, v0}, Lt3/a;-><init>(Lt3/f$c;)V

    return-void
.end method
