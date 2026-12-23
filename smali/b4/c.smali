.class public abstract Lb4/c;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lb4/c$a;
    }
.end annotation


# static fields
.field public static final d:Lb4/c$a;

.field public static final e:Lb4/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lb4/c$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lb4/c$a;-><init>(Le2/f;)V

    sput-object v0, Lb4/c;->d:Lb4/c$a;

    sget-object v0, Lw3/b;->a:Lw3/a;

    invoke-virtual {v0}, Lw3/a;->b()Lb4/c;

    move-result-object v0

    sput-object v0, Lb4/c;->e:Lb4/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()I
.end method
