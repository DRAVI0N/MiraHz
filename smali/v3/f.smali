.class public final Lv3/f;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lv3/f$a;
    }
.end annotation


# static fields
.field public static final a:Lv3/f$a;

.field public static b:Lv3/f$a;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lv3/f$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Lv3/f$a;-><init>(Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    sput-object v0, Lv3/f;->a:Lv3/f$a;

    return-void
.end method
