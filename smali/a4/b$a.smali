.class public La4/b$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = La4/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final d:La4/b$a;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, La4/b$a;

    invoke-direct {v0}, La4/b$a;-><init>()V

    sput-object v0, La4/b$a;->d:La4/b$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
