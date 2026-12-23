.class public final Lb4/c$a;
.super Lb4/c;
.source ""

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb4/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(Le2/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lb4/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a()I
    .locals 0

    .line 1
    sget-object p0, Lb4/c;->e:Lb4/c;

    .line 2
    invoke-virtual {p0}, Lb4/c;->a()I

    move-result p0

    return p0
.end method
