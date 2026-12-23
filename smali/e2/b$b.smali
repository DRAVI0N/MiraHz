.class public Le2/b$b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lg2/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Le2/b;->s(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Le2/b;


# direct methods
.method public constructor <init>(Le2/b;)V
    .locals 0

    iput-object p1, p0, Le2/b$b;->a:Le2/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Typeface;)V
    .locals 0

    iget-object p0, p0, Le2/b$b;->a:Le2/b;

    invoke-virtual {p0, p1}, Le2/b;->v(Landroid/graphics/Typeface;)V

    return-void
.end method
